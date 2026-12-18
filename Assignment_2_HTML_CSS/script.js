// Basic front-end form checks. This demo does not connect to a database.
document.addEventListener("DOMContentLoaded", function () {
  const registerForm = document.getElementById("registerForm");

  if (registerForm) {
    registerForm.addEventListener("submit", function (event) {
      event.preventDefault();

      const password = document.getElementById("password").value;
      const confirmPassword = document.getElementById("confirmPassword").value;

      if (password !== confirmPassword) {
        alert("Password and Confirm Password do not match.");
        return;
      }

      alert("Registration form submitted successfully!");
      registerForm.reset();
    });
  }

  const loginForm = document.getElementById("loginForm");

  if (loginForm) {
    loginForm.addEventListener("submit", function (event) {
      event.preventDefault();
      alert("Login form submitted successfully!");
      loginForm.reset();
    });
  }
});
