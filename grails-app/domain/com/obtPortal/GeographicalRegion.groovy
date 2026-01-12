package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class GeographicalRegion {

    String name

    Date dateCreated
    Date lastUpdated

    static hasMany = [projects: Project]

    static constraints = {
        name nullable: false, blank: false, unique: true, maxSize: 255
    }

    String toString() {
        name
    }
}
