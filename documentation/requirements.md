# Requirements Document: GLO (Geomarketing Location-intelligence Orchestrator)

## 1. Product Vision
GLO is a professional, marketable, and maintainable web-based application that empowers small-to-medium local businesses (starting in London, ON) to make data-driven location and marketing decisions with minimal expertise. Users can input a simple goal (e.g., "Where should I open my second store?" or "Help my shop get more walk-ins") and GLO automatically leverages Google Maps, Gemini AI, and curated knowledge bases to deliver actionable, production-ready plans.

## 2. Target Audience
- **Primary:** Small-to-medium local business owners (retail, service, hospitality).
- **Secondary:** Marketing consultants and franchisors looking for localized intelligence.

## 3. Core Features (MVP)
### 3.1. "The Golden Question" Onboarding
A conversational interface (powered by Gemini) that guides users through identifying their location, neighborhood hotspots, and core business goals in under 3 minutes.

### 3.2. Automated Market Analysis (The "Algorithm")
- **Dynamic Hotspot Mapping:** Identify high-potential neighborhoods based on housing age, income, and business density (leveraging Google Maps + Places API).
- **Competitor Friction Analysis:** Scrape and analyze local competitor reviews to identify "Friction Gaps" (leveraging Google Maps API + Gemini Sentiment Analysis).

### 3.3. Gemini-Powered Marketing Orchestrator
- **Persona Generation:** Automatically create 2-3 detailed customer personas for the user's business.
- **Content & Ad Creation:** Generate localized ad copy and creative briefs (FB/IG, Google Search, Direct Mail) based on identified hotspots and friction gaps.
- **Rollout Timeline & Budget:** Produce a 90-day execution plan with estimated budget allocations for London, ON.

### 3.4. Location Intelligence Reports
- **Visual Maps:** Interactive Google Maps view showing target hotspots, competitors, and potential sites.
- **Export Deliverables:** High-quality PDF and Google Doc exports of all generated plans and reports.

## 4. User Journey (The "One-Sentence Goal" Flow)
1. **Input:** User enters their business name and a one-sentence goal.
2. **Analysis:** GLO identifies the business type, location, and local market context.
3. **Refinement:** The Gemini Agent asks 3-5 "Golden Questions" to narrow the focus.
4. **Output:** GLO delivers a comprehensive, visualized marketing or location plan in < 5 minutes.

## 5. Non-Functional Requirements
- **User-Knowledge Minimization:** Every feature must work with < 50 words of input.
- **Performance:** Most queries must return results in < 5 seconds.
- **Design:** Modern, clean, and mobile-first UI using shadcn/ui and Tailwind CSS.
- **Accessibility:** Must comply with WCAG 2.2 AA standards.
- **Maintainability:** Written in TypeScript with a modular, well-documented architecture.

## 6. Future Scope (v1.0+)
- **Multi-City Support:** Expand beyond London, ON to other cities in Canada and the US.
- **Real-Time Data Integration:** Connect to live foot traffic and demographic datasets.
- **Stripe Integration:** Monetize via a subscription model (Pro/Enterprise tiers).
- **Automated Ad Deployment:** Directly publish generated ads to Meta and Google Ads platforms.
