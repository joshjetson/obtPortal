<%--
  Select Component

  Parameters:
    name - Field name
    label (optional) - Label text
    options - List of options (can be domain objects or maps with 'id' and 'label')
    value (optional) - Currently selected value
    optionKey (optional) - Property to use as option value (default: 'id')
    optionValue (optional) - Property to use as option display text (default: 'toString()')
    placeholder (optional) - Placeholder option text
    hxGet (optional) - HTMX get URL on change
    hxTarget (optional) - HTMX target selector
    hxTrigger (optional) - HTMX trigger (default: 'change')
    required (optional) - Mark as required
    class (optional) - Additional CSS classes

  Usage:
    <g:render template="/components/select" model="[
        name: 'projectId',
        label: 'Select Project',
        options: projects,
        optionKey: 'id',
        optionValue: 'title',
        hxGet: '/universal/show?template=fpr/projectInfo',
        hxTarget: '#project-info'
    ]"/>
--%>
<div class="${attrs?.class ?: ''}">
    <g:if test="${label}">
        <label for="${name}" class="block text-sm font-medium text-gray-700 mb-1">${label}</label>
    </g:if>
    <select name="${name}"
            id="${name}"
            class="block w-full rounded-lg border-gray-300 shadow-sm focus:border-primary-500 focus:ring-primary-500 min-h-11 text-base"
            <g:if test="${hxGet}">hx-get="${hxGet}"</g:if>
            <g:if test="${hxTarget}">hx-target="${hxTarget}"</g:if>
            <g:if test="${hxTrigger}">hx-trigger="${hxTrigger}"</g:if>
            <g:if test="${!hxTrigger && hxGet}">hx-trigger="change"</g:if>
            <g:if test="${hxInclude}">hx-include="${hxInclude}"</g:if>
            <g:if test="${required}">required</g:if>>
        <g:if test="${placeholder}">
            <option value="">${placeholder}</option>
        </g:if>
        <g:each in="${options}" var="opt">
            <%
                def optId = optionKey ? opt[optionKey] : opt.id
                def optLabel = optionValue ? opt[optionValue] : opt.toString()
                def selected = (value?.toString() == optId?.toString()) ? 'selected' : ''
            %>
            <option value="${optId}" ${selected}>${optLabel}</option>
        </g:each>
    </select>
</div>
