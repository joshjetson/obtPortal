<!doctype html>
<html>
<head>
    <meta name="layout" content="dashboard"/>
    <title>PSS Dashboard - OBT Portal</title>
    <content tag="currentNav">dashboard</content>
</head>

<body>
    <div class="max-w-4xl mx-auto">
        <h1 class="text-2xl font-bold text-gray-900 mb-6">
            Welcome back, ${user?.username ?: 'PSS'}
        </h1>

        <!-- Pending Reviews Summary -->
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-8">
            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-yellow-600">${pendingCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Pending Expenses</div>
                </div>
            </g:render>

            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-blue-600">${prayerCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Prayer Requests</div>
                </div>
            </g:render>

            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-purple-600">${storyCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Impact Stories</div>
                </div>
            </g:render>
        </div>

        <!-- Quick Actions -->
        <g:render template="/components/card" model="[title: 'Actions']">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <g:render template="/components/button" model="[
                    label: 'Review Expenses',
                    variant: 'primary',
                    fullWidth: true
                ]"/>
                <g:render template="/components/button" model="[
                    label: 'View Prayer Requests',
                    variant: 'success',
                    fullWidth: true
                ]"/>
            </div>
        </g:render>
    </div>
</body>
</html>
