package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class PrayerRequest {

    String request
    Date dateSubmitted

    Date dateCreated
    Date lastUpdated

    static belongsTo = [
        project: Project,
        submittedBy: User
    ]

    static constraints = {
        request nullable: false, blank: false, maxSize: 2000
        dateSubmitted nullable: false
        project nullable: false
        submittedBy nullable: false
    }

    String toString() {
        request?.take(50)
    }
}
