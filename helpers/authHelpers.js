function canDoctorLogin(user) {
  if (user.role !== "doctor") {
    return true;
  }

  return user.doctor_status === "approved";
}

module.exports = {
  canDoctorLogin,
};