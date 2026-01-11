<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>OBT Portal - Dashboard</title>
</head>
<body>

<div class="bg-white rounded-lg shadow p-6">
    <h1 class="text-2xl font-bold text-gray-800 mb-4">Welcome to OBT Portal</h1>
    <p class="text-gray-600 mb-6">Oral Bible Translation Project Management System</p>

    <sec:ifAnyGranted roles="ROLE_FPR">
        <!-- FPR Dashboard -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-8">
            <button class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-4 px-6 rounded-lg transition duration-150">
                Report Expense
            </button>
            <button class="bg-green-600 hover:bg-green-700 text-white font-medium py-4 px-6 rounded-lg transition duration-150">
                Request Prayer
            </button>
            <button class="bg-purple-600 hover:bg-purple-700 text-white font-medium py-4 px-6 rounded-lg transition duration-150">
                Share Good News
            </button>
        </div>
    </sec:ifAnyGranted>

    <sec:ifAnyGranted roles="ROLE_PSS">
        <!-- PSS Dashboard -->
        <div class="bg-gray-50 rounded-lg p-4 mb-6">
            <h2 class="text-lg font-semibold text-gray-700 mb-2">Project Support Specialist View</h2>
            <p class="text-gray-600">Review submitted reports from Field Partner Representatives.</p>
        </div>
    </sec:ifAnyGranted>

    <sec:ifAnyGranted roles="ROLE_ADMIN">
        <!-- Admin Links -->
        <div class="border-t pt-6 mt-6">
            <h2 class="text-lg font-semibold text-gray-700 mb-4">Administration</h2>
            <div class="space-y-2">
                <a href="/admin/users" class="block text-blue-600 hover:text-blue-800">
                    Manage Users
                </a>
            </div>
        </div>
    </sec:ifAnyGranted>

    <!-- System Info (Development) -->
    <g:if env="development">
        <div class="border-t pt-6 mt-6 text-sm text-gray-500">
            <h3 class="font-medium text-gray-700 mb-2">Development Info</h3>
            <ul class="space-y-1">
                <li>Environment: ${grails.util.Environment.current.name}</li>
                <li>Grails Version: <g:meta name="info.app.grailsVersion"/></li>
                <li>Controllers: ${grailsApplication.controllerClasses.size()}</li>
                <li>Domains: ${grailsApplication.domainClasses.size()}</li>
            </ul>
        </div>
    </g:if>
</div>

</body>
</html>
