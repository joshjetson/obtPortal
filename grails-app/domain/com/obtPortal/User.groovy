package com.obtPortal

import grails.compiler.GrailsCompileStatic
import groovy.transform.EqualsAndHashCode
import groovy.transform.ToString

@GrailsCompileStatic
@EqualsAndHashCode(includes='username')
@ToString(includes='username', includeNames=true, includePackage=false)
class User implements Serializable {

    private static final long serialVersionUID = 1

    String username
    String password
    String name
    String contactNumber
    String email
    boolean enabled = true
    boolean accountExpired
    boolean accountLocked
    boolean passwordExpired

    Set<Role> getAuthorities() {
        (UserRole.findAllByUser(this) as List<UserRole>)*.role as Set<Role>
    }

    /**
     * Get projects assigned to this user (as Field Partner Rep)
     * Uses explicit join table pattern like getAuthorities()
     */
    List<Project> getAssignedProjects() {
        UserProject.getProjectsForUser(this)
    }

    static constraints = {
        password nullable: false, blank: false, password: true
        username nullable: false, blank: false, unique: true
        name nullable: true, maxSize: 255
        contactNumber nullable: true, maxSize: 50
        email nullable: true, email: true, maxSize: 255
    }

    static mapping = {
        table 'app_user'
        password column: '`password`'
    }
}
