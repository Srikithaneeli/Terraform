// get-user.js - minimal example
function getByEmail(email, callback) {
  if (email === "test@example.com") {
    callback(null, {
      user_id: "customdb|123",
      email: email,
      email_verified: true
    });
  } else {
    callback(null); // user not found
  }
}
