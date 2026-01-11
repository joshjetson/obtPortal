<%--
  Left Navigation Component

  Parameters:
    currentPage (optional) - Current page identifier for highlighting

  Usage:
    <g:render template="/components/leftNav" model="[currentPage: 'dashboard']"/>
--%>
<%
    def isActive = { page -> currentPage == page ? 'bg-primary-50 text-primary-700 border-primary-500' : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900 border-transparent' }
%>
<nav class="w-64 bg-white border-r border-gray-200 min-h-screen hidden lg:block">
    <div class="p-4">
        <sec:ifAnyGranted roles="ROLE_FPR">
            <ul class="space-y-1">
                <li>
                    <a href="/"
                       class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('dashboard')}">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
                        </svg>
                        Dashboard
                    </a>
                </li>
                <li>
                    <a href="/projects"
                       class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('projects')}">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                        Projects
                    </a>
                </li>
                <li>
                    <a href="/account"
                       class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('account')}">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                        </svg>
                        My Account
                    </a>
                </li>
            </ul>
        </sec:ifAnyGranted>

        <sec:ifAnyGranted roles="ROLE_PSS">
            <ul class="space-y-1">
                <li>
                    <a href="/"
                       class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('dashboard')}">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
                        </svg>
                        Dashboard
                    </a>
                </li>
                <li>
                    <a href="/reviews"
                       class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('reviews')}">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"/>
                        </svg>
                        Reviews
                    </a>
                </li>
                <li>
                    <a href="/account"
                       class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('account')}">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                        </svg>
                        My Account
                    </a>
                </li>
            </ul>
        </sec:ifAnyGranted>

        <sec:ifAnyGranted roles="ROLE_ADMIN">
            <div class="mt-6 pt-6 border-t border-gray-200">
                <h3 class="px-3 text-xs font-semibold text-gray-500 uppercase tracking-wider">Admin</h3>
                <ul class="mt-2 space-y-1">
                    <li>
                        <a href="/admin/users"
                           class="flex items-center px-3 py-2 text-sm font-medium rounded-lg border-l-4 ${isActive('users')}">
                            <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"/>
                            </svg>
                            Users
                        </a>
                    </li>
                </ul>
            </div>
        </sec:ifAnyGranted>
    </div>
</nav>

<!-- Mobile bottom navigation -->
<nav class="lg:hidden fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 z-40 safe-bottom">
    <sec:ifAnyGranted roles="ROLE_FPR">
        <div class="flex justify-around py-2">
            <a href="/" class="flex flex-col items-center px-3 py-2 text-xs ${currentPage == 'dashboard' ? 'text-primary-600' : 'text-gray-600'}">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
                </svg>
                Dashboard
            </a>
            <a href="/projects" class="flex flex-col items-center px-3 py-2 text-xs ${currentPage == 'projects' ? 'text-primary-600' : 'text-gray-600'}">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                Projects
            </a>
            <a href="/account" class="flex flex-col items-center px-3 py-2 text-xs ${currentPage == 'account' ? 'text-primary-600' : 'text-gray-600'}">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                </svg>
                Account
            </a>
        </div>
    </sec:ifAnyGranted>
</nav>
