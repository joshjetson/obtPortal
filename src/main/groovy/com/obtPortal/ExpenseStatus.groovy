package com.obtPortal

enum ExpenseStatus {
    PENDING('Pending'),
    APPROVED('Approved'),
    REJECTED('Rejected')

    final String displayName

    ExpenseStatus(String displayName) {
        this.displayName = displayName
    }

    String toString() {
        displayName
    }
}
