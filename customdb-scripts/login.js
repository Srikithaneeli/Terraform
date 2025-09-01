// login.js - minimal example
function login(email, password, callback) {
  // Replace this with your DB lookup logic later.
  // For demo: accept test@example.com / password123
  if (email === "test@example.com" && password === "password123") {
    callback(null, {
      user_id: "customdb|123",
      email: email,
      email_verified: true
    });
  } else {
    callback(new WrongUsernameOrPasswordError(email));
  }
}
