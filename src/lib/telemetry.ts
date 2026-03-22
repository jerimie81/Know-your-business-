// Basic telemetry implementation for GLO prototype

export const trackEvent = (eventName: string, properties?: Record<string, any>) => {
  if (typeof window === 'undefined') return;

  const eventData = {
    event: eventName,
    timestamp: new Date().toISOString(),
    url: window.location.href,
    ...properties
  };

  // For prototype, we log to console and potentially a local storage 'event log'
  console.log(`[GLO TELEMETRY]: ${eventName}`, eventData);

  try {
    const log = JSON.parse(localStorage.getItem('glo_telemetry_log') || '[]');
    log.push(eventData);
    localStorage.setItem('glo_telemetry_log', JSON.stringify(log.slice(-50))); // Keep last 50 events
  } catch (e) {
    console.error('Failed to save telemetry to localStorage', e);
  }
};

// Initialize telemetry on window for easier access in class components if needed
if (typeof window !== 'undefined') {
    (window as any).glotelemetry = { track: trackEvent };
}
