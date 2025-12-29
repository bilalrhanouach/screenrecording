import React, { useState } from 'react';
import { Settings, Mic, Volume2, Video, Gauge, Compass, Camera, Timer, Folder, ChevronRight, Play, Share2, Grid3x3, FileVideo, Wrench } from 'lucide-react';

export default function DesignSystem() {
  const [micEnabled, setMicEnabled] = useState(true);
  const [systemAudioEnabled, setSystemAudioEnabled] = useState(false);
  const [internalAudioEnabled, setInternalAudioEnabled] = useState(true);
  const [microphoneEnabled, setMicrophoneEnabled] = useState(false);
  const [showTouches, setShowTouches] = useState(false);
  const [cameraFaceCam, setCameraFaceCam] = useState(true);
  const [volumeLevel, setVolumeLevel] = useState(80);

  return (
    <div className="min-h-screen bg-[#0A1612] text-white p-8">
      {/* Design System Header */}
      <div className="max-w-7xl mx-auto">
        <div className="mb-12">
          <h1 className="text-4xl font-bold mb-2">SaaS Design System</h1>
          <p className="text-gray-400">Comprehensive UI component library</p>
        </div>

        {/* Color Palette */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Color Palette</h2>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-6">
            <div className="space-y-3">
              <div className="h-24 bg-[#00FF66] rounded-lg"></div>
              <div>
                <p className="font-medium">Primary Green</p>
                <p className="text-sm text-gray-400">#00FF66</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#0A1612] border border-gray-700 rounded-lg"></div>
              <div>
                <p className="font-medium">Background Dark</p>
                <p className="text-sm text-gray-400">#0A1612</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#152820] rounded-lg"></div>
              <div>
                <p className="font-medium">Card Background</p>
                <p className="text-sm text-gray-400">#152820</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#1F3830] rounded-lg"></div>
              <div>
                <p className="font-medium">Elevated Surface</p>
                <p className="text-sm text-gray-400">#1F3830</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#7B61FF] rounded-lg"></div>
              <div>
                <p className="font-medium">Accent Purple</p>
                <p className="text-sm text-gray-400">#7B61FF</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#FF6B4A] rounded-lg"></div>
              <div>
                <p className="font-medium">Accent Orange</p>
                <p className="text-sm text-gray-400">#FF6B4A</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#4A9EFF] rounded-lg"></div>
              <div>
                <p className="font-medium">Accent Blue</p>
                <p className="text-sm text-gray-400">#4A9EFF</p>
              </div>
            </div>
            <div className="space-y-3">
              <div className="h-24 bg-[#FF4A6B] rounded-lg"></div>
              <div>
                <p className="font-medium">Destructive Red</p>
                <p className="text-sm text-gray-400">#FF4A6B</p>
              </div>
            </div>
          </div>
        </section>

        {/* Typography */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Typography</h2>
          <div className="bg-[#152820] rounded-2xl p-8 space-y-4">
            <div>
              <h1 className="text-3xl font-bold mb-1">Heading 1 - Bold</h1>
              <p className="text-sm text-gray-400">32px / 2rem - Bold</p>
            </div>
            <div>
              <h2 className="text-2xl font-semibold mb-1">Heading 2 - Semibold</h2>
              <p className="text-sm text-gray-400">24px / 1.5rem - Semibold</p>
            </div>
            <div>
              <h3 className="text-xl font-semibold mb-1">Heading 3 - Semibold</h3>
              <p className="text-sm text-gray-400">20px / 1.25rem - Semibold</p>
            </div>
            <div>
              <p className="text-base mb-1">Body Text - Regular</p>
              <p className="text-sm text-gray-400">16px / 1rem - Regular</p>
            </div>
            <div>
              <p className="text-sm mb-1">Small Text - Regular</p>
              <p className="text-xs text-gray-400">14px / 0.875rem - Regular</p>
            </div>
            <div>
              <p className="text-xs text-gray-400 mb-1">Caption - Regular</p>
              <p className="text-xs text-gray-500">12px / 0.75rem - Regular</p>
            </div>
          </div>
        </section>

        {/* Buttons */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Buttons</h2>
          <div className="bg-[#152820] rounded-2xl p-8">
            <div className="space-y-6">
              {/* Primary Button */}
              <div>
                <p className="text-sm text-gray-400 mb-3">Primary Button</p>
                <button className="bg-[#00FF66] text-black px-8 py-4 rounded-2xl font-semibold hover:bg-[#00DD55] transition-colors w-full">
                  Start Recording
                </button>
              </div>

              {/* Secondary Button */}
              <div>
                <p className="text-sm text-gray-400 mb-3">Secondary Button</p>
                <button className="bg-[#1F3830] text-white px-8 py-4 rounded-2xl font-semibold hover:bg-[#2A4840] transition-colors w-full">
                  Start Navigation
                </button>
              </div>

              {/* Icon Button */}
              <div>
                <p className="text-sm text-gray-400 mb-3">Icon Button</p>
                <button className="bg-[#1F3830] text-white p-4 rounded-2xl hover:bg-[#2A4840] transition-colors">
                  <Settings className="w-6 h-6" />
                </button>
              </div>

              {/* Circular Record Button */}
              <div>
                <p className="text-sm text-gray-400 mb-3">Circular Record Button</p>
                <div className="flex justify-center">
                  <button className="relative w-52 h-52 rounded-full bg-[#00FF66] flex items-center justify-center group hover:scale-105 transition-transform">
                    <div className="absolute inset-0 rounded-full border-4 border-[#00FF66] opacity-30"></div>
                    <div className="absolute inset-3 rounded-full border-2 border-[#00FF66]"></div>
                    <div className="w-16 h-16 bg-black rounded-full"></div>
                    <span className="absolute bottom-8 font-bold text-black tracking-widest">REC</span>
                  </button>
                </div>
              </div>

              {/* Toggle Button Group */}
              <div>
                <p className="text-sm text-gray-400 mb-3">Toggle Button Group</p>
                <div className="flex gap-4">
                  <button 
                    className={`flex-1 px-6 py-4 rounded-2xl font-medium transition-all ${
                      micEnabled 
                        ? 'bg-[#00FF66] text-black' 
                        : 'bg-[#1F3830] text-white hover:bg-[#2A4840]'
                    }`}
                    onClick={() => setMicEnabled(!micEnabled)}
                  >
                    <Mic className="w-5 h-5 mx-auto mb-1" />
                    Microphone
                  </button>
                  <button 
                    className={`flex-1 px-6 py-4 rounded-2xl font-medium transition-all ${
                      systemAudioEnabled 
                        ? 'bg-[#00FF66] text-black' 
                        : 'bg-[#1F3830] text-white hover:bg-[#2A4840]'
                    }`}
                    onClick={() => setSystemAudioEnabled(!systemAudioEnabled)}
                  >
                    <Volume2 className="w-5 h-5 mx-auto mb-1" />
                    System Audio
                  </button>
                </div>
              </div>
            </div>
          </div>
        </section>

        {/* Status Indicator */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Status Indicators</h2>
          <div className="bg-[#152820] rounded-2xl p-8">
            <div className="space-y-4">
              <div className="flex items-center gap-3">
                <div className="w-3 h-3 bg-[#00FF66] rounded-full"></div>
                <span className="text-xs text-gray-400 uppercase tracking-wider">STATUS</span>
              </div>
              <div>
                <h3 className="text-xl font-semibold">Ready to Record</h3>
              </div>
            </div>
          </div>
        </section>

        {/* Settings List Items */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Settings List Items</h2>
          <div className="bg-[#152820] rounded-2xl p-8 space-y-4">
            {/* List Item with Value & Chevron */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl hover:bg-[#2A4840] transition-colors cursor-pointer">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#4A9EFF] rounded-lg flex items-center justify-center">
                  <Video className="w-5 h-5" />
                </div>
                <span className="font-medium">Resolution</span>
              </div>
              <div className="flex items-center gap-2">
                <span className="text-gray-400">1080p</span>
                <ChevronRight className="w-5 h-5 text-gray-400" />
              </div>
            </div>

            {/* List Item with Accent Color */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl hover:bg-[#2A4840] transition-colors cursor-pointer">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#7B61FF] rounded-lg flex items-center justify-center">
                  <Video className="w-5 h-5" />
                </div>
                <span className="font-medium">Frame Rate</span>
              </div>
              <div className="flex items-center gap-2">
                <span className="text-[#00FF66]">60 FPS</span>
                <ChevronRight className="w-5 h-5 text-gray-400" />
              </div>
            </div>

            {/* List Item with Icon Badge */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl hover:bg-[#2A4840] transition-colors cursor-pointer">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#FF6B4A] rounded-lg flex items-center justify-center">
                  <Gauge className="w-5 h-5" />
                </div>
                <span className="font-medium">Bitrate</span>
              </div>
              <div className="flex items-center gap-2">
                <span className="text-gray-400">Auto (12Mbps)</span>
                <ChevronRight className="w-5 h-5 text-gray-400" />
              </div>
            </div>

            {/* List Item with Secondary Text */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl hover:bg-[#2A4840] transition-colors cursor-pointer">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#4AE3C6] rounded-lg flex items-center justify-center">
                  <Compass className="w-5 h-5" />
                </div>
                <span className="font-medium">Orientation</span>
              </div>
              <div className="flex items-center gap-2">
                <span className="text-gray-400">Auto</span>
                <ChevronRight className="w-5 h-5 text-gray-400" />
              </div>
            </div>
          </div>
        </section>

        {/* Toggle Switches */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Toggle Switches</h2>
          <div className="bg-[#152820] rounded-2xl p-8 space-y-4">
            {/* Toggle with Icon - ON State */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#FF69B4] rounded-lg flex items-center justify-center">
                  <Volume2 className="w-5 h-5" />
                </div>
                <div>
                  <p className="font-medium">Internal Audio</p>
                  <p className="text-sm text-gray-400">Record system sounds</p>
                </div>
              </div>
              <button 
                className={`relative w-14 h-8 rounded-full transition-colors ${
                  internalAudioEnabled ? 'bg-[#00FF66]' : 'bg-gray-600'
                }`}
                onClick={() => setInternalAudioEnabled(!internalAudioEnabled)}
              >
                <div className={`absolute top-1 w-6 h-6 bg-white rounded-full transition-transform flex items-center justify-center ${
                  internalAudioEnabled ? 'translate-x-7' : 'translate-x-1'
                }`}>
                  {internalAudioEnabled && <span className="text-[#00FF66] text-xs">✓</span>}
                </div>
              </button>
            </div>

            {/* Toggle with Icon - OFF State */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#FF69B4] rounded-lg flex items-center justify-center">
                  <Mic className="w-5 h-5" />
                </div>
                <div>
                  <p className="font-medium">Microphone</p>
                  <p className="text-sm text-gray-400">Record voice commentary</p>
                </div>
              </div>
              <button 
                className={`relative w-14 h-8 rounded-full transition-colors ${
                  microphoneEnabled ? 'bg-[#00FF66]' : 'bg-gray-600'
                }`}
                onClick={() => setMicrophoneEnabled(!microphoneEnabled)}
              >
                <div className={`absolute top-1 w-6 h-6 bg-white rounded-full transition-transform ${
                  microphoneEnabled ? 'translate-x-7' : 'translate-x-1'
                }`}></div>
              </button>
            </div>

            {/* Additional Toggles */}
            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#4AE3C6] rounded-lg flex items-center justify-center">
                  <Camera className="w-5 h-5" />
                </div>
                <p className="font-medium">Show Touches</p>
              </div>
              <button 
                className={`relative w-14 h-8 rounded-full transition-colors ${
                  showTouches ? 'bg-[#00FF66]' : 'bg-gray-600'
                }`}
                onClick={() => setShowTouches(!showTouches)}
              >
                <div className={`absolute top-1 w-6 h-6 bg-white rounded-full transition-transform ${
                  showTouches ? 'translate-x-7' : 'translate-x-1'
                }`}></div>
              </button>
            </div>

            <div className="flex items-center justify-between p-4 bg-[#1F3830] rounded-xl">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#7B61FF] rounded-lg flex items-center justify-center">
                  <Camera className="w-5 h-5" />
                </div>
                <p className="font-medium">Camera Face Cam</p>
              </div>
              <button 
                className={`relative w-14 h-8 rounded-full transition-colors ${
                  cameraFaceCam ? 'bg-[#00FF66]' : 'bg-gray-600'
                }`}
                onClick={() => setCameraFaceCam(!cameraFaceCam)}
              >
                <div className={`absolute top-1 w-6 h-6 bg-white rounded-full transition-transform flex items-center justify-center ${
                  cameraFaceCam ? 'translate-x-7' : 'translate-x-1'
                }`}>
                  {cameraFaceCam && <span className="text-[#00FF66] text-xs">✓</span>}
                </div>
              </button>
            </div>
          </div>
        </section>

        {/* Slider */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Sliders</h2>
          <div className="bg-[#152820] rounded-2xl p-8">
            <div className="space-y-3">
              <div className="flex items-center justify-between">
                <p className="font-medium">Mic Volume</p>
                <span className="text-[#00FF66] font-semibold">{volumeLevel}%</span>
              </div>
              <div className="relative">
                <input 
                  type="range" 
                  min="0" 
                  max="100" 
                  value={volumeLevel}
                  onChange={(e) => setVolumeLevel(Number(e.target.value))}
                  className="w-full h-2 bg-[#1F3830] rounded-full appearance-none cursor-pointer slider-thumb"
                  style={{
                    background: `linear-gradient(to right, #00FF66 0%, #00FF66 ${volumeLevel}%, #1F3830 ${volumeLevel}%, #1F3830 100%)`
                  }}
                />
              </div>
            </div>
          </div>
        </section>

        {/* Cards */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Cards</h2>
          <div className="grid md:grid-cols-2 gap-6">
            {/* Recording Card */}
            <div className="bg-[#152820] rounded-2xl p-6">
              <div className="flex items-center gap-4">
                <div className="relative w-16 h-16 rounded-full bg-gradient-to-br from-orange-500 via-pink-500 to-purple-500 flex items-center justify-center">
                  <Play className="w-6 h-6 fill-white" />
                </div>
                <div className="flex-1">
                  <h3 className="font-semibold mb-1">Gameplay_Final_Bo...</h3>
                  <div className="flex items-center gap-3 text-sm text-gray-400">
                    <span>10:42</span>
                    <span>24 MB</span>
                    <span>Just now</span>
                  </div>
                </div>
                <button className="p-2 hover:bg-[#1F3830] rounded-lg transition-colors">
                  <Share2 className="w-5 h-5" />
                </button>
              </div>
            </div>

            {/* Info Card */}
            <div className="bg-[#152820] rounded-2xl p-6">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-4">
                  <div className="w-10 h-10 bg-[#00FF66] rounded-lg flex items-center justify-center">
                    <Folder className="w-5 h-5 text-black" />
                  </div>
                  <div>
                    <p className="font-medium">Storage Location</p>
                    <p className="text-sm text-gray-400">Internal / Movies</p>
                  </div>
                </div>
                <ChevronRight className="w-5 h-5 text-gray-400" />
              </div>
            </div>

            {/* Version Card */}
            <div className="bg-[#152820] rounded-2xl p-6">
              <div className="flex items-center gap-4">
                <div className="w-10 h-10 bg-[#00FF66] rounded-lg flex items-center justify-center">
                  <span className="text-black font-bold">V</span>
                </div>
                <div className="flex-1">
                  <p className="font-medium">Version</p>
                </div>
                <span className="text-gray-400">v1.0.2</span>
              </div>
            </div>

            {/* Countdown Card */}
            <div className="bg-[#152820] rounded-2xl p-6">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-4">
                  <div className="w-10 h-10 bg-[#FFB800] rounded-lg flex items-center justify-center">
                    <Timer className="w-5 h-5" />
                  </div>
                  <p className="font-medium">Countdown</p>
                </div>
                <div className="flex items-center gap-2">
                  <span className="text-gray-400">3s</span>
                  <ChevronRight className="w-5 h-5 text-gray-400" />
                </div>
              </div>
            </div>
          </div>
        </section>

        {/* Section Headers */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Section Headers</h2>
          <div className="bg-[#152820] rounded-2xl p-8 space-y-6">
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">VIDEO QUALITY</p>
              <div className="h-px bg-[#1F3830]"></div>
            </div>
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">AUDIO</p>
              <div className="h-px bg-[#1F3830]"></div>
            </div>
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">TOOLS & OVERLAY</p>
              <div className="h-px bg-[#1F3830]"></div>
            </div>
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">STORAGE & APP INFO</p>
              <div className="h-px bg-[#1F3830]"></div>
            </div>
          </div>
        </section>

        {/* Bottom Navigation */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Bottom Navigation</h2>
          <div className="bg-[#152820] rounded-2xl p-6">
            <div className="flex items-center justify-around">
              <button className="flex flex-col items-center gap-2 text-[#00FF66]">
                <Grid3x3 className="w-6 h-6" />
                <span className="text-xs">Dashboard</span>
              </button>
              <button className="flex flex-col items-center gap-2 text-gray-400 hover:text-white transition-colors">
                <FileVideo className="w-6 h-6" />
                <span className="text-xs">Recordings</span>
              </button>
              <button className="flex flex-col items-center gap-2 text-gray-400 hover:text-white transition-colors">
                <Wrench className="w-6 h-6" />
                <span className="text-xs">Tools</span>
              </button>
            </div>
          </div>
        </section>

        {/* Spacing System */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Spacing System</h2>
          <div className="bg-[#152820] rounded-2xl p-8">
            <div className="space-y-4">
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">4px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '4px' }}></div>
              </div>
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">8px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '8px' }}></div>
              </div>
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">12px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '12px' }}></div>
              </div>
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">16px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '16px' }}></div>
              </div>
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">24px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '24px' }}></div>
              </div>
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">32px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '32px' }}></div>
              </div>
              <div className="flex items-center gap-4">
                <div className="w-20 text-sm text-gray-400">48px</div>
                <div className="h-8 bg-[#00FF66]" style={{ width: '48px' }}></div>
              </div>
            </div>
          </div>
        </section>

        {/* Border Radius */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Border Radius</h2>
          <div className="bg-[#152820] rounded-2xl p-8">
            <div className="grid grid-cols-2 md:grid-cols-4 gap-6">
              <div className="space-y-3">
                <div className="h-24 bg-[#00FF66] rounded-lg"></div>
                <p className="text-sm text-gray-400">Large - 12px</p>
              </div>
              <div className="space-y-3">
                <div className="h-24 bg-[#00FF66] rounded-xl"></div>
                <p className="text-sm text-gray-400">XL - 16px</p>
              </div>
              <div className="space-y-3">
                <div className="h-24 bg-[#00FF66] rounded-2xl"></div>
                <p className="text-sm text-gray-400">2XL - 20px</p>
              </div>
              <div className="space-y-3">
                <div className="h-24 bg-[#00FF66] rounded-full"></div>
                <p className="text-sm text-gray-400">Full - Circle</p>
              </div>
            </div>
          </div>
        </section>

        {/* Design Principles */}
        <section className="mb-16">
          <h2 className="text-2xl font-semibold mb-6">Design Principles</h2>
          <div className="grid md:grid-cols-2 gap-6">
            <div className="bg-[#152820] rounded-2xl p-8">
              <h3 className="font-semibold mb-3">🎨 Dark Theme First</h3>
              <p className="text-gray-400">Deep dark backgrounds (#0A1612) with layered surfaces for depth and hierarchy.</p>
            </div>
            <div className="bg-[#152820] rounded-2xl p-8">
              <h3 className="font-semibold mb-3">⚡ High Contrast</h3>
              <p className="text-gray-400">Vibrant neon green (#00FF66) primary color ensures maximum visibility and energy.</p>
            </div>
            <div className="bg-[#152820] rounded-2xl p-8">
              <h3 className="font-semibold mb-3">🔘 Rounded Everything</h3>
              <p className="text-gray-400">Generous border radius (12-20px) creates a modern, friendly, and approachable feel.</p>
            </div>
            <div className="bg-[#152820] rounded-2xl p-8">
              <h3 className="font-semibold mb-3">🎯 Icon-Driven UI</h3>
              <p className="text-gray-400">Colorful icon badges help users quickly identify and navigate different functions.</p>
            </div>
            <div className="bg-[#152820] rounded-2xl p-8">
              <h3 className="font-semibold mb-3">📱 Touch-Optimized</h3>
              <p className="text-gray-400">Large touch targets (minimum 44px) for comfortable mobile interaction.</p>
            </div>
            <div className="bg-[#152820] rounded-2xl p-8">
              <h3 className="font-semibold mb-3">✨ Microinteractions</h3>
              <p className="text-gray-400">Smooth transitions, hover states, and visual feedback enhance user experience.</p>
            </div>
          </div>
        </section>

        <style>{`
          .slider-thumb::-webkit-slider-thumb {
            appearance: none;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: white;
            cursor: pointer;
            border: 2px solid #00FF66;
          }

          .slider-thumb::-moz-range-thumb {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: white;
            cursor: pointer;
            border: 2px solid #00FF66;
          }
        `}</style>
      </div>
    </div>
  );
}
