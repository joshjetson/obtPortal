package com.obtPortal

class BootStrap {

    BootstrapService bootstrapService

    def init = { servletContext ->
        bootstrapService.createRoles()
        bootstrapService.createDevelopmentUsers()
        bootstrapService.createDevelopmentData()

        println "==================================="
        println "OBT Portal Bootstrap Complete"
        println "==================================="
    }

    def destroy = {
    }
}
