'use client'

import { useEffect, useState } from 'react'
import { 
  Activity, 
  Shield, 
  Award, 
  TrendingUp, 
  MapPin, 
  Camera,
  Users,
  BarChart3,
  Zap,
  Globe,
  Smartphone,
  Server,
  Database,
  Lock
} from 'lucide-react'

export default function Home() {
  const [mounted, setMounted] = useState(false)

  useEffect(() => {
    setMounted(true)
  }, [])

  const features = [
    {
      icon: MapPin,
      title: 'Location-Based Tracking',
      description: 'GPS-enabled field visit logging with geofencing validation',
      color: 'text-blue-600'
    },
    {
      icon: Camera,
      title: 'Photo Verification',
      description: 'Upload and validate crop inspection photos with timestamps',
      color: 'text-purple-600'
    },
    {
      icon: Shield,
      title: 'Anti-Fraud System',
      description: 'Multi-layered validation including geo, motion, and time-based checks',
      color: 'text-red-600'
    },
    {
      icon: Award,
      title: 'Points & Rewards',
      description: 'Earn points for activities and redeem rewards like seed subsidies',
      color: 'text-green-600'
    },
    {
      icon: TrendingUp,
      title: 'Leaderboard',
      description: 'Compete with other farmers and track your ranking',
      color: 'text-yellow-600'
    },
    {
      icon: BarChart3,
      title: 'Analytics Dashboard',
      description: 'Comprehensive admin dashboard for monitoring and management',
      color: 'text-indigo-600'
    },
  ]

  const techStack = [
    { name: 'Next.js 14', category: 'Frontend', icon: Globe },
    { name: 'React 18', category: 'Frontend', icon: Globe },
    { name: 'TypeScript', category: 'Language', icon: Zap },
    { name: 'FastAPI', category: 'Backend', icon: Server },
    { name: 'MongoDB', category: 'Database', icon: Database },
    { name: 'Supabase', category: 'Auth', icon: Lock },
    { name: 'Flutter', category: 'Mobile', icon: Smartphone },
    { name: 'Tailwind CSS', category: 'Styling', icon: Globe },
  ]

  const antiFraudFeatures = [
    'Geo-validation (point-in-polygon)',
    'Motion validation (speed, distance)',
    'Time-based validation (GPS teleportation detection)',
    'Photo validation with metadata',
    'Cooldown mechanisms',
    'Weather validation for irrigation',
  ]

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-50 via-green-50 to-emerald-50">
      {/* Hero Section */}
      <section className="relative min-h-screen flex items-center justify-center overflow-hidden">
        {/* Animated Background */}
        <div className="absolute inset-0 -z-10 overflow-hidden">
          <div className="absolute -top-40 -right-40 w-96 h-96 bg-green-300 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-float"></div>
          <div className="absolute -bottom-40 -left-40 w-96 h-96 bg-emerald-300 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-float" style={{ animationDelay: '2s' }}></div>
          <div className="absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 w-96 h-96 bg-teal-300 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-float" style={{ animationDelay: '4s' }}></div>
        </div>

        <div className={`container mx-auto px-4 py-20 text-center transition-opacity duration-1000 ${mounted ? 'opacity-100' : 'opacity-0'}`}>
          <div className="text-9xl mb-6 animate-float">🌾</div>
          <h1 className="text-6xl md:text-7xl font-extrabold bg-gradient-to-r from-emerald-600 via-teal-600 to-cyan-600 bg-clip-text text-transparent mb-6 animate-slide-up">
            FarmPulse
          </h1>
          <p className="text-2xl md:text-3xl text-gray-700 mb-4 font-semibold animate-slide-up" style={{ animationDelay: '0.2s' }}>
            Farmer Activity Tracking & Rewards System
          </p>
          <p className="text-lg md:text-xl text-gray-600 max-w-3xl mx-auto mb-12 animate-slide-up" style={{ animationDelay: '0.4s' }}>
            Transform farmers' daily activities into measurable points with robust anti-fraud mechanisms. 
            Track field visits, crop inspections, and more while earning rewards.
          </p>
          <div className="flex flex-wrap justify-center gap-4 animate-slide-up" style={{ animationDelay: '0.6s' }}>
            <div className="px-6 py-3 bg-gradient-to-r from-emerald-500 to-teal-500 text-white rounded-full font-semibold shadow-lg hover:shadow-xl transition-shadow">
              <Activity className="inline-block mr-2" size={20} />
              Live Demo Available
            </div>
          </div>
        </div>

        {/* Scroll Indicator */}
        <div className="absolute bottom-10 left-1/2 transform -translate-x-1/2 animate-bounce">
          <div className="w-6 h-10 border-2 border-gray-400 rounded-full flex justify-center">
            <div className="w-1 h-3 bg-gray-400 rounded-full mt-2"></div>
          </div>
        </div>
      </section>

      {/* Features Section */}
      <section id="features" className="py-20 bg-white">
        <div className="container mx-auto px-4">
          <div className="text-center mb-16">
            <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
              Key Features
            </h2>
            <p className="text-xl text-gray-600 max-w-2xl mx-auto">
              Comprehensive tools for tracking, validating, and rewarding farmer activities
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            {features.map((feature, index) => (
              <div
                key={index}
                className="p-6 bg-gradient-to-br from-white to-gray-50 rounded-2xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2 border border-gray-100"
                style={{ animationDelay: `${index * 0.1}s` }}
              >
                <div className={`w-12 h-12 ${feature.color} bg-opacity-10 rounded-lg flex items-center justify-center mb-4`}>
                  <feature.icon className={feature.color} size={24} />
                </div>
                <h3 className="text-xl font-bold text-gray-900 mb-2">{feature.title}</h3>
                <p className="text-gray-600">{feature.description}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Anti-Fraud Section */}
      <section className="py-20 bg-gradient-to-br from-red-50 to-orange-50">
        <div className="container mx-auto px-4">
          <div className="max-w-4xl mx-auto">
            <div className="text-center mb-12">
              <Shield className="w-16 h-16 text-red-600 mx-auto mb-4" />
              <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
                Advanced Anti-Fraud System
              </h2>
              <p className="text-xl text-gray-700">
                Multi-layered validation ensures authenticity and prevents gaming
              </p>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              {antiFraudFeatures.map((feature, index) => (
                <div
                  key={index}
                  className="p-4 bg-white rounded-lg shadow-md flex items-center"
                >
                  <div className="w-2 h-2 bg-red-500 rounded-full mr-3"></div>
                  <span className="text-gray-700 font-medium">{feature}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* Tech Stack Section */}
      <section className="py-20 bg-white">
        <div className="container mx-auto px-4">
          <div className="text-center mb-16">
            <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
              Technology Stack
            </h2>
            <p className="text-xl text-gray-600 max-w-2xl mx-auto">
              Built with modern, scalable technologies
            </p>
          </div>

          <div className="grid grid-cols-2 md:grid-cols-4 gap-6 max-w-4xl mx-auto">
            {techStack.map((tech, index) => (
              <div
                key={index}
                className="p-6 bg-gradient-to-br from-gray-50 to-white rounded-xl shadow-md hover:shadow-lg transition-shadow text-center border border-gray-100"
              >
                <tech.icon className="w-8 h-8 text-emerald-600 mx-auto mb-3" />
                <h3 className="font-bold text-gray-900 mb-1">{tech.name}</h3>
                <p className="text-sm text-gray-500">{tech.category}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Architecture Section */}
      <section className="py-20 bg-gradient-to-br from-blue-50 to-indigo-50">
        <div className="container mx-auto px-4">
          <div className="max-w-5xl mx-auto">
            <div className="text-center mb-12">
              <Server className="w-16 h-16 text-blue-600 mx-auto mb-4" />
              <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
                System Architecture
              </h2>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
              <div className="bg-white p-6 rounded-xl shadow-lg">
                <div className="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mb-4">
                  <Globe className="w-6 h-6 text-blue-600" />
                </div>
                <h3 className="text-xl font-bold text-gray-900 mb-2">Farmer Web App</h3>
                <p className="text-gray-600 mb-4">Next.js application for farmers to log activities, view points, and redeem rewards</p>
                <div className="text-sm text-gray-500">
                  <div>• Field Visit Logging</div>
                  <div>• Crop Inspection</div>
                  <div>• Rewards Redemption</div>
                  <div>• Leaderboard</div>
                </div>
              </div>

              <div className="bg-white p-6 rounded-xl shadow-lg">
                <div className="w-12 h-12 bg-green-100 rounded-lg flex items-center justify-center mb-4">
                  <Server className="w-6 h-6 text-green-600" />
                </div>
                <h3 className="text-xl font-bold text-gray-900 mb-2">Backend API</h3>
                <p className="text-gray-600 mb-4">FastAPI server with MongoDB for data storage and anti-fraud validation</p>
                <div className="text-sm text-gray-500">
                  <div>• RESTful API</div>
                  <div>• JWT Authentication</div>
                  <div>• Points Engine</div>
                  <div>• Anti-Fraud System</div>
                </div>
              </div>

              <div className="bg-white p-6 rounded-xl shadow-lg">
                <div className="w-12 h-12 bg-purple-100 rounded-lg flex items-center justify-center mb-4">
                  <Users className="w-6 h-6 text-purple-600" />
                </div>
                <h3 className="text-xl font-bold text-gray-900 mb-2">Admin Dashboard</h3>
                <p className="text-gray-600 mb-4">Next.js admin panel for monitoring users, events, and managing rewards</p>
                <div className="text-sm text-gray-500">
                  <div>• User Management</div>
                  <div>• Event Monitoring</div>
                  <div>• Fraud Detection</div>
                  <div>• Analytics & Reports</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Points System Section */}
      <section className="py-20 bg-white">
        <div className="container mx-auto px-4">
          <div className="max-w-4xl mx-auto">
            <div className="text-center mb-12">
              <Award className="w-16 h-16 text-yellow-600 mx-auto mb-4" />
              <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
                Points & Rewards System
              </h2>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              {[
                { activity: 'Field Visit', points: 10, icon: MapPin },
                { activity: 'Crop Inspection', points: 15, icon: Camera },
                { activity: 'Photo Upload', points: 5, icon: Camera },
                { activity: 'Irrigation', points: 20, icon: Zap },
              ].map((item, index) => (
                <div
                  key={index}
                  className="p-6 bg-gradient-to-br from-yellow-50 to-orange-50 rounded-xl shadow-md border border-yellow-100"
                >
                  <div className="flex items-center justify-between">
                    <div className="flex items-center">
                      <div className="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center mr-4">
                        <item.icon className="w-5 h-5 text-yellow-600" />
                      </div>
                      <div>
                        <h3 className="font-bold text-gray-900">{item.activity}</h3>
                        <p className="text-sm text-gray-600">Earn points</p>
                      </div>
                    </div>
                    <div className="text-2xl font-bold text-yellow-600">
                      +{item.points}
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className="bg-gray-900 text-white py-12">
        <div className="container mx-auto px-4 text-center">
          <div className="text-4xl mb-4">🌾</div>
          <h3 className="text-2xl font-bold mb-2">FarmPulse</h3>
          <p className="text-gray-400 mb-6">
            Transforming agriculture through technology and rewards
          </p>
          <div className="flex justify-center gap-6 text-sm text-gray-400">
            <div>© 2024 FarmPulse</div>
            <div>•</div>
            <div>Built with Next.js & FastAPI</div>
          </div>
        </div>
      </footer>
    </div>
  )
}

