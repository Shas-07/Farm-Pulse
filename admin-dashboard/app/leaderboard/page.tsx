'use client'

import { useQuery } from '@tanstack/react-query'
import axios from 'axios'
import Link from 'next/link'
import { ArrowLeft, Trophy, Medal, Award } from 'lucide-react'

const API_BASE_URL = process.env.NEXT_PUBLIC_API_BASE_URL || 'http://localhost:8000'

const getAuthToken = () => {
  if (typeof window !== 'undefined') {
    return localStorage.getItem('admin_token') || ''
  }
  return ''
}

export default function LeaderboardPage() {
  const { data, isLoading } = useQuery({
    queryKey: ['admin-leaderboard'],
    queryFn: async () => {
      const response = await axios.get(`${API_BASE_URL}/api/admin/leaderboard?limit=100`, {
        headers: {
          Authorization: `Bearer ${getAuthToken()}`,
        },
      })
      return response.data
    },
  })

  const getRankIcon = (rank: number) => {
    if (rank === 1) return <Trophy className="h-6 w-6 text-yellow-500" />
    if (rank === 2) return <Medal className="h-6 w-6 text-gray-400" />
    if (rank === 3) return <Medal className="h-6 w-6 text-amber-600" />
    return <Award className="h-5 w-5 text-gray-400" />
  }

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div className="px-4 py-6 sm:px-0">
          <Link
            href="/"
            className="inline-flex items-center text-gray-600 hover:text-green-600 mb-6"
          >
            <ArrowLeft className="h-4 w-4 mr-2" />
            Back to Dashboard
          </Link>

          <h1 className="text-3xl font-bold text-gray-900 mb-6">Leaderboard</h1>

          {isLoading ? (
            <div className="text-center py-12">
              <div className="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-green-600"></div>
            </div>
          ) : (
            <div className="bg-white shadow overflow-hidden sm:rounded-md">
              <ul className="divide-y divide-gray-200">
                {data?.leaderboard?.map((entry: any) => (
                  <li key={entry.user_id}>
                    <div className="px-4 py-4 sm:px-6">
                      <div className="flex items-center justify-between">
                        <div className="flex items-center">
                          <div className="flex-shrink-0 mr-4">
                            {getRankIcon(entry.rank)}
                          </div>
                          <div>
                            <div className="text-sm font-medium text-gray-900">
                              #{entry.rank} {entry.user_name}
                            </div>
                            <div className="text-sm text-gray-500">
                              {entry.email}
                            </div>
                            <div className="text-xs text-gray-400 mt-1">
                              {entry.event_count} events
                            </div>
                          </div>
                        </div>
                        <div className="text-right">
                          <div className="text-lg font-bold text-green-600">
                            {entry.total_points.toLocaleString()}
                          </div>
                          <div className="text-xs text-gray-500">points</div>
                        </div>
                      </div>
                    </div>
                  </li>
                ))}
              </ul>
            </div>
          )}

          {data?.leaderboard?.length === 0 && (
            <div className="text-center py-12">
              <p className="text-gray-500">No leaderboard data available</p>
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

