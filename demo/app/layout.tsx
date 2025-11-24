import type { Metadata } from 'next'
import './globals.css'

export const metadata: Metadata = {
  title: 'FarmPulse - Farmer Activity Tracking & Rewards System',
  description: 'A comprehensive application designed to capture and validate farmers\' daily actions and habits, turning their activities into measurable and rewarding points with robust anti-fraud mechanisms.',
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  )
}

