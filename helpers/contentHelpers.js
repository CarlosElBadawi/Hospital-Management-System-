function getInitialApprovalStatus(role) {
  if (role === "doctor") {
    return "pending";
  }

  if (role === "admin") {
    return "approved";
  }

  return "pending";
}

function isVisibleToPatient(content) {
  return content.approval_status === "approved";
}

module.exports = {
  getInitialApprovalStatus,
  isVisibleToPatient,
};