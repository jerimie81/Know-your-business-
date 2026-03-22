import { NextResponse } from 'next/server';
import { runGloAlgorithm } from '@/lib/google-ai';

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const { businessName, goal, neighborhood } = body;

    // Call the GLO Orchestration layer (handles both production Gemini and simulation fallback)
    const result = await runGloAlgorithm({ businessName, goal, neighborhood });

    // Format the response for the ResultsDashboard
    const response = {
      planName: `${businessName} Growth Plan`,
      goalSummary: goal,
      hotspots: result.hotspots || [],
      frictionGap: result.frictionGap || "Identifying market friction...",
      personas: [
        {
          name: result.persona || "Target Customer",
          motivations: result.persona === "The Equity Investor" ? "High-end quality and equity." : "Energy savings and rebates.",
          painPoint: "High-pressure sales and unreliable teams."
        }
      ],
      adStrategy: {
        facebook: "Focus on 'In-house Installers' and '35-year Local History'.",
        google: "Target 'Window Replacement' keywords with energy-saving hooks.",
        directMail: `Is your ${neighborhood} home ready for winter?`
      },
      rollout: {
        month1: "Foundation & Friction Gap ($4,000)",
        month2: "Hyper-Local Deep-Dive ($4,000)",
        month3: "Conversion & Scaling ($4,000)"
      },
      isSimulated: result.isSimulated || false
    };

    return NextResponse.json(response);
  } catch (error) {
    console.error('Orchestrator API Error:', error);
    return NextResponse.json({ error: 'Failed to generate plan' }, { status: 500 });
  }
}
