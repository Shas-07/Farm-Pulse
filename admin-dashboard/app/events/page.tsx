'use client'

import { useState } from 'react'
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'
import axios from 'axios'
import Link from 'next/link'
import { ArrowLeft, CheckCircle, XCircle, Clock, MapPin } from 'lucide-react'
import toast from 'react-hot-toast'

const API_BASE_URL = process.env.NEXT_PUBLIC_API_BASE_URL || 'http://localhost:8000'

const getAuthToken = () => {
  if (typeof window !== 'undefined') {
    return localStorage.getItem('admin_token') || ''
  }
  return ''
}

export default function EventsPage() {
  const [statusFilter, setStatusFilter] = useState<string>('')
  const queryClient = useQueryClient()

  const { data, isLoading } = useQuery({
    queryKey: ['admin-events', statusFilter],
    queryFn: async () => {
      const url = statusFilter
        ? `${API_BASE_URL}/api/admin/events?status_filter=${statusFilter}&limit=100`
        : `${API_BASE_URL}/api/admin/events?limit=100`
      const response = await axios.get(url, {
        headers: {
          Authorization: `Bearer ${getAuthToken()}`,
        },
      })
      return response.data
    },
  })

  const approveMutation = useMutation({
    mutationFn: async (eventId: string) => {
      const response = await axios.post(
        `${API_BASE_URL}/api/admin/events/${eventId}/approve`,
        {},
        {
          headers: {
            Authorization: `Bearer ${getAuthToken()}`,
          },
        }
      )
      return response.data
    },
    onSuccess: () => {
      toast.success('Event approved')
      queryClient.invalidateQueries({ queryKey: ['admin-events'] })
    },
    onError: () => {
      toast.error('Failed to approve event')
    },
  })

  const rejectMutation = useMutation({
    mutationFn: async (eventId: string) => {
      const response = await axios.post(
        `${API_BASE_URL}/api/admin/events/${eventId}/reject`,
        { reason: 'Rejected by admin' },
        {
          headers: {
            Authorization: `Bearer ${getAuthToken()}`,
          },
        }
      )
      return response.data
    },
    onSuccess: () => {
      toast.success('Event rejected')
      queryClient.invalidateQueries({ queryKey: ['admin-events'] })
    },
    onError: () => {
      toast.error('Failed to reject event')
    },
  })

  const getStatusIcon = (status: string) => {
    switch (status) {
      case 'approved':
        return <CheckCircle className="h-5 w-5 text-green-500" />
      case 'rejected':
        return <XCircle className="h-5 w-5 text-red-500" />
      default:
        return <Clock className="h-5 w-5 text-yellow-500" />
    }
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

          <div className="flex justify-between items-center mb-6">
            <h1 className="text-3xl font-bold text-gray-900">Events</h1>
            <select
              value={statusFilter}
              onChange={(e) => setStatusFilter(e.target.value)}
              className="px-4 py-2 border border-gray-300 rounded-md"
            >
              <option value="">All Status</option>
              <option value="pending">Pending</option>
              <option value="approved">Approved</option>
              <option value="rejected">Rejected</option>
            </select>
          </div>

          {isLoading ? (
            <div className="text-center py-12">
              <div className="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-green-600"></div>
            </div>
          ) : (
            <div className="bg-white shadow overflow-hidden sm:rounded-md">
              <ul className="divide-y divide-gray-200">
                {data?.events?.map((event: any) => (
                  <li key={event._id || event.id}>
                    <div className="px-4 py-4 sm:px-6">
                      <div className="flex items-center justify-between">
                        <div className="flex-1">
                          <div className="flex items-center">
                            {getStatusIcon(event.validation_status)}
                            <span className="ml-2 text-sm font-medium text-gray-900">
                              {event.event_type.replace('_', ' ').toUpperCase()}
                            </span>
                            <span className="ml-2 text-sm text-gray-500">
                              {new Date(event.timestamp * 1000).toLocaleString()}
                            </span>
                          </div>
                          <div className="mt-2 flex items-center text-sm text-gray-500">
                            <MapPin className="h-4 w-4 mr-1" />
                            {event.latitude.toFixed(6)}, {event.longitude.toFixed(6)}
                          </div>
                          {event.fraud_flags && event.fraud_flags.length > 0 && (
                            <div className="mt-2">
                              <span className="text-xs font-medium text-red-600">
                                Fraud Flags:
                              </span>
                              <ul className="list-disc list-inside text-xs text-red-600">
                                {event.fraud_flags.map((flag: string, idx: number) => (
                                  <li key={idx}>{flag}</li>
                                ))}
                              </ul>
                            </div>
                          )}
                          {event.points_awarded > 0 && (
                            <div className="mt-1 text-sm text-green-600">
                              +{event.points_awarded} points
                            </div>
                          )}
                        </div>
                        {event.validation_status === 'pending' && (
                          <div className="flex space-x-2">
                            <button
                              onClick={() => approveMutation.mutate(event._id || event.id)}
                              className="px-3 py-1 bg-green-600 text-white rounded hover:bg-green-700"
                            >
                              Approve
                            </button>
                            <button
                              onClick={() => rejectMutation.mutate(event._id || event.id)}
                              className="px-3 py-1 bg-red-600 text-white rounded hover:bg-red-700"
                            >
                              Reject
                            </button>
                          </div>
                        )}
                      </div>
                    </div>
                  </li>
                ))}
              </ul>
            </div>
          )}

          {data?.events?.length === 0 && (
            <div className="text-center py-12">
              <p className="text-gray-500">No events found</p>
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

