<?php
/**
 * api/audit.php  —  Triad POS · Enhanced Audit Log API
 *
 * GET  ?action=list            — paginated / filtered entries
 *      &limit=200              — max rows (default 200)
 *      &offset=0               — pagination offset
 *      &type=add|edit|remove   — filter by action type
 *      &role=owner|staff       — filter by who performed it
 *      &done_by=Maria          — filter by specific person
 *      &category=sales|...     — filter by category
 *      &date_from=YYYY-MM-DD   — start date (inclusive)
 *      &date_to=YYYY-MM-DD     — end date (inclusive)
 *      &q=search_term          — full-text search in msg / done_by
 *
 * GET  ?action=stats           — summary counts for the monitor dashboard
 * GET  ?action=people          — distinct list of people in the log
 *
 * POST { action:'add', msg, type, done_by, role?, category?, reference_id? }
 * POST { action:'clear_old', days:30 }  — housekeeping
 */

require_once 'config.php';

$method = $_SERVER['REQUEST_METHOD'];
$action = $_GET['action'] ?? '';
$body   = json_decode(file_get_contents('php://input'), true) ?? [];
if (!$action) $action = $body['action'] ?? '';

$db = getDB();

/* ── GET ── */
if ($method === 'GET') {

    if ($action === 'list') {
        $limit     = min(intval($_GET['limit']  ?? 200), 1000);
        $offset    = intval($_GET['offset'] ?? 0);
        $type      = trim($_GET['type']      ?? '');
        $role      = trim($_GET['role']      ?? '');
        $done_by   = trim($_GET['done_by']   ?? '');
        $category  = trim($_GET['category']  ?? '');
        $date_from = trim($_GET['date_from'] ?? '');
        $date_to   = trim($_GET['date_to']   ?? '');
        $q         = trim($_GET['q']         ?? '');

        $where  = []; $params = []; $types  = '';

        if ($type && in_array($type, ['add','edit','remove']))     { $where[]='type = ?';               $params[]=$type;      $types.='s'; }
        if ($role && in_array($role, ['owner','staff']))           { $where[]='role = ?';               $params[]=$role;      $types.='s'; }
        if ($done_by !== '')                                        { $where[]='done_by = ?';            $params[]=$done_by;   $types.='s'; }
        if ($category !== '')                                       { $where[]='category = ?';           $params[]=$category;  $types.='s'; }
        if ($date_from !== '')                                      { $where[]='DATE(created_at) >= ?';  $params[]=$date_from; $types.='s'; }
        if ($date_to !== '')                                        { $where[]='DATE(created_at) <= ?';  $params[]=$date_to;   $types.='s'; }
        if ($q !== '') {
            $like = '%'.$q.'%';
            $where[] = '(msg LIKE ? OR done_by LIKE ?)';
            $params[] = $like; $params[] = $like; $types .= 'ss';
        }

        /* Count (no limit) */
        $countSql = 'SELECT COUNT(*) as total FROM audit_log' . ($where ? ' WHERE '.implode(' AND ',$where) : '');
        $cStmt = $db->prepare($countSql);
        if ($params) $cStmt->bind_param($types, ...$params);
        $cStmt->execute();
        $total = intval($cStmt->get_result()->fetch_assoc()['total'] ?? 0);

        /* Data */
        $sql = 'SELECT * FROM audit_log' . ($where ? ' WHERE '.implode(' AND ',$where) : '') . ' ORDER BY created_at DESC LIMIT ? OFFSET ?';
        $params[] = $limit; $params[] = $offset; $types .= 'ii';
        $stmt = $db->prepare($sql);
        if ($params) $stmt->bind_param($types, ...$params);
        $stmt->execute();
        $res = $stmt->get_result();
        $rows = [];
        while ($row = $res->fetch_assoc()) $rows[] = $row;

        echo json_encode(['success'=>true,'data'=>$rows,'total'=>$total]);
        $db->close(); exit;
    }

    if ($action === 'stats') {
        $date_from = trim($_GET['date_from'] ?? '');
        $date_to   = trim($_GET['date_to']   ?? '');
        $dw = ''; $dp = []; $dt = '';
        if ($date_from) { $dw .= " AND DATE(created_at) >= ?"; $dp[]=$date_from; $dt.='s'; }
        if ($date_to)   { $dw .= " AND DATE(created_at) <= ?"; $dp[]=$date_to;   $dt.='s'; }

        $run = function($sql, $p, $t) use ($db) {
            $s = $db->prepare($sql); if ($p) $s->bind_param($t,...$p); $s->execute(); return $s->get_result();
        };

        /* by_type */
        $byType=['add'=>0,'edit'=>0,'remove'=>0];
        $r=$run("SELECT type,COUNT(*) c FROM audit_log WHERE 1=1$dw GROUP BY type",$dp,$dt);
        while($row=$r->fetch_assoc()) $byType[$row['type']]=intval($row['c']);

        /* by_role */
        $byRole=['owner'=>0,'staff'=>0];
        $r=$run("SELECT role,COUNT(*) c FROM audit_log WHERE 1=1$dw GROUP BY role",$dp,$dt);
        while($row=$r->fetch_assoc()) $byRole[$row['role']]=intval($row['c']);

        /* by_category */
        $byCat=[];
        $r=$run("SELECT category,COUNT(*) c FROM audit_log WHERE 1=1$dw GROUP BY category ORDER BY c DESC",$dp,$dt);
        while($row=$r->fetch_assoc()) $byCat[$row['category']]=intval($row['c']);

        /* top staff */
        $topStaff=[];
        $r=$run("SELECT done_by,COUNT(*) c FROM audit_log WHERE role='staff'$dw GROUP BY done_by ORDER BY c DESC LIMIT 5",$dp,$dt);
        while($row=$r->fetch_assoc()) $topStaff[]=['name'=>$row['done_by'],'count'=>intval($row['c'])];

        /* total */
        $r=$run("SELECT COUNT(*) t FROM audit_log WHERE 1=1$dw",$dp,$dt);
        $total=intval($r->fetch_assoc()['t']);

        /* latest staff action */
        $r=$run("SELECT * FROM audit_log WHERE role='staff'$dw ORDER BY created_at DESC LIMIT 1",$dp,$dt);
        $latestStaff=$r->fetch_assoc() ?: null;

        echo json_encode(['success'=>true,'stats'=>[
            'total'       =>$total,
            'by_type'     =>$byType,
            'by_role'     =>$byRole,
            'by_category' =>$byCat,
            'top_staff'   =>$topStaff,
            'latest_staff'=>$latestStaff
        ]]);
        $db->close(); exit;
    }

    if ($action === 'people') {
        $stmt = $db->prepare("SELECT DISTINCT done_by, role FROM audit_log ORDER BY role ASC, done_by ASC");
        $stmt->execute();
        $res = $stmt->get_result();
        $people = [];
        while ($r = $res->fetch_assoc()) $people[] = $r;
        echo json_encode(['success'=>true,'data'=>$people]);
        $db->close(); exit;
    }

    echo json_encode(['success'=>false,'message'=>'Unknown action.']);
    $db->close(); exit;
}

