<!doctype html>
<html>
<head>
    <meta name="layout" content="dashboard"/>
    <title>Dashboard - OBT Portal</title>
    <content tag="currentNav">dashboard</content>
</head>

<body>
    <div class="max-w-3xl mx-auto">
        <!-- Greeting and Project Selector -->
        <div class="mb-6">
            <h1 class="text-xl sm:text-2xl font-semibold text-gray-900 mb-4">
                Hello ${user?.username ?: 'User'}, review the project:
            </h1>

            <!-- Project Selector -->
            <g:render template="/fpr/projectSelector" model="[projects: user?.assignedProjects, selectedProjectId: params.projectId]"/>
        </div>

        <!-- Project Info Card (loads based on selected project) -->
        <div id="project-info" class="mb-6">
            <g:if test="${project}">
                <g:render template="/fpr/projectInfo" model="[project: project, projectYear: projectYear]"/>
            </g:if>
            <g:else>
                <g:render template="/components/card">
                    <div class="text-center text-gray-500 py-8">
                        Select a project to view details
                    </div>
                </g:render>
            </g:else>
        </div>

        <!-- Action Buttons -->
        <g:render template="/fpr/actionButtons" model="[projectId: project?.id]"/>
    </div>
</body>
</html>
