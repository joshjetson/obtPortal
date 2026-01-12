package com.obtPortal

enum ProjectStatus {
    ACTIVE('Active'),
    ARCHIVED('Archived')

    final String displayName

    ProjectStatus(String displayName) {
        this.displayName = displayName
    }

    String toString() {
        displayName
    }
}
