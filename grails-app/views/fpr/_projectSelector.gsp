<%--
  Project Selector Fragment

  Model:
    projects - Collection of Project objects
    selectedProjectId - Currently selected project ID
--%>
<g:if test="${projects}">
    <select name="projectId"
            class="block w-full rounded-lg border-gray-300 shadow-sm focus:border-primary-500 focus:ring-primary-500 min-h-11 text-base"
            hx-get="/universal/show"
            hx-target="#project-info"
            hx-include="[name='projectId']"
            hx-vals='{"template": "/fpr/projectInfo", "data[project]": "get:Project:projectId"}'
            hx-trigger="change">
        <option value="">Select a project...</option>
        <g:each in="${projects}" var="proj">
            <option value="${proj.id}" ${selectedProjectId?.toString() == proj.id?.toString() ? 'selected' : ''}>
                ${proj.title}
            </option>
        </g:each>
    </select>
</g:if>
<g:else>
    <div class="text-gray-500 text-sm py-2">
        No projects assigned to you.
    </div>
</g:else>
