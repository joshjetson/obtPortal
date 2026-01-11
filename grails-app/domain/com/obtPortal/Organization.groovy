package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class Organization {

    String name

    Date dateCreated
    Date lastUpdated

    static hasMany = [projects: Project]

    static constraints = {
        name nullable: false, blank: false, unique: true, maxSize: 255
    }

    static mapping = {
        projects cascade: 'all-delete-orphan'
    }

    String toString() {
        name
    }
}
