'use client';

import React, { useState } from 'react';
import { Send, User, Bot } from 'lucide-react';

interface Message {
  role: 'user' | 'bot';
  content: string;
}

export default function Onboarding() {
  const [messages, setMessages] = useState<Message[]>([
    { role: 'bot', content: "Hi! I'm GLO. I help London homeowners upgrade their windows and doors with zero stress. To get started, what neighborhood in London are you in?" }
  ]);
  const [input, setInput] = useState('');
  const [step, setStep] = useState(1);

  const handleSend = (e: React.FormEvent) => {
    e.preventDefault();
    if (!input.trim()) return;

    const newMessages = [...messages, { role: 'user', content: input } as Message];
    setMessages(newMessages);
    setInput('');

    // Simple bot logic for the prototype
    setTimeout(() => {
      let botResponse = "";
      if (step === 1) {
        botResponse = `Excellent, ${input} has some beautiful homes. Are you looking to increase your home's equity, or are you primarily focused on reducing those monthly energy bills?`;
        setStep(2);
      } else if (step === 2) {
        botResponse = "Many of our neighbors mention they've had issues with pushy salespeople or sub-contractors in the past. What's the most important thing for you in a window project? (e.g., Quality, Price, or Speed?)";
        setStep(3);
      } else if (step === 3) {
        botResponse = "Got it. Is your home in a heritage district like Wortley Village, or a more modern subdivision?";
        setStep(4);
      } else if (step === 4) {
        botResponse = "With the winter coming up in London, have you noticed any drafts or significant heat gain in specific rooms?";
        setStep(5);
      } else {
        botResponse = "Perfect! I've gathered everything I need. Generating your custom marketing and location plan now...";
      }
      setMessages([...newMessages, { role: 'bot', content: botResponse }]);
    }, 1000);
  };

  return (
    <div className="flex flex-col h-[600px] w-full max-w-2xl border rounded-lg bg-white shadow-sm overflow-hidden">
      {/* Chat Messages */}
      <div className="flex-1 p-4 space-y-4 overflow-y-auto" aria-live="polite">
        {messages.map((msg, idx) => (
          <div key={idx} className={`flex ${msg.role === 'user' ? 'justify-end' : 'justify-start'} animate-in fade-in slide-in-from-bottom-2 duration-300`}>
            <div className={`flex items-start max-w-[80%] space-x-2 ${msg.role === 'user' ? 'flex-row-reverse space-x-reverse' : ''}`}>
              <div className={`p-2 rounded-full ${msg.role === 'user' ? 'bg-blue-600 text-white' : 'bg-gray-100 text-gray-900'}`}>
                {msg.role === 'user' ? <User size={16} /> : <Bot size={16} />}
              </div>
              <div className={`p-3 rounded-lg text-sm shadow-sm ${msg.role === 'user' ? 'bg-blue-600 text-white' : 'bg-gray-100 text-gray-900'}`}>
                {msg.content}
              </div>
            </div>
          </div>
        ))}
      </div>

      {/* Input Bar */}
      <form onSubmit={handleSend} className="p-4 border-t bg-gray-50 flex items-center space-x-2">
        <input
          className="flex-1 h-10 px-3 rounded-md border border-input bg-background text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          placeholder="Type your answer..."
          value={input}
          onChange={(e) => setInput(e.target.value)}
        />
        <button
          type="submit"
          className="p-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition-colors"
        >
          <Send size={18} />
        </button>
      </form>
    </div>
  );
}
