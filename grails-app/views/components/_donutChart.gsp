<%--
  Donut Chart Component

  Parameters:
    percentage - Percentage value (0-100)
    spent - Amount spent (for legend)
    total - Total amount (for legend)
    remaining - Remaining amount (for legend)
    spentColor (optional) - Color for spent portion (default: 'primary-500')
    remainingColor (optional) - Color for remaining portion (default: 'gray-200')
    size (optional) - Size of chart (default: '200px')
    onSpentClick (optional) - HTMX attributes for spent legend click
    onRemainingClick (optional) - HTMX attributes for remaining legend click

  Usage:
    <g:render template="/components/donutChart" model="[
        percentage: 45,
        spent: 754,
        total: 1690,
        remaining: 936
    ]"/>
--%>
<%
    def pct = percentage ?: 0
    def spentDegrees = (pct / 100) * 360
    def chartSize = size ?: '180px'
%>
<div class="flex flex-col items-center">
    <!-- Donut Chart -->
    <div class="relative" style="width: ${chartSize}; height: ${chartSize};">
        <div class="absolute inset-0 rounded-full"
             style="background: conic-gradient(
                 #2563eb 0deg ${spentDegrees}deg,
                 #e5e7eb ${spentDegrees}deg 360deg
             );">
        </div>
        <!-- Inner circle (creates the donut hole) -->
        <div class="absolute inset-0 m-8 bg-white rounded-full flex items-center justify-center">
            <span class="text-3xl font-bold text-gray-900">${pct}%</span>
        </div>
    </div>

    <!-- Legend -->
    <div class="mt-4 space-y-2 text-sm w-full max-w-xs">
        <div class="flex items-center justify-between">
            <div class="flex items-center">
                <span class="w-3 h-3 rounded-full bg-primary-600 mr-2"></span>
                <span class="text-gray-600">Spent</span>
            </div>
            <g:if test="${onSpentClick}">
                <button class="font-medium text-primary-600 hover:text-primary-800 underline"
                        ${raw(onSpentClick)}>
                    <g:formatNumber number="${spent}" type="currency" currencyCode="USD"/>
                </button>
            </g:if>
            <g:else>
                <span class="font-medium text-gray-900">
                    <g:formatNumber number="${spent}" type="currency" currencyCode="USD"/>
                    of <g:formatNumber number="${total}" type="currency" currencyCode="USD"/>
                </span>
            </g:else>
        </div>
        <div class="flex items-center justify-between">
            <div class="flex items-center">
                <span class="w-3 h-3 rounded-full bg-gray-300 mr-2"></span>
                <span class="text-gray-600">Remaining</span>
            </div>
            <g:if test="${onRemainingClick}">
                <button class="font-medium text-primary-600 hover:text-primary-800 underline"
                        ${raw(onRemainingClick)}>
                    <g:formatNumber number="${remaining}" type="currency" currencyCode="USD"/>
                </button>
            </g:if>
            <g:else>
                <span class="font-medium text-gray-900">
                    <g:formatNumber number="${remaining}" type="currency" currencyCode="USD"/>
                </span>
            </g:else>
        </div>
    </div>
</div>
