const { canDoctorLogin } = require("../helpers/authHelpers");

describe("Doctor Approval Unit Tests", () => {
  test("Approved doctor can login", () => {
    const user = {
      role: "doctor",
      doctor_status: "approved",
    };

    expect(canDoctorLogin(user)).toBe(true);
  });

  test("Pending doctor cannot login", () => {
    const user = {
      role: "doctor",
      doctor_status: "pending",
    };

    expect(canDoctorLogin(user)).toBe(false);
  });

  test("Rejected doctor cannot login", () => {
    const user = {
      role: "doctor",
      doctor_status: "rejected",
    };

    expect(canDoctorLogin(user)).toBe(false);
  });

  test("Patient can login without doctor approval", () => {
    const user = {
      role: "user",
      doctor_status: null,
    };

    expect(canDoctorLogin(user)).toBe(true);
  });

  test("Admin can login without doctor approval", () => {
    const user = {
      role: "admin",
      doctor_status: null,
    };

    expect(canDoctorLogin(user)).toBe(true);
  });
});