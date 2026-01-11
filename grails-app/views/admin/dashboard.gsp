<!doctype html>
<html>
<head>
    <meta name="layout" content="dashboard"/>
    <title>Admin Dashboard - OBT Portal</title>
    <content tag="currentNav">dashboard</content>
</head>

<body>
    <div class="max-w-6xl mx-auto">
        <h1 class="text-2xl font-bold text-gray-900 mb-6">Admin Dashboard</h1>

        <!-- Stats Overview -->
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-primary-600">${orgCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Organizations</div>
                </div>
            </g:render>

            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-green-600">${projectCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Projects</div>
                </div>
            </g:render>

            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-purple-600">${userCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Users</div>
                </div>
            </g:render>

            <g:render template="/components/card">
                <div class="text-center">
                    <div class="text-3xl font-bold text-orange-600">${expenseCount ?: 0}</div>
                    <div class="text-gray-500 text-sm">Expenses</div>
                </div>
            </g:render>
        </div>

        <!-- Quick Actions -->
        <g:render template="/components/card" model="[title: 'Quick Actions']">
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                <g:render template="/components/button" model="[
                    label: 'Manage Users',
                    variant: 'primary',
                    fullWidth: true
                ]"/>
                <g:render template="/components/button" model="[
                    label: 'View Projects',
                    variant: 'secondary',
                    fullWidth: true
                ]"/>
                <g:render template="/components/button" model="[
                    label: 'View Reports',
                    variant: 'secondary',
                    fullWidth: true
                ]"/>
            </div>
        </g:render>
    </div>
</body>
</html>
