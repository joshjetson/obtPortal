<%--
  Card Component

  Parameters:
    title (optional) - Card title
    subtitle (optional) - Card subtitle
    padding (optional) - Override padding (default: 'p-4 sm:p-6')
    class (optional) - Additional CSS classes

  Usage:
    <g:render template="/components/card" model="[title: 'My Title']">
        Card content here
    </g:render>
--%>
<div class="bg-white rounded-lg shadow-sm border border-gray-200 ${padding ?: 'p-4 sm:p-6'} ${attrs?.class ?: ''}">
    <g:if test="${title}">
        <div class="mb-4">
            <h2 class="text-lg font-semibold text-gray-900">${title}</h2>
            <g:if test="${subtitle}">
                <p class="text-sm text-gray-500 mt-1">${subtitle}</p>
            </g:if>
        </div>
    </g:if>
    ${raw(body())}
</div>
