'use client'

import { useState, useEffect } from 'react'
import Link from 'next/link'
import { useQuery } from '@tanstack/react-query'
import axios from 'axios'
import { 
  Users, 
  Activity, 
  Award, 
  TrendingUp,
  AlertCircle,
  CheckCircle,
  XCircle
} from 'lucide-react'

const API_BASE_URL = process.env.NEXT_PUBLIC_API_BASE_URL || 'http://localhost:8000'

// Mock auth token - in production, use proper auth
const getAuthToken = () => {
  if (typeof window !== 'undefined') {
    return localStorage.getItem('admin_token') || ''
  }
  return ''
}

export default function AdminDashboard() {
  const [stats, setStats] = useState({
    total_users: 0,
    total_events: 0,
    pending_events: 0,
    total_points_awarded: 0,
  })

  const { data: statsData, isLoading: statsLoading } = useQuery({
    queryKey: ['admin-stats'],
    queryFn: async () => {
      const response = await axios.get(`${API_BASE_URL}/api/admin/stats`, {
        headers: {
          Authorization: `Bearer ${getAuthToken()}`,
        },
      })
      return response.data
    },
    refetchInterval: 30000, // Refetch every 30 seconds
  })

  useEffect(() => {
    if (statsData) {
      setStats(statsData)
    }
  }, [statsData])

  const statCards = [
    {
      title: 'Total Users',
      value: stats.total_users,
      icon: Users,
      color: 'bg-blue-500',
    },
    {
      title: 'Total Events',
      value: stats.total_events,
      icon: Activity,
      color: 'bg-green-500',
    },
    {
      title: 'Pending Events',
      value: stats.pending_events,
      icon: AlertCircle,
      color: 'bg-yellow-500',
    },
    {
      title: 'Points Awarded',
      value: stats.total_points_awarded.toLocaleString(),
      icon: Award,
      color: 'bg-purple-500',
    },
  ]

  return (
    <div className="min-h-screen bg-gray-50">
      <nav className="bg-white shadow-sm">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex justify-between h-16">
            <div className="flex items-center">
              <h1 className="text-2xl font-bold text-green-600">FarmPulse Admin</h1>
            </div>
            <div className="flex items-center space-x-4">
              <Link
                href="/users"
                className="text-gray-700 hover:text-green-600 px-3 py-2 rounded-md text-sm font-medium"
              >
                Users
              </Link>
              <Link
                href="/events"
                className="text-gray-700 hover:text-green-600 px-3 py-2 rounded-md text-sm font-medium"
              >
                Events
              </Link>
              <Link
                href="/leaderboard"
                className="text-gray-700 hover:text-green-600 px-3 py-2 rounded-md text-sm font-medium"
              >
                Leaderboard
              </Link>
              <Link
                href="/rewards"
                className="text-gray-700 hover:text-green-600 px-3 py-2 rounded-md text-sm font-medium"
              >
                Rewards
              </Link>
            </div>
          </div>
        </div>
      </nav>

      <main className="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div className="px-4 py-6 sm:px-0">
          <h2 className="text-3xl font-bold text-gray-900 mb-6">Dashboard Overview</h2>

          {statsLoading ? (
            <div className="text-center py-12">
              <div className="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-green-600"></div>
            </div>
          ) : (
            <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
              {statCards.map((card) => {
                const Icon = card.icon
                return (
                  <div
                    key={card.title}
                    className="bg-white overflow-hidden shadow rounded-lg"
                  >
                    <div className="p-5">
                      <div className="flex items-center">
                        <div className={`${card.color} p-3 rounded-md`}>
                          <Icon className="h-6 w-6 text-white" />
                        </div>
                        <div className="ml-5 w-0 flex-1">
                          <dl>
                            <dt className="text-sm font-medium text-gray-500 truncate">
                              {card.title}
                            </dt>
                            <dd className="text-lg font-medium text-gray-900">
                              {card.value}
                            </dd>
                          </dl>
                        </div>
                      </div>
                    </div>
                  </div>
                )
              })}
            </div>
          )}

          <div className="mt-8 grid grid-cols-1 gap-6 lg:grid-cols-2">
            <div className="bg-white shadow rounded-lg p-6">
              <h3 className="text-lg font-medium text-gray-900 mb-4">
                Quick Actions
              </h3>
              <div className="space-y-3">
                <Link
                  href="/events?status=pending"
                  className="flex items-center justify-between p-3 bg-yellow-50 rounded-lg hover:bg-yellow-100"
                >
                  <span className="text-sm font-medium text-gray-700">
                    Review Pending Events
                  </span>
                  <AlertCircle className="h-5 w-5 text-yellow-600" />
                </Link>
                <Link
                  href="/users"
                  className="flex items-center justify-between p-3 bg-blue-50 rounded-lg hover:bg-blue-100"
                >
                  <span className="text-sm font-medium text-gray-700">
                    Manage Users
                  </span>
                  <Users className="h-5 w-5 text-blue-600" />
                </Link>
                <Link
                  href="/rewards"
                  className="flex items-center justify-between p-3 bg-purple-50 rounded-lg hover:bg-purple-100"
                >
                  <span className="text-sm font-medium text-gray-700">
                    Manage Rewards
                  </span>
                  <Award className="h-5 w-5 text-purple-600" />
                </Link>
              </div>
            </div>

            <div className="bg-white shadow rounded-lg p-6">
              <h3 className="text-lg font-medium text-gray-900 mb-4">
                System Status
              </h3>
              <div className="space-y-3">
                <div className="flex items-center justify-between">
                  <span className="text-sm text-gray-600">API Status</span>
                  <CheckCircle className="h-5 w-5 text-green-500" />
                </div>
                <div className="flex items-center justify-between">
                  <span className="text-sm text-gray-600">Database</span>
                  <CheckCircle className="h-5 w-5 text-green-500" />
                </div>
                <div className="flex items-center justify-between">
                  <span className="text-sm text-gray-600">Anti-Fraud System</span>
                  <CheckCircle className="h-5 w-5 text-green-500" />
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  )
}

