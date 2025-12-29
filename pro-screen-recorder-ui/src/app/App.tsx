import React, { useState } from 'react';
import { Settings, Mic, Volume2, Video, Gauge, Compass, Camera, Timer, Folder, ChevronRight, ChevronLeft, Play, Share2, Grid3x3, FileVideo, Wrench, Search, Edit, Pause, Square, MapPin } from 'lucide-react';

export default function App() {
  const [currentScreen, setCurrentScreen] = useState<'dashboard' | 'settings' | 'recordings'>('dashboard');
  const [isRecording, setIsRecording] = useState(false);
  const [micEnabled, setMicEnabled] = useState(true);
  const [systemAudioEnabled, setSystemAudioEnabled] = useState(false);
  const [internalAudioEnabled, setInternalAudioEnabled] = useState(true);
  const [microphoneEnabled, setMicrophoneEnabled] = useState(false);
  const [showTouches, setShowTouches] = useState(false);
  const [cameraFaceCam, setCameraFaceCam] = useState(true);
  const [volumeLevel, setVolumeLevel] = useState(80);

  const recordings = [
    { id: 1, title: 'Gameplay_Final_Boss_Fight', duration: '10:42', size: '24 MB', time: 'Just now' },
    { id: 2, title: 'Tutorial_Part_3_Advanced', duration: '15:23', size: '38 MB', time: '1 hour ago' },
    { id: 3, title: 'Product_Demo_Q4_2024', duration: '08:15', size: '19 MB', time: '3 hours ago' },
    { id: 4, title: 'Meeting_Notes_Video', duration: '22:45', size: '52 MB', time: 'Yesterday' },
  ];

  return (
    <div className="min-h-screen bg-[#0A1612] text-white">
      {/* Dashboard Screen */}
      {currentScreen === 'dashboard' && (
        <div className="pb-24">
          {/* Header */}
          <div className="bg-[#0A1612] border-b border-[#1F3830] px-6 py-4">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-3">
                <div className="w-3 h-3 bg-[#00FF66] rounded-full"></div>
                <span className="text-xs text-gray-400 uppercase tracking-wider">STATUS</span>
              </div>
              <button 
                onClick={() => setCurrentScreen('settings')}
                className="p-2 hover:bg-[#1F3830] rounded-xl transition-colors"
              >
                <Settings className="w-6 h-6" />
              </button>
            </div>
            <h1 className="text-2xl font-bold mt-2">Ready to Record</h1>
          </div>

          {/* Main Recording Control */}
          <div className="px-6 py-12">
            <div className="flex flex-col items-center">
              <button 
                onClick={() => setIsRecording(!isRecording)}
                className={`relative w-52 h-52 rounded-full flex items-center justify-center group transition-all ${
                  isRecording ? 'bg-[#FF4A6B] animate-pulse' : 'bg-[#00FF66] hover:scale-105'
                }`}
              >
                <div className={`absolute inset-0 rounded-full border-4 opacity-30 ${
                  isRecording ? 'border-[#FF4A6B]' : 'border-[#00FF66]'
                }`}></div>
                <div className={`absolute inset-3 rounded-full border-2 ${
                  isRecording ? 'border-[#FF4A6B] shadow-[0_0_20px_rgba(255,74,107,0.6),0_0_40px_rgba(255,74,107,0.3)]' : 'border-[#00FF66] shadow-[0_0_20px_rgba(0,255,102,0.6),0_0_40px_rgba(0,255,102,0.3)]'
                }`}></div>
                {isRecording ? (
                  <Square className="w-16 h-16 fill-white text-white" />
                ) : (
                  <div className="w-16 h-16 bg-black rounded-full"></div>
                )}
                <span className="absolute bottom-8 font-bold tracking-widest text-black">
                  {isRecording ? 'STOP' : 'REC'}
                </span>
              </button>
              
              <p className="text-gray-400 mt-6">
                {isRecording ? 'Recording in progress...' : 'Tap to start capturing'}
              </p>
            </div>
          </div>

          {/* Audio Controls */}
          <div className="px-6 mb-8">
            <div className="flex gap-4">
              <button 
                className={`flex-1 px-6 py-5 rounded-2xl font-medium transition-all ${
                  micEnabled 
                    ? 'bg-[#00FF66] text-black' 
                    : 'bg-[#1F3830] text-white hover:bg-[#2A4840]'
                }`}
                onClick={() => setMicEnabled(!micEnabled)}
              >
                <Mic className="w-6 h-6 mx-auto mb-2" />
                <span className="text-sm">Microphone</span>
              </button>
              <button 
                className={`flex-1 px-6 py-5 rounded-2xl font-medium transition-all ${
                  systemAudioEnabled 
                    ? 'bg-[#00FF66] text-black' 
                    : 'bg-[#1F3830] text-white hover:bg-[#2A4840]'
                }`}
                onClick={() => setSystemAudioEnabled(!systemAudioEnabled)}
              >
                <Volume2 className="w-6 h-6 mx-auto mb-2" />
                <span className="text-sm">System Audio</span>
              </button>
            </div>
          </div>

          {/* Recent Recording */}
          <div className="px-6">
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-lg font-semibold">Recent Recording</h2>
              <button 
                onClick={() => setCurrentScreen('recordings')}
                className="text-[#00FF66] text-sm font-medium"
              >
                View All
              </button>
            </div>
            
            <div className="bg-[#152820] rounded-2xl p-5">
              <div className="flex items-center gap-4">
                <div className="relative w-14 h-14 rounded-full bg-gradient-to-br from-orange-500 via-pink-500 to-purple-500 flex items-center justify-center flex-shrink-0">
                  <Play className="w-6 h-6 fill-white" />
                </div>
                <div className="flex-1 min-w-0">
                  <h3 className="font-semibold mb-1 truncate">Gameplay_Final_Bo...</h3>
                  <div className="flex items-center gap-3 text-sm text-gray-400">
                    <span>10:42</span>
                    <span>24 MB</span>
                    <span>Just now</span>
                  </div>
                </div>
                <button className="p-2 hover:bg-[#1F3830] rounded-lg transition-colors flex-shrink-0">
                  <Share2 className="w-5 h-5" />
                </button>
              </div>
            </div>
          </div>
        </div>
      )}

      {/* Settings Screen */}
      {currentScreen === 'settings' && (
        <div className="pb-24">
          {/* Header */}
          <div className="bg-[#0A1612] border-b border-[#1F3830] px-6 py-4">
            <div className="flex items-center gap-4">
              <button 
                onClick={() => setCurrentScreen('dashboard')}
                className="p-2 hover:bg-[#1F3830] rounded-xl transition-colors"
              >
                <ChevronLeft className="w-6 h-6" />
              </button>
              <h1 className="text-xl font-bold">Tools & Settings</h1>
            </div>
          </div>

          <div className="px-6 py-6 space-y-8">
            {/* Video Quality Section */}
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">VIDEO QUALITY</p>
              <div className="space-y-3">
                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl hover:bg-[#1F3830] transition-colors cursor-pointer">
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

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl hover:bg-[#1F3830] transition-colors cursor-pointer">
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

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl hover:bg-[#1F3830] transition-colors cursor-pointer">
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

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl hover:bg-[#1F3830] transition-colors cursor-pointer">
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
            </div>

            {/* Audio Section */}
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">AUDIO</p>
              <div className="space-y-3">
                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl">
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

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl">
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

                <div className="p-4 bg-[#152820] rounded-xl">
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
              </div>
            </div>

            {/* Tools & Overlay Section */}
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">TOOLS & OVERLAY</p>
              <div className="space-y-3">
                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl">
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

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl">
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

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl hover:bg-[#1F3830] transition-colors cursor-pointer">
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

            {/* Storage & App Info */}
            <div>
              <p className="text-xs text-gray-400 uppercase tracking-wider mb-4">STORAGE & APP INFO</p>
              <div className="space-y-3">
                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl hover:bg-[#1F3830] transition-colors cursor-pointer">
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 bg-[#4A9EFF] rounded-lg flex items-center justify-center">
                      <Folder className="w-5 h-5" />
                    </div>
                    <div>
                      <p className="font-medium">Storage Location</p>
                      <p className="text-sm text-gray-400">Internal / Movies</p>
                    </div>
                  </div>
                  <ChevronRight className="w-5 h-5 text-gray-400" />
                </div>

                <div className="flex items-center justify-between p-4 bg-[#152820] rounded-xl">
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 bg-[#00FF66] rounded-lg flex items-center justify-center">
                      <span className="text-black font-bold">V</span>
                    </div>
                    <p className="font-medium">Version</p>
                  </div>
                  <span className="text-gray-400">v1.0.2</span>
                </div>
              </div>
            </div>

            {/* Action Button */}
            <button className="bg-[#00FF66] text-black px-8 py-5 rounded-2xl font-semibold hover:bg-[#00DD55] transition-colors w-full flex items-center justify-center gap-3">
              <Square className="w-5 h-5 fill-black" />
              Start Recording
            </button>
            
            <p className="text-center text-sm text-gray-400">Settings are automatically saved.</p>
          </div>
        </div>
      )}

      {/* Recordings Screen */}
      {currentScreen === 'recordings' && (
        <div className="pb-24">
          {/* Header */}
          <div className="bg-[#0A1612] border-b border-[#1F3830] px-6 py-4">
            <div className="flex items-center gap-4 mb-4">
              <button 
                onClick={() => setCurrentScreen('dashboard')}
                className="p-2 hover:bg-[#1F3830] rounded-xl transition-colors"
              >
                <ChevronLeft className="w-6 h-6" />
              </button>
              <h1 className="text-xl font-bold">Recordings</h1>
            </div>
            
            {/* Search Bar */}
            <div className="relative">
              <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
              <input
                type="text"
                placeholder="Search recordings..."
                className="w-full bg-[#152820] border border-[#1F3830] rounded-2xl pl-12 pr-4 py-3 text-white placeholder-gray-400 focus:outline-none focus:border-[#00FF66] transition-colors"
              />
            </div>
          </div>

          {/* Recordings List */}
          <div className="px-6 py-6 space-y-3">
            {recordings.map((recording, index) => (
              <div key={recording.id} className="bg-[#152820] rounded-2xl p-5 hover:bg-[#1F3830] transition-colors">
                <div className="flex items-center gap-4">
                  <div className={`relative w-14 h-14 rounded-full flex items-center justify-center flex-shrink-0 ${
                    index === 0 ? 'bg-gradient-to-br from-orange-500 via-pink-500 to-purple-500' :
                    index === 1 ? 'bg-gradient-to-br from-blue-500 via-cyan-500 to-teal-500' :
                    index === 2 ? 'bg-gradient-to-br from-purple-500 via-pink-500 to-red-500' :
                    'bg-gradient-to-br from-green-500 via-emerald-500 to-teal-500'
                  }`}>
                    <Play className="w-6 h-6 fill-white" />
                  </div>
                  <div className="flex-1 min-w-0">
                    <h3 className="font-semibold mb-1 truncate">{recording.title}</h3>
                    <div className="flex items-center gap-3 text-sm text-gray-400">
                      <span>{recording.duration}</span>
                      <span>{recording.size}</span>
                      <span>{recording.time}</span>
                    </div>
                  </div>
                  <div className="flex items-center gap-2 flex-shrink-0">
                    <button className="p-2 hover:bg-[#1F3830] rounded-lg transition-colors">
                      <Edit className="w-5 h-5" />
                    </button>
                    <button className="p-2 hover:bg-[#1F3830] rounded-lg transition-colors">
                      <Share2 className="w-5 h-5" />
                    </button>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Bottom Navigation */}
      <div className="fixed bottom-0 left-0 right-0 bg-[#0A1612] border-t border-[#1F3830] px-6 py-4">
        <div className="flex items-center justify-around max-w-md mx-auto">
          <button 
            onClick={() => setCurrentScreen('dashboard')}
            className={`flex flex-col items-center gap-2 transition-colors ${
              currentScreen === 'dashboard' ? 'text-[#00FF66]' : 'text-gray-400 hover:text-white'
            }`}
          >
            <Grid3x3 className="w-6 h-6" />
            <span className="text-xs">Dashboard</span>
          </button>
          <button 
            onClick={() => setCurrentScreen('recordings')}
            className={`flex flex-col items-center gap-2 transition-colors ${
              currentScreen === 'recordings' ? 'text-[#00FF66]' : 'text-gray-400 hover:text-white'
            }`}
          >
            <FileVideo className="w-6 h-6" />
            <span className="text-xs">Recordings</span>
          </button>
          <button 
            onClick={() => setCurrentScreen('settings')}
            className={`flex flex-col items-center gap-2 transition-colors ${
              currentScreen === 'settings' ? 'text-[#00FF66]' : 'text-gray-400 hover:text-white'
            }`}
          >
            <Wrench className="w-6 h-6" />
            <span className="text-xs">Tools</span>
          </button>
        </div>
      </div>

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
  );
}