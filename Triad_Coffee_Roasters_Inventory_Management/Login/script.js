/**
 * Login/script.js — Unified login with 4-digit PIN input
 * The server determines the role from the database and redirects accordingly.
 * Staff → staff.html | Manager/Owner → owner.html
 */
document.addEventListener("DOMContentLoaded", () => {
    const overlay        = document.getElementById("overlay");
    const loginBtn       = document.getElementById("loginBtn");
    const togglePassword = document.getElementById("togglePassword");
    const passwordInput  = document.getElementById("password");
    const emailInput     = document.getElementById("emailInput");
    const signInBtn      = document.getElementById("signInBtn");
    const pinBoxes       = document.querySelectorAll(".pin-box");
    const pinHint        = document.getElementById("pinHint");

    let showDigits = false;

    /* ── Focus hidden input when PIN area clicked ── */
    document.getElementById("pinBoxes").addEventListener("click", () => {
        passwordInput.focus();
    });
    pinHint.addEventListener("click", () => passwordInput.focus());

    /* ── Update visual PIN boxes as user types ── */
    passwordInput.addEventListener("input", () => {
        let val = passwordInput.value.replace(/\D/g, "").slice(0, 4);
        passwordInput.value = val;

        pinBoxes.forEach((box, i) => {
            box.classList.remove("error");
            if (i < val.length) {
                box.textContent = showDigits ? val[i] : "●";
                box.classList.add("filled");
                box.classList.remove("active");
            } else {
                box.textContent = "";
                box.classList.remove("filled");
                box.classList.toggle("active", i === val.length);
            }
        });

        passwordInput.style.borderColor = "";

        if (val.length === 4) {
            pinBoxes.forEach(b => b.classList.remove("active"));
            setTimeout(() => signInBtn.click(), 120);
        }
    });

    passwordInput.addEventListener("focus", () => {
        const val = passwordInput.value;
        pinBoxes.forEach((box, i) => {
            box.classList.toggle("active", i === val.length && val.length < 4);
        });
    });

    passwordInput.addEventListener("blur", () => {
        pinBoxes.forEach(b => b.classList.remove("active"));
    });

    /* ── Show/hide PIN digits ── */
    togglePassword.addEventListener("change", () => {
        showDigits = togglePassword.checked;
        const val = passwordInput.value;
        pinBoxes.forEach((box, i) => {
            if (i < val.length) box.textContent = showDigits ? val[i] : "●";
        });
    });

    /* ── Toast ── */
    function showNotification(msg, color = "#e53e3e") {
        let toast = document.getElementById("loginToast");
        if (!toast) {
            toast = document.createElement("div");
            toast.id = "loginToast";
            Object.assign(toast.style, {
                position: "fixed", top: "20px", left: "50%",
                transform: "translateX(-50%)", color: "#fff",
                padding: "10px 20px", borderRadius: "8px",
                boxShadow: "0 4px 12px rgba(0,0,0,0.2)", zIndex: "10000",
                fontSize: "14px", fontWeight: "600", opacity: "0",
                transition: "opacity 0.3s", pointerEvents: "none"
            });
            document.body.appendChild(toast);
        }
        toast.style.backgroundColor = color;
        toast.textContent = msg;
        requestAnimationFrame(() => { toast.style.opacity = "1"; });
        clearTimeout(toast._timer);
        toast._timer = setTimeout(() => { toast.style.opacity = "0"; }, 3000);
    }

    function setLoading(on) {
        signInBtn.disabled    = on;
        signInBtn.textContent = on ? "Signing in…" : "Sign In";
        signInBtn.style.opacity = on ? "0.7" : "1";
    }

    function markPinError() {
        pinBoxes.forEach(b => b.classList.add("error"));
        passwordInput.value = "";
        pinBoxes.forEach(b => { b.textContent = ""; b.classList.remove("filled","active"); });
        setTimeout(() => passwordInput.focus(), 100);
    }

    /* ── Open login overlay directly ── */
    loginBtn.addEventListener("click", () => {
        overlay.style.display = "flex";
        emailInput.focus();
    });

    emailInput.addEventListener("input", () => { emailInput.style.borderColor = ""; });

    /* ── Unified Sign In ── */
    signInBtn.addEventListener("click", async () => {
        const emailValue    = emailInput.value.trim();
        const passwordValue = passwordInput.value.trim();

        emailInput.style.borderColor = "";
        pinBoxes.forEach(b => b.classList.remove("error"));

        let valid = true;

        if (!emailValue) {
            emailInput.style.borderColor = "red";
            valid = false;
        }

        if (!passwordValue || passwordValue.length !== 4 || !/^\d{4}$/.test(passwordValue)) {
            markPinError();
            showNotification(
                !passwordValue ? "Please enter your 4-digit PIN." : "PIN must be exactly 4 digits."
            );
            valid = false;
        }

        if (!valid) {
            if (!emailValue && !passwordValue) showNotification("Please enter your credentials.");
            return;
        }

        setLoading(true);
        try {
            const res = await fetch("../api/auth.php", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    action:   "unified_login",
                    email:    emailValue,
                    password: passwordValue
                })
            });
            const data = await res.json();

            if (data.success) {
                if (data.role === "owner" || data.role === "manager") {
                    sessionStorage.setItem("triad_role",     "owner");
                    sessionStorage.setItem("triad_username", data.username || emailValue);
                    window.location.href = "../owner/owner.html";
                } else {
                    sessionStorage.setItem("triad_role",        "staff");
                    sessionStorage.setItem("triad_staff_id",    data.staff_id  || "");
                    sessionStorage.setItem("triad_staff_name",  data.name      || "Staff");
                    sessionStorage.setItem("triad_staff_email", data.email     || emailValue);
                    sessionStorage.setItem("triad_staff_role",  data.position  || "Cashier");
                    fetch('../api/audit.php', {
                        method: 'POST',
                        headers: {'Content-Type':'application/json'},
                        body: JSON.stringify({
                            action: 'add',
                            msg: `Staff login: ${data.name || 'Staff'} (${data.position || 'Cashier'})`,
                            type: 'edit',
                            done_by: data.name || 'Staff',
                            role: 'staff',
                            category: 'auth'
                        })
                    }).catch(()=>{});
                    window.location.href = "../Staff/staff.html";
                }
            } else {
                showNotification(data.message || "Invalid credentials.");
                markPinError();
                setLoading(false);
            }
        } catch (err) {
            setLoading(false);
            showNotification("Cannot reach server. Is XAMPP running?");
            console.error("Login error:", err);
        }
    });

    /* ── Enter on email moves focus to PIN ── */
    emailInput.addEventListener("keydown", e => {
        if (e.key === "Enter") passwordInput.focus();
    });

    /* ── Click outside closes overlay ── */
    overlay.addEventListener("click", e => {
        if (e.target === overlay) overlay.style.display = "none";
    });
});
