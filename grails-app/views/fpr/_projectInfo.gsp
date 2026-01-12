<%--
  Project Info Fragment

  Model:
    project - Project object
    projectYear (optional) - Specific ProjectYear, defaults to latest
--%>
<g:if test="${project}">
    <%
        // Get project year - use provided or get the latest (handle empty list)
        def sortedYears = project.projectYears?.sort { it.yearNumber }
        def currentYear = projectYear ?: (sortedYears ? sortedYears.last() : null)
        def totalYears = project.projectYears?.size() ?: 0
        def percentSpent = currentYear?.getPercentSpent() ?: 0
        def totalSpent = currentYear?.getTotalSpent() ?: 0
        def totalFunding = currentYear?.totalFunding ?: 0
        def remainingBalance = currentYear?.getRemainingBalance() ?: 0
        def yearStart = currentYear?.startDate?.format('MMM d, yyyy')
        def yearEnd = currentYear?.endDate?.format('MMM d, yyyy')
    %>

    <g:render template="/components/card">
        <!-- Project Title -->
        <div class="text-center mb-6">
            <h2 class="text-xl font-bold text-gray-900">${project.title}</h2>
            <p class="text-gray-500">${project.organization?.name}</p>
        </div>

        <g:if test="${currentYear}">
            <!-- Year Indicator with Tooltip -->
            <div class="text-center mb-4">
                <g:render template="/components/tooltip" model="[text: '${yearStart} - ${yearEnd}']">
                    <span class="text-gray-700 font-medium">
                        Year ${currentYear.yearNumber} Funds Spent
                        <svg class="inline-block w-4 h-4 ml-1 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                    </span>
                </g:render>
            </div>

            <!-- Year Navigation + Donut Chart -->
            <div class="flex items-center justify-center mb-6">
                <!-- Previous Year Arrow -->
                <g:if test="${currentYear.yearNumber > 1}">
                    <button class="p-2 text-gray-400 hover:text-gray-600"
                            hx-get="/universal/show?template=/fpr/projectInfo&data[project]=get:Project:projectId&projectId=${project.id}&yearNumber=${currentYear.yearNumber - 1}"
                            hx-target="#project-info">
                        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
                        </svg>
                    </button>
                </g:if>
                <g:else>
                    <div class="w-12"></div>
                </g:else>

                <!-- Donut Chart -->
                <div class="mx-4">
                    <g:render template="/components/donutChart" model="[
                        percentage: percentSpent,
                        spent: totalSpent,
                        total: totalFunding,
                        remaining: remainingBalance
                    ]"/>
                </div>

                <!-- Next Year Arrow -->
                <g:if test="${currentYear.yearNumber < totalYears}">
                    <button class="p-2 text-gray-400 hover:text-gray-600"
                            hx-get="/universal/show?template=/fpr/projectInfo&data[project]=get:Project:projectId&projectId=${project.id}&yearNumber=${currentYear.yearNumber + 1}"
                            hx-target="#project-info">
                        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
                        </svg>
                    </button>
                </g:if>
                <g:else>
                    <div class="w-12"></div>
                </g:else>
            </div>
        </g:if>
        <g:else>
            <!-- No project years - show message -->
            <div class="text-center text-gray-500 py-8">
                <p>No financial data available for this project.</p>
                <p class="text-sm mt-2">Status: ${project.status}</p>
            </div>
        </g:else>
    </g:render>
</g:if>
<g:else>
    <g:render template="/components/card">
        <div class="text-center text-gray-500 py-8">
            Select a project to view details
        </div>
    </g:render>
</g:else>
