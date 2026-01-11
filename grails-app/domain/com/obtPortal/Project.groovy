package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class Project {

    String title
    Date startDate

    Date dateCreated
    Date lastUpdated

    static belongsTo = [organization: Organization, fieldPartnerRep: User]

    static hasMany = [
        projectYears: ProjectYear,
        expenses: Expense,
        prayerRequests: PrayerRequest,
        impactStories: ImpactStory
    ]

    static constraints = {
        title nullable: false, blank: false, maxSize: 255
        startDate nullable: false
        organization nullable: false
        fieldPartnerRep nullable: false
    }

    static mapping = {
        projectYears cascade: 'all-delete-orphan', sort: 'yearNumber'
        expenses cascade: 'all-delete-orphan'
        prayerRequests cascade: 'all-delete-orphan'
        impactStories cascade: 'all-delete-orphan'
    }

    String toString() {
        title
    }
}
