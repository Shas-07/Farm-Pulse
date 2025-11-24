'use client'

import { useQuery } from '@tanstack/react-query'
import axios from 'axios'
import Link from 'next/link'
import { ArrowLeft, Gift, Plus } from 'lucide-react'

const API_BASE_URL = process.env.NEXT_PUBLIC_API_BASE_URL || 'http://localhost:8000'

const getAuthToken = () => {
  if (typeof window !== 'undefined') {
    return localStorage.getItem('admin_token') || ''
  }
  return ''
}

export default function RewardsPage() {
  const { data, isLoading } = useQuery({
    queryKey: ['admin-rewards'],
    queryFn: async () => {
      const response = await axios.get(`${API_BASE_URL}/api/admin/rewards`, {
        headers: {
          Authorization: `Bearer ${getAuthToken()}`,
        },
      })
      return response.data
    },
  })

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div className="px-4 py-6 sm:px-0">
          <div className="flex justify-between items-center mb-6">
            <Link
              href="/"
              className="inline-flex items-center text-gray-600 hover:text-green-600"
            >
              <ArrowLeft className="h-4 w-4 mr-2" />
              Back to Dashboard
            </Link>
            <button className="inline-flex items-center px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700">
              <Plus className="h-4 w-4 mr-2" />
              Add Reward
            </button>
          </div>

          <h1 className="text-3xl font-bold text-gray-900 mb-6">Rewards Management</h1>

          {isLoading ? (
            <div className="text-center py-12">
              <div className="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-green-600"></div>
            </div>
          ) : (
            <div className="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3">
              {data?.rewards?.map((reward: any) => (
                <div
                  key={reward._id || reward.id}
                  className="bg-white shadow rounded-lg p-6"
                >
                  <div className="flex items-center mb-4">
                    <Gift className="h-8 w-8 text-green-600 mr-3" />
                    <div>
                      <h3 className="text-lg font-medium text-gray-900">
                        {reward.name}
                      </h3>
                      <p className="text-sm text-gray-500">{reward.category}</p>
                    </div>
                  </div>
                  <p className="text-sm text-gray-600 mb-4">{reward.description}</p>
                  <div className="flex items-center justify-between">
                    <div>
                      <span className="text-2xl font-bold text-green-600">
                        {reward.points_required}
                      </span>
                      <span className="text-sm text-gray-500 ml-1">points</span>
                    </div>
                    {reward.stock !== null && (
                      <div className="text-sm text-gray-500">
                        Stock: {reward.stock}
                      </div>
                    )}
                    <div className={`px-2 py-1 rounded text-xs ${
                      reward.is_active
                        ? 'bg-green-100 text-green-800'
                        : 'bg-gray-100 text-gray-800'
                    }`}>
                      {reward.is_active ? 'Active' : 'Inactive'}
                    </div>
                  </div>
                </div>
              ))}
            </div>
          )}

          {data?.rewards?.length === 0 && (
            <div className="text-center py-12">
              <p className="text-gray-500">No rewards available</p>
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

