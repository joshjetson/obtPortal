<%--
  Button Component

  Parameters:
    label - Button text
    variant - 'primary', 'secondary', 'danger', 'success', 'purple' (default: 'primary')
    type - 'button', 'submit' (default: 'button')
    hxGet (optional) - HTMX get URL
    hxPost (optional) - HTMX post URL
    hxTarget (optional) - HTMX target selector
    hxSwap (optional) - HTMX swap strategy
    icon (optional) - Icon name
    fullWidth (optional) - Make button full width
    disabled (optional) - Disable button
    class (optional) - Additional CSS classes

  Usage:
    <g:render template="/components/button" model="[
        label: 'Report Expense',
        variant: 'primary',
        hxGet: '/universal/show?template=expenses/form',
        hxTarget: '#content'
    ]"/>
--%>
<%
    def variantClasses = [
        primary: 'bg-primary-600 hover:bg-primary-700 text-white',
        secondary: 'bg-gray-200 hover:bg-gray-300 text-gray-900',
        danger: 'bg-red-600 hover:bg-red-700 text-white',
        success: 'bg-green-600 hover:bg-green-700 text-white',
        purple: 'bg-purple-600 hover:bg-purple-700 text-white'
    ]
    def classes = variantClasses[variant ?: 'primary']
    def widthClass = fullWidth ? 'w-full' : ''
    def disabledClass = disabled ? 'opacity-50 cursor-not-allowed' : ''
%>
<button type="${type ?: 'button'}"
        class="font-medium py-3 px-6 rounded-lg transition-colors min-h-11 ${classes} ${widthClass} ${disabledClass} ${attrs?.class ?: ''}"
        <g:if test="${hxGet}">hx-get="${hxGet}"</g:if>
        <g:if test="${hxPost}">hx-post="${hxPost}"</g:if>
        <g:if test="${hxTarget}">hx-target="${hxTarget}"</g:if>
        <g:if test="${hxSwap}">hx-swap="${hxSwap}"</g:if>
        <g:if test="${disabled}">disabled</g:if>>
    ${label}
</button>
