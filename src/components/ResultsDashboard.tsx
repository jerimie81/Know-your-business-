'use client';

import React from 'react';
import { MapPin, Target, Users, Megaphone, Calendar, Download } from 'lucide-react';

export default function ResultsDashboard() {
  return (
    <div className="w-full max-w-6xl mx-auto p-6 space-y-8 bg-white text-gray-900">
      {/* Header */}
      <div className="flex flex-col md:flex-row md:items-center md:justify-between border-b pb-6">
        <div>
          <h1 className="text-3xl font-bold">Homecastle Windows & Doors Plan</h1>
          <p className="text-gray-500">Goal: Identify London hotspots for high-end wood window replacements.</p>
        </div>
        <button className="mt-4 md:mt-0 inline-flex items-center justify-center rounded-md bg-blue-600 px-4 py-2 text-sm font-medium text-white hover:bg-blue-700 transition-colors">
          <Download className="mr-2 h-4 w-4" /> Export PDF
        </button>
      </div>

      {/* Key Insight: Friction Gap */}
      <div className="grid gap-6 md:grid-cols-2">
        <div className="p-6 border rounded-lg bg-blue-50">
          <div className="flex items-center space-x-2 text-blue-600 mb-4">
            <Target className="h-6 w-6" />
            <h2 className="text-xl font-bold">The Friction Gap</h2>
          </div>
          <p className="text-gray-700">
            Competitors in London are currently failing on <strong>"Warranty Ghosting"</strong> and <strong>"Sub-contractor Consistency."</strong>
          </p>
          <p className="mt-2 text-gray-700">
            <strong>Homecastle Play:</strong> Emphasize your 35-year history and in-house, factory-trained installers in all messaging.
          </p>
        </div>

        <div className="p-6 border rounded-lg bg-gray-50">
          <div className="flex items-center space-x-2 text-gray-900 mb-4">
            <MapPin className="h-6 w-6" />
            <h2 className="text-xl font-bold">Target Hotspots</h2>
          </div>
          <ul className="list-disc list-inside space-y-2 text-gray-700">
            <li><strong>Byron:</strong> High-value detached homes (1980-2000).</li>
            <li><strong>Stoneybrook:</strong> Mature suburbs with end-of-life windows.</li>
            <li><strong>Woodfield:</strong> Strict heritage wood requirements.</li>
          </ul>
        </div>
      </div>

      {/* Personas */}
      <div className="space-y-4">
        <div className="flex items-center space-x-2 text-gray-900">
          <Users className="h-6 w-6" />
          <h2 className="text-2xl font-bold">Customer Personas</h2>
        </div>
        <div className="grid gap-6 md:grid-cols-2">
          <div className="p-6 border rounded-lg">
            <h3 className="text-lg font-bold mb-2">The Equity Investor</h3>
            <p className="text-sm text-gray-500 mb-4">Byron, Masonville • $750k+ Homes</p>
            <p className="text-gray-700 italic">"I want the best for my home. No pushy sales, just heritage-grade quality."</p>
          </div>
          <div className="p-6 border rounded-lg">
            <h3 className="text-lg font-bold mb-2">The Efficiency Seeker</h3>
            <p className="text-sm text-gray-500 mb-4">Westmount, Whitehills • $500k-650k Homes</p>
            <p className="text-gray-700 italic">"Help me stop heating the outdoors and maximize my government rebates."</p>
          </div>
        </div>
      </div>

      {/* Ad Strategy */}
      <div className="space-y-4">
        <div className="flex items-center space-x-2 text-gray-900">
          <Megaphone className="h-6 w-6" />
          <h2 className="text-2xl font-bold">Ad Creative Strategy</h2>
        </div>
        <div className="grid gap-6 md:grid-cols-3">
          <div className="p-4 border rounded-lg bg-gray-50">
            <p className="text-xs font-bold text-blue-600 mb-1 uppercase tracking-wider">Facebook/IG</p>
            <p className="text-sm font-bold">"London's Trusted Heritage Specialists Since 1989."</p>
            <p className="text-xs text-gray-500 mt-2">Visual: Wood window install in Woodfield.</p>
          </div>
          <div className="p-4 border rounded-lg bg-gray-50">
            <p className="text-xs font-bold text-blue-600 mb-1 uppercase tracking-wider">Google Search</p>
            <p className="text-sm font-bold">"Stop Heating the Outdoors. Save 20% on Bills."</p>
            <p className="text-xs text-gray-500 mt-2">Target: High-intent replacement keywords.</p>
          </div>
          <div className="p-4 border rounded-lg bg-gray-50">
            <p className="text-xs font-bold text-blue-600 mb-1 uppercase tracking-wider">Direct Mail</p>
            <p className="text-sm font-bold">"Is your Byron home ready for the London winter?"</p>
            <p className="text-xs text-gray-500 mt-2">Offer: Free Energy Audit + $500 Off.</p>
          </div>
        </div>
      </div>

      {/* Timeline */}
      <div className="space-y-4">
        <div className="flex items-center space-x-2 text-gray-900">
          <Calendar className="h-6 w-6" />
          <h2 className="text-2xl font-bold">90-Day Rollout</h2>
        </div>
        <div className="overflow-x-auto">
          <table className="w-full text-sm text-left text-gray-500 border rounded-lg">
            <thead className="text-xs text-gray-700 uppercase bg-gray-100">
              <tr>
                <th className="px-6 py-3">Phase</th>
                <th className="px-6 py-3">Month 1</th>
                <th className="px-6 py-3">Month 2</th>
                <th className="px-6 py-3">Month 3</th>
              </tr>
            </thead>
            <tbody>
              <tr className="bg-white border-b">
                <th className="px-6 py-4 font-medium text-gray-900">Focus</th>
                <td className="px-6 py-4">Foundation & Friction Gap</td>
                <td className="px-6 py-4">Hyper-Local Deep-Dive</td>
                <td className="px-6 py-4">Conversion & Scaling</td>
              </tr>
              <tr className="bg-white border-b">
                <th className="px-6 py-4 font-medium text-gray-900">Budget</th>
                <td className="px-6 py-4">$4,000</td>
                <td className="px-6 py-4">$4,000</td>
                <td className="px-6 py-4">$4,000</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}
