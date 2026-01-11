<%--
  Tooltip Component

  Parameters:
    text - Tooltip text to display on hover
    position (optional) - 'top', 'bottom', 'left', 'right' (default: 'top')

  Usage:
    <g:render template="/components/tooltip" model="[text: 'Jul 2025 - Jul 2026']">
        <span class="text-gray-500 cursor-help">Year 1</span>
    </g:render>
--%>
<%
    def positionClasses = [
        top: 'bottom-full left-1/2 -translate-x-1/2 mb-2',
        bottom: 'top-full left-1/2 -translate-x-1/2 mt-2',
        left: 'right-full top-1/2 -translate-y-1/2 mr-2',
        right: 'left-full top-1/2 -translate-y-1/2 ml-2'
    ]
    def pos = positionClasses[position ?: 'top']
%>
<span class="relative group inline-flex items-center">
    ${raw(body())}
    <span class="absolute ${pos} hidden group-hover:block z-50 px-2 py-1 text-xs text-white bg-gray-900 rounded whitespace-nowrap">
        ${text}
    </span>
</span>
