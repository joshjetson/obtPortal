package com.obtPortal

import grails.plugin.springsecurity.SpringSecurityService

class LoginController {

    SpringSecurityService springSecurityService

    def auth() {
        if (springSecurityService.isLoggedIn()) {
            redirect uri: '/'
            return
        }
        [loginError: params.login_error]
    }

    def denied() {
        render view: 'denied'
    }
}
