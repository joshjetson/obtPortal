package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class Organization {

    String name

    Date dateCreated
    Date lastUpdated

    static hasMany = [
        projects: Project,
        fieldPartnerReps: User
    ]

    static constraints = {
        name nullable: false, blank: false, unique: true, maxSize: 255
    }

    static mapping = {
        projects cascade: 'all-delete-orphan'
        fieldPartnerReps joinTable: [name: 'organization_field_partner_rep', key: 'organization_id', column: 'user_id']
    }

    String toString() {
        name
    }
}
