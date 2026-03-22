# AI Agent Workflows: GLO (Geomarketing Location-intelligence Orchestrator)

## 1. Onboarding & Goal Analysis Workflow
### Step 1: Input Trigger
- User enters business name and goal in the GLO hero section.

### Step 2: Context Retrieval
- **Google Places API:** Fetch business details (address, category, reviews).
- **Vertex AI Search:** Query curated knowledge bases (e.g., London neighborhoods, heritage districts).

### Step 3: Agent Reasoning (Gemini)
- Identify the "Golden Questions" based on the business type and goal.
- Generate a natural language response (e.g., "Hi, I'm GLO. I help London homeowners...")

### Step 4: Iterative Refinement
- Present the questions to the user in a chat interface.
- Process the user's responses and update the "Goal Model" in real-time.

## 2. Market & Competitor Analysis Workflow
### Step 1: Neighborhood Hotspot Mapping
- Query Supabase/PostGIS for target neighborhood data (housing age, income, business density).
- Generate a heatmap overlay for the Google Maps UI.

### Step 2: Friction Gap Analysis
- Fetch competitor reviews (leveraging Google Places API).
- **Gemini Sentiment Analysis:** Extract key pain points (e.g., "sales pressure," "poor quality," "delayed service").
- Identify the unique "Friction Gap" for the user's business.

## 3. Marketing & Content Generation Workflow
### Step 1: Persona Development
- Based on the Goal Model and Market Analysis, generate 2-3 detailed customer personas.

### Step 2: Content Strategy
- Create localized ad copy (FB/IG, Google Search, Direct Mail) that addresses the persona motivations and friction gaps.
- Generate a 90-day rollout timeline and budget allocation for London, ON.

### Step 3: Output Generation
- Compile the reasoning, market analysis, personas, and ad assets into a final report.
- Renders the interactive results dashboard and generates the PDF export.

## 4. Feedback & Iteration Workflow
### Step 1: Review & Action
- User reviews the final plan and clicks "Export PDF" or "Share with Team."

### Step 2: Model Improvement
- Track user feedback (e.g., "Helpful," "Needs improvement") to fine-tune the Gemini Agent's reasoning over time.

### Step 3: Deployment (Future Scope)
- Automatically deploy the generated ad assets to Meta and Google Ads platforms.
