package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class Project {

    String title
    Date startDate
    String scope
    String currency
    BigDecimal mouExchangeRate
    ProjectStatus status = ProjectStatus.ACTIVE

    Date dateCreated
    Date lastUpdated

    static belongsTo = [
        organization: Organization,
        geographicalRegion: GeographicalRegion
    ]

    static hasMany = [
        projectYears: ProjectYear,
        expenses: Expense,
        prayerRequests: PrayerRequest,
        impactStories: ImpactStory,
        projectSupportSpecialists: User
    ]

    /**
     * Get Field Partner Reps for this project
     * Uses explicit join table pattern
     */
    List<User> getFieldPartnerReps() {
        UserProject.getUsersForProject(this)
    }

    static constraints = {
        title nullable: false, blank: false, maxSize: 255
        startDate nullable: false
        organization nullable: false
        geographicalRegion nullable: false
        scope nullable: true, maxSize: 5000
        currency nullable: true, maxSize: 10
        mouExchangeRate nullable: true, scale: 2
        status nullable: false
    }

    static mapping = {
        projectYears cascade: 'all-delete-orphan', sort: 'yearNumber'
        expenses cascade: 'all-delete-orphan'
        prayerRequests cascade: 'all-delete-orphan'
        impactStories cascade: 'all-delete-orphan'
        projectSupportSpecialists joinTable: [name: 'project_support_specialist', key: 'project_id', column: 'user_id']
        scope type: 'text'
    }

    String toString() {
        title
    }
}
