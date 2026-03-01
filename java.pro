const form = document.getElementById('loginForm');
const message = document.getElementById('message');

form.addEventListener('submit', function(e) {
    e.preventDefault();

    const username = document.getElementById('username').value.trim();
    const password = document.getElementById('password').value.trim();
    const country = document.getElementById('country').value;

    if (!username || !password || !country) {
        message.textContent = "يرجى تعبئة جميع الحقول!";
        return;
    }

    // مثال: تحقق بسيط على المستخدم
    if (username === "admin" && password === "1234") {
        message.style.color = "green";
        message.textContent = `مرحباً ${username}! تم تسجيل الدخول بنجاح. علمك: ${document.getElementById('country').selectedOptions[0].text}`;
    } else {
        message.style.color = "red";
        message.textContent = "اسم المستخدم أو كلمة المرور غير صحيحة!";
    }
});