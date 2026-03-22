'use client';

import React, { useState, useEffect } from 'react';
import { Search, MapPin, Target, BarChart3, Zap } from 'lucide-react';
import Onboarding from '../components/Onboarding';
import ResultsDashboard from '../components/ResultsDashboard';
import { trackEvent } from '@/lib/telemetry';

export default function Home() {
  const [view, setView] = useState<'home' | 'onboarding' | 'results'>('home');
  const [isDemoMode, setIsDemoMode] = useState(true);

  useEffect(() => {
    trackEvent('page_view', { view: 'home' });
  }, []);

  const handleLaunch = () => {
    trackEvent('cta_click', { action: 'launch_orchestrator' });
    setView('onboarding');
  };

  const handleHome = () => {
    trackEvent('navigation', { to: 'home' });
    setView('home');
  };

  return (
    <div className="flex flex-col min-h-screen bg-white text-gray-900">
      {/* Demo Banner */}
      {isDemoMode && (
        <div className="bg-blue-600 text-white text-center py-2 px-4 text-sm font-medium">
          DEMO MODE: All data and results are currently simulated for prototype purposes.
          <button 
            className="ml-4 underline hover:text-blue-100"
            onClick={() => {
                trackEvent('demo_mode_toggle', { status: 'disabled' });
                setIsDemoMode(false);
            }}
          >
            Disable
          </button>
        </div>
      )}

      {/* Header */}
      <header className="px-4 lg:px-6 h-14 flex items-center border-b bg-white">
        <div className="flex items-center justify-center cursor-pointer" onClick={handleHome}>
          <Zap className="h-6 w-6 text-blue-600" />
          <span className="ml-2 text-xl font-bold">GLO</span>
        </div>
        <nav className="ml-auto flex gap-4 sm:gap-6 items-center">
          <button className="text-sm font-medium hover:underline underline-offset-4" onClick={handleHome}>
            Home
          </button>
          {!isDemoMode && (
            <button 
              className="text-xs bg-gray-100 hover:bg-gray-200 px-2 py-1 rounded"
              onClick={() => {
                trackEvent('demo_mode_toggle', { status: 'enabled' });
                setIsDemoMode(true);
              }}
            >
              Enable Demo
            </button>
          )}
          <a className="text-sm font-medium hover:underline underline-offset-4" href="#">
            Features
          </a>
        </nav>
      </header>

      <main className="flex-1 flex flex-col items-center">
        {view === 'home' && (
          <>
            {/* Hero Section */}
            <section className="w-full py-12 md:py-24 lg:py-32 xl:py-48 bg-blue-50 flex justify-center">
              <div className="container px-4 md:px-6">
                <div className="flex flex-col items-center space-y-4 text-center">
                  <div className="space-y-2">
                    <h1 className="text-3xl font-bold tracking-tighter sm:text-4xl md:text-5xl lg:text-6xl/none">
                      London's #1 AI-Powered Marketing Orchestrator
                    </h1>
                    <p className="mx-auto max-w-[700px] text-gray-500 md:text-xl dark:text-gray-400">
                      Get a professional marketing or location plan in &lt; 5 minutes.
                      Powered by Google Maps and Gemini AI.
                    </p>
                  </div>
                  <div className="w-full max-w-sm space-y-2">
                    <div className="flex space-x-2">
                      <button
                        className="inline-flex w-full items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 bg-blue-600 text-white hover:bg-blue-700 h-10 px-8 py-2"
                        onClick={handleLaunch}
                      >
                        Launch Orchestrator
                      </button>
                    </div>
                  </div>
                </div>
              </div>
            </section>

            {/* Features Section */}
            <section className="w-full py-12 md:py-24 lg:py-32 flex justify-center">
              <div className="container px-4 md:px-6">
                <div className="grid gap-10 sm:grid-cols-2 lg:grid-cols-3">
                  <div className="flex flex-col items-center space-y-4 text-center">
                    <div className="p-4 bg-blue-100 rounded-full text-blue-600">
                      <Search className="h-6 w-6" />
                    </div>
                    <h3 className="text-xl font-bold">Golden Questions</h3>
                    <p className="text-gray-500">
                      Identify high-leverage inputs to generate massive intelligence with minimal effort.
                    </p>
                  </div>
                  <div className="flex flex-col items-center space-y-4 text-center">
                    <div className="p-4 bg-blue-100 rounded-full text-blue-600">
                      <MapPin className="h-6 w-6" />
                    </div>
                    <h3 className="text-xl font-bold">Hotspot Mapping</h3>
                    <p className="text-gray-500">
                      Dynamic neighborhood mapping based on housing age, income, and business density.
                    </p>
                  </div>
                  <div className="flex flex-col items-center space-y-4 text-center">
                    <div className="p-4 bg-blue-100 rounded-full text-blue-600">
                      <Target className="h-6 w-6" />
                    </div>
                    <h3 className="text-xl font-bold">Friction Gap Analysis</h3>
                    <p className="text-gray-500">
                      Identify unique market opportunities by analyzing competitor reviews and pain points.
                    </p>
                  </div>
                </div>
              </div>
            </section>
          </>
        )}

        {view === 'onboarding' && (
          <section className="w-full py-12 flex flex-col justify-center items-center h-full min-h-[80vh] space-y-4">
            <Onboarding />
            <button 
              className="text-sm text-gray-500 hover:text-blue-600 underline"
              onClick={() => {
                trackEvent('demo_action', { type: 'skip_to_results' });
                setView('results');
              }}
            >
              Skip to Results (Prototype Demo)
            </button>
          </section>
        )}

        {view === 'results' && (
          <section className="w-full py-12 flex justify-center items-center animate-in fade-in zoom-in-95 duration-500">
            <ResultsDashboard />
          </section>
        )}
      </main>

      {/* Footer */}
      <footer className="flex flex-col gap-2 sm:flex-row py-6 w-full shrink-0 items-center px-4 md:px-6 border-t">
        <p className="text-xs text-gray-500">© 2026 GLO Intelligence. All rights reserved.</p>
        <nav className="sm:ml-auto flex gap-4 sm:gap-6">
          <a className="text-xs hover:underline underline-offset-4" href="#">
            Terms of Service
          </a>
          <a className="text-xs hover:underline underline-offset-4" href="#">
            Privacy Policy
          </a>
        </nav>
      </footer>
    </div>
  );
}
