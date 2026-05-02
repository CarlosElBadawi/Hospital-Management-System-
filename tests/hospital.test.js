const request = require("supertest");
const app = require("../index");

describe("Hospital Management System - Route Tests", () => {
  test("Signup page loads successfully", async () => {
    const res = await request(app).get("/signup");

    expect(res.statusCode).toBe(200);
    expect(res.text).toContain("Sign Up");
  });

  test("Login page loads successfully", async () => {
    const res = await request(app).get("/login");

    expect(res.statusCode).toBe(200);
    expect(res.text).toContain("Login");
  });

  test("Unauthenticated user cannot access booking page", async () => {
    const res = await request(app).get("/book");

    expect(res.statusCode).toBe(302);
    expect(res.headers.location).toBe("/login");
  });

  test("Unauthenticated user cannot access room reservation page", async () => {
    const res = await request(app).get("/reserveroom");

    expect(res.statusCode).toBe(302);
    expect(res.headers.location).toBe("/login");
  });

  test("Unauthenticated user cannot access admin doctors page", async () => {
    const res = await request(app).get("/admin/doctors");

    expect(res.statusCode).toBe(302);
  });

  test("Unauthenticated user cannot access doctor dashboard", async () => {
    const res = await request(app).get("/doctor");

    expect(res.statusCode).toBe(302);
  });

  test("Blog page requires login", async () => {
    const res = await request(app).get("/blog");

    expect(res.statusCode).toBe(302);
    expect(res.headers.location).toBe("/login");
  });

  test("Community page requires login", async () => {
    const res = await request(app).get("/community");

    expect(res.statusCode).toBe(302);
    expect(res.headers.location).toBe("/login");
  });
});
test("Signup page contains patient and doctor options", async () => {
  const res = await request(app).get("/signup");

  expect(res.statusCode).toBe(200);
  expect(res.text).toContain("Patient");
  expect(res.text).toContain("Doctor");
});

test("Signup page does not contain admin signup option", async () => {
  const res = await request(app).get("/signup");

  expect(res.statusCode).toBe(200);
  expect(res.text).not.toContain('value="admin"');
});

test("Doctor signup fields are present", async () => {
  const res = await request(app).get("/signup");

  expect(res.statusCode).toBe(200);
  expect(res.text).toContain("specialty");
  expect(res.text).toContain("availability_start");
  expect(res.text).toContain("availability_end");
});