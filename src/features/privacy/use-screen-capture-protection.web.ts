export function useScreenCaptureProtection() {
  // Browsers cannot prevent screenshots or screen recordings.
  return { ready: true, deviceError: false };
}
