import { dateStringInTimezone } from "../core/date";

describe("dateStringInTimezone", () => {
  it("formats date in UTC", () => {
    const date = new Date("2026-04-20T12:00:00Z");
    expect(dateStringInTimezone(date, "UTC")).toBe("2026-04-20");
  });

  it("respects timezone offset", () => {
    // Midnight UTC = next day in Asia/Almaty (+6)
    const date = new Date("2026-04-20T22:00:00Z");
    expect(dateStringInTimezone(date, "Asia/Almaty")).toBe("2026-04-21");
  });

  it("handles US timezone (behind UTC)", () => {
    // 2 AM UTC = still previous day in US Pacific (-7 in April DST)
    const date = new Date("2026-04-20T02:00:00Z");
    expect(dateStringInTimezone(date, "America/Los_Angeles")).toBe("2026-04-19");
  });

  it("throws on invalid timezone", () => {
    const date = new Date("2026-04-20T12:00:00Z");
    expect(() => dateStringInTimezone(date, "Invalid/Zone")).toThrow(
      "Invalid timezone"
    );
  });

  it("formats with zero-padded month and day", () => {
    const date = new Date("2026-01-05T12:00:00Z");
    expect(dateStringInTimezone(date, "UTC")).toBe("2026-01-05");
  });
});
