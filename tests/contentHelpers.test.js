const {
  getInitialApprovalStatus,
  isVisibleToPatient,
} = require("../helpers/contentHelpers");

describe("Article and Community Approval Unit Tests", () => {
  test("Doctor-created article or community starts as pending", () => {
    expect(getInitialApprovalStatus("doctor")).toBe("pending");
  });

  test("Admin-created article or community starts as approved", () => {
    expect(getInitialApprovalStatus("admin")).toBe("approved");
  });

  test("Approved content is visible to patients", () => {
    const content = {
      approval_status: "approved",
    };

    expect(isVisibleToPatient(content)).toBe(true);
  });

  test("Pending content is not visible to patients", () => {
    const content = {
      approval_status: "pending",
    };

    expect(isVisibleToPatient(content)).toBe(false);
  });

  test("Rejected content is not visible to patients", () => {
    const content = {
      approval_status: "rejected",
    };

    expect(isVisibleToPatient(content)).toBe(false);
  });
});