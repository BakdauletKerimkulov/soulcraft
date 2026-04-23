/**
 * Date helpers for server-side date logic.
 *
 * The canonical "today" for a user is computed in their local timezone.
 * Client sends its IANA timezone; server honors it within sanity bounds.
 */

/**
 * Format a date as yyyy-MM-dd in the given IANA timezone.
 */
export function dateStringInTimezone(date: Date, timezone: string): string {
  try {
    const formatter = new Intl.DateTimeFormat("en-CA", {
      timeZone: timezone,
      year: "numeric",
      month: "2-digit",
      day: "2-digit",
    });
    return formatter.format(date);
  } catch (e) {
    throw new Error(`Invalid timezone: ${timezone}`);
  }
}

/**
 * Validate that a client-provided date is within ±1 day of real "today"
 * in the given timezone.
 */
export function validateRequestedDate(
  requestedDate: string,
  timezone: string
): boolean {
  const now = new Date();
  const today = dateStringInTimezone(now, timezone);
  const yesterday = dateStringInTimezone(
    new Date(now.getTime() - 24 * 3600 * 1000),
    timezone
  );
  const tomorrow = dateStringInTimezone(
    new Date(now.getTime() + 24 * 3600 * 1000),
    timezone
  );
  return [yesterday, today, tomorrow].includes(requestedDate);
}
