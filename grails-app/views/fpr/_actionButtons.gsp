<%--
  Action Buttons Fragment

  Model:
    projectId (optional) - Selected project ID for forms
--%>
<div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
    <g:render template="/components/button" model="[
        label: 'Report Expense',
        variant: 'primary',
        fullWidth: true
    ]"/>

    <g:render template="/components/button" model="[
        label: 'Request Prayer',
        variant: 'success',
        fullWidth: true
    ]"/>

    <g:render template="/components/button" model="[
        label: 'Share Good News',
        variant: 'purple',
        fullWidth: true
    ]"/>
</div>
