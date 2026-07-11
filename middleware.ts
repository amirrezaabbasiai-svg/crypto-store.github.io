import { NextResponse } from 'next/server'
import type { NextRequest } from 'next/server'

// This middleware protects admin routes
export function middleware(request: NextRequest) {
  const { pathname } = request.nextUrl

  // Protect admin routes
  if (pathname.startsWith('/admin')) {
    // In production, check for valid JWT token
    const token = request.cookies.get('admin-token')
    
    if (!token) {
      return NextResponse.redirect(new URL('/admin/login', request.url))
    }
  }

  return NextResponse.next()
}

export const config = {
  matcher: ['/admin/:path*'],
}
