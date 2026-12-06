export default function HomePage() {
  return (
    <main style={{ maxWidth: 960, margin: "64px auto", padding: "0 24px" }}>
      <p style={{ color: "#64748b", fontSize: 12, letterSpacing: 1 }}>PROJECT FOUNDATION · PHASE 1</p>
      <h1>Multi-Website Content Automation</h1>
      <p>
        A unified workspace for permitted product data collection, media metadata,
        content review, and Telegram distribution.
      </p>
      <section style={{ marginTop: 32, padding: 24, border: "1px solid #e2e8f0", borderRadius: 12 }}>
        <h2>Foundation status</h2>
        <p>Frontend scaffold is in place. Scraping, media, approval, and publishing modules are planned for later phases.</p>
        <p><strong>API health:</strong> Configure the API service and visit <code>/health</code>.</p>
      </section>
    </main>
  );
}
