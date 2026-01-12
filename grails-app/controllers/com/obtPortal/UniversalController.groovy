package com.obtPortal

import grails.core.GrailsApplication
import grails.plugin.springsecurity.SpringSecurityService

class UniversalController {

    UniversalDataService universalDataService
    GrailsApplication grailsApplication
    SpringSecurityService springSecurityService

    // O(1) lookup: role combination -> [view, data params]
    // Note: This does not have to be done its just pretty simple so why not.
    static final Map<String, Map> ROLE_DASHBOARDS = [
        '[ROLE_ADMIN, ROLE_USER]': [
            view: '/admin/dashboard',
            'data[user]': 'currentUser',
            'data[orgCount]': 'count:Organization',
            'data[projectCount]': 'count:Project',
            'data[userCount]': 'count:User',
            'data[expenseCount]': 'count:Expense'
        ],
        '[ROLE_PSS, ROLE_USER]': [
            view: '/pss/dashboard',
            'data[user]': 'currentUser',
            'data[pendingCount]': 'count:Expense',
            'data[prayerCount]': 'count:PrayerRequest',
            'data[storyCount]': 'count:ImpactStory'
        ],
        '[ROLE_FPR, ROLE_USER]': [
            view: '/fpr/dashboard',
            'data[user]': 'currentUser'
        ]
    ]

    static final Map DEFAULT_PARAMS = [view: '/fpr/dashboard', 'data[user]': 'currentUser']

    // ==========================================================
    // ROOT - ROLE-BASED DASHBOARD ROUTING
    // ==========================================================

    def index() {
        def key = springSecurityService.currentUser?.authorities?.collect { it.authority }?.sort()?.toString()
        def dashboardParams = ROLE_DASHBOARDS[key] ?: DEFAULT_PARAMS

        redirect action: 'show', params: dashboardParams
    }

    // ==========================================================
    // SINGLE RENDER ENTRYPOINT
    // ==========================================================

    def show() {

        boolean isHtmx = isHtmxRequest()
        Map model = buildModelFromRequest()

        // HTMX: fragments only
        if (isHtmx) {
            if (!params.template) {
                render status: 400, text: 'HTMX request requires template'
                return
            }

            render template: params.template, model: model
            return
        }

        // Non-HTMX: full page only
        if (!params.view) {
            render status: 400, text: 'Non-HTMX request requires view'
            return
        }

        render view: params.view, model: model
    }

    // ==========================================================
    // MODEL CONSTRUCTION (DECLARATIVE)
    // ==========================================================

    private Map buildModelFromRequest() {
        Map model = [:]

        /**
         * data[key]=instruction
         *
         * Examples:
         *   data[user]=currentUser
         *   data[projects]=list:Project
         *   data[project]=get:Project:projectId
         *   data[count]=count:Expense
         *   data[dashboard]=service:getDashboardData
         */
        params.findAll { k, _ -> k.startsWith('data[') }.each { key, instruction ->
            model[extractModelKey(key)] = resolveInstruction(instruction)
        }

        return model
    }

    // ==========================================================
    // INSTRUCTION RESOLUTION
    // ==========================================================

    private Map<String, Closure> getInstructionHandlers() {
        [
            'list'       : { parts -> universalDataService.list(resolveDomain(parts[1])) },
            'get'        : { parts -> universalDataService.getById(resolveDomain(parts[1]), params.long(parts[2] ?: 'id')) },
            'count'      : { parts -> universalDataService.count(resolveDomain(parts[1])) },
            // Reload user from DB to ensure lazy collections can be loaded
            // springSecurityService.currentUser returns a potentially detached instance
            'currentUser': { parts ->
                def u = springSecurityService.currentUser
                u ? User.get(u.id) : null
            },
            'service'    : { parts -> invokeServiceMethod(parts) }
        ]
    }

    private Object resolveInstruction(String instruction) {
        def parts = instruction.split(':')
        def handler = instructionHandlers[parts[0]]

        if (!handler) {
            throw new IllegalArgumentException("Unknown data instruction: ${instruction}")
        }

        handler(parts)
    }

    // ==========================================================
    // SAFE SERVICE METHOD INVOCATION
    // ==========================================================

    private Object invokeServiceMethod(String[] parts) {
        String methodName = parts[1]

        if (!universalDataService.metaClass.respondsTo(universalDataService, methodName, Map)) {
            throw new IllegalArgumentException("Service method not allowed: ${methodName}")
        }

        return universalDataService."${methodName}"(params)
    }

    // ==========================================================
    // CRUD
    // ==========================================================

    def save() {
        universalDataService.save(resolveDomain(params.domainName), params)
        show()
    }

    def update(Long id) {
        universalDataService.update(resolveDomain(params.domainName), id, params)
        show()
    }

    def delete(Long id) {
        universalDataService.deleteById(resolveDomain(params.domainName), id)
        render status: 200
    }

    // ==========================================================
    // HELPERS
    // ==========================================================

    private boolean isHtmxRequest() {
        request.getHeader('HX-Request') == 'true'
    }

    private String extractModelKey(String rawKey) {
        rawKey.replace('data[', '').replace(']', '')
    }

    private Class resolveDomain(String name) {
        grailsApplication
            .getDomainClass("com.obtPortal.${name}")
            ?.clazz
    }
}
