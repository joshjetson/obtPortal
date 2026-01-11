package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class Expense {

    BigDecimal amount
    String description
    Date dateSubmitted
    ExpenseStatus status = ExpenseStatus.PENDING

    Date dateCreated
    Date lastUpdated

    static belongsTo = [
        project: Project,
        projectYear: ProjectYear,
        submittedBy: User
    ]

    static constraints = {
        amount nullable: false, min: 0.01
        description nullable: false, blank: false, maxSize: 1000
        dateSubmitted nullable: false
        status nullable: false
        project nullable: false
        projectYear nullable: false
        submittedBy nullable: false
    }

    String toString() {
        "\$${amount} - ${description?.take(50)}"
    }
}