/* ── POST ── */
if ($method === 'POST') {

    if ($action === 'add') {
        $msg          = trim($body['msg']          ?? '');
        $type         = trim($body['type']         ?? 'edit');
        $done_by      = trim($body['done_by']      ?? 'Owner');
        $role         = trim($body['role']         ?? '');
        $category     = trim($body['category']     ?? 'system');
        $reference_id = intval($body['reference_id'] ?? 0);

        if (!in_array($type, ['edit','add','remove'])) $type = 'edit';

        /* Auto-detect role */
        if (!in_array($role, ['owner','staff'])) {
            $lc = strtolower($done_by);
            $role = ($lc === 'owner' || $lc === 'owner123') ? 'owner' : 'staff';
        }

        $validCats = ['sales','inventory','menu','staff','auth','system'];
        if (!in_array($category, $validCats)) $category = 'system';

        if (!$msg) { echo json_encode(['success'=>false,'message'=>'Message is required.']); $db->close(); exit; }

        $stmt = $db->prepare("INSERT INTO audit_log (msg, type, done_by, role, category, reference_id) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param('sssssi', $msg, $type, $done_by, $role, $category, $reference_id);
        $stmt->execute();
        echo json_encode(['success'=>true,'id'=>$db->insert_id]);
        $db->close(); exit;
    }

    if ($action === 'clear_old') {
        $days = max(7, intval($body['days'] ?? 30));
        $stmt = $db->prepare("DELETE FROM audit_log WHERE created_at < DATE_SUB(NOW(), INTERVAL ? DAY)");
        $stmt->bind_param('i', $days);
        $stmt->execute();
        echo json_encode(['success'=>true,'deleted'=>$stmt->affected_rows]);
        $db->close(); exit;
    }

    echo json_encode(['success'=>false,'message'=>'Unknown action.']);
    $db->close(); exit;
}

echo json_encode(['success'=>false,'message'=>'Method not allowed.']);
