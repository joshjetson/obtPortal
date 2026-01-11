package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class ImpactStory {

    String title
    String story
    Date dateSubmitted

    Date dateCreated
    Date lastUpdated

    static belongsTo = [
        project: Project,
        submittedBy: User
    ]

    static constraints = {
        title nullable: false, blank: false, maxSize: 255
        story nullable: false, blank: false, maxSize: 5000
        dateSubmitted nullable: false
        project nullable: false
        submittedBy nullable: false
    }

    String toString() {
        title
    }
}
