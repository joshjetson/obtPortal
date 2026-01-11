package com.obtPortal

import grails.compiler.GrailsCompileStatic

@GrailsCompileStatic
class ProjectYear {

    Integer yearNumber
    Date startDate
    Date endDate
    BigDecimal totalFunding

    Date dateCreated
    Date lastUpdated

    static belongsTo = [project: Project]

    static hasMany = [expenses: Expense]

    static constraints = {
        yearNumber nullable: false, min: 1
        startDate nullable: false
        endDate nullable: false
        totalFunding nullable: false, min: 0.0
        project nullable: false
    }

    static mapping = {
        expenses cascade: 'all-delete-orphan'
    }

    /**
     * Calculate total spent for this project year
     */
    BigDecimal getTotalSpent() {
        expenses?.findAll { it.status == ExpenseStatus.APPROVED }
                ?.sum { it.amount } as BigDecimal ?: 0.0
    }

    /**
     * Calculate remaining balance for this project year
     */
    BigDecimal getRemainingBalance() {
        totalFunding - getTotalSpent()
    }

    /**
     * Calculate percentage of funds spent
     */
    Integer getPercentSpent() {
        if (totalFunding == 0) return 0
        ((getTotalSpent() / totalFunding) * 100).intValue()
    }

    String toString() {
        "Year ${yearNumber} (${startDate?.format('MMM yyyy')} - ${endDate?.format('MMM yyyy')})"
    }
}
