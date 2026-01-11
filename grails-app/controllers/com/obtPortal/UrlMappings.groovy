package com.obtPortal

class UrlMappings {
    static mappings = {
        // Default convention: /$controller/$action/$id
        "/$controller/$action?/$id?(.$format)?"()

        // URL remapping: /admin/users -> userManagement controller
        "/admin/users"(controller: 'userManagement', action: 'index')
        "/admin/users/$action?/$id?"(controller: 'userManagement')

        // Root and errors
        "/"(controller: 'universal', action: 'index')
        "500"(view: '/error')
        "404"(view: '/notFound')
    }
}
