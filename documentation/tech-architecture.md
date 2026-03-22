# Tech Architecture Document: GLO (Geomarketing Location-intelligence Orchestrator)

## 1. High-Level Architecture
GLO will follow a modern, full-stack architecture designed for scalability, performance, and seamless AI integration.

### Frontend
- **Framework:** Next.js 15+ (App Router)
- **Styling:** Tailwind CSS + Framer Motion (for smooth animations)
- **UI Components:** shadcn/ui + Radix UI (for accessibility)
- **Maps:** `@googlemaps/react-wrapper` (for interactive Map UI)

### AI Orchestration
- **Reasoning Backbone:** Gemini 1.5 Pro (Vertex AI) for complex plan generation.
- **Workflow Orchestration:** Vertex AI Agent Builder & ADK for managing multi-agent sequences (Research -> Plan -> Content).
- **Knowledge Grounding (RAG):** Vertex AI Search (Discovery Engine) for grounding AI in GLO's SQL knowledge bases.
- **Specialized Services:**
  - **Natural Language AI:** For automated competitor sentiment analysis.
  - **Vision AI:** For property architectural style detection via Street View.
  - **Document AI:** For pre-filling heritage permit and rebate applications.

### Data & Storage
- **Primary Database:** Supabase (PostgreSQL with PostGIS for spatial queries)
- **Vector Store:** Supabase pgvector or Pinecone (for semantic search over KBs)
- **Caching:** Redis (Upstash) for API response caching

### Hosting & Infrastructure
- **Web App:** Vercel (Edge deployment)
- **AI Workloads:** Google Cloud Platform (Cloud Run, Vertex AI)
- **Monitoring:** Sentry (Error tracking), PostHog (Analytics)

## 2. Data Flow Diagram (The "Algorithmic" Logic)

### Step 1: User Input
User (Homeowner/Business Owner) enters goal/business name → Next.js Frontend.

### Step 2: Agent Onboarding
Gemini Agent (Vertex AI) → Frontend Chat UI.
Agent queries the User for the "Golden Questions" (Location, Goal, Style).

### Step 3: Local Intelligence Gathering
Backend API calls:
- **Google Places API:** Identify local competitors and their reviews.
- **Natural Language AI:** Extract specific sentiment patterns from reviews.
- **Supabase/PostGIS:** Query target neighborhood hotspots based on construction era.
- **Vertex AI Search:** Query curated Knowledge Bases via Discovery Engine.

### Step 4: Reasoning & Plan Generation
Vertex AI Agent Builder coordinates:
- **Research Agent:** Processes reviews and hotspot data.
- **Plan Agent:** Leverages Gemini 1.5 Pro to synthesize data into a business strategy.
- **Content Agent:** Generates ad creative and persona-specific messaging.

### Step 5: Final Delivery
Frontend renders interactive maps and lead-gen components.
User exports final plan via a serverless PDF generator (e.g., Puppeteer/Cloud Run).

## 3. Key API Integrations
- **Google Maps Platform:**
  - Places API (Nearby Search, Details, Reviews)
  - Maps JavaScript API (Visualization)
  - Geocoding API (Address validation)
- **Gemini API (Vertex AI):**
  - Text-to-Text (Reasoning, Plan Generation)
  - Multimodal (Image analysis for storefronts - future scope)
- **Supabase API:**
  - SQL/PostGIS (Spatial data storage)
  - Auth (User management)

## 4. Security & Compliance
- **Data Encryption:** TLS 1.3 for all data in transit; AES-256 for data at rest.
- **Privacy:** SOC 2 Type II compliant hosting; explicit user consent for data collection.
- **Rate Limiting:** Protect APIs via Cloudflare/Vercel Middleware.
