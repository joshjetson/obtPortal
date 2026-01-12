package com.obtPortal

import grails.compiler.GrailsCompileStatic
import grails.gorm.DetachedCriteria
import groovy.transform.ToString

/**
 * Explicit join table for User-Project many-to-many relationship (Field Partner Reps)
 * Following the UserRole pattern from awana application
 */
@GrailsCompileStatic
@ToString(cache = true, includeNames = true, includePackage = false)
class UserProject implements Serializable {

    private static final long serialVersionUID = 1

    User user
    Project project

    static UserProject get(long userId, long projectId) {
        criteriaFor(userId, projectId).get() as UserProject
    }

    static boolean exists(long userId, long projectId) {
        criteriaFor(userId, projectId).count()
    }

    private static DetachedCriteria<UserProject> criteriaFor(long userId, long projectId) {
        UserProject.where {
            user == User.load(userId) &&
            project == Project.load(projectId)
        }
    }

    static UserProject create(User user, Project project, boolean flush = false) {
        def instance = new UserProject(user: user, project: project)
        instance.save(flush: flush)
        instance
    }

    static boolean remove(User u, Project p) {
        if (u == null || p == null) return false
        int rowCount = UserProject.where { user == u && project == p }.deleteAll() as int
        rowCount > 0
    }

    static void removeAll(User u) {
        if (u == null) return
        UserProject.where { user == u }.deleteAll()
    }

    static void removeAll(Project p) {
        if (p == null) return
        UserProject.where { project == p }.deleteAll()
    }

    /**
     * Get all projects for a user
     */
    static List<Project> getProjectsForUser(User u) {
        if (u == null) return []
        (UserProject.findAllByUser(u) as List<UserProject>)*.project
    }

    /**
     * Get all users (FPRs) for a project
     */
    static List<User> getUsersForProject(Project p) {
        if (p == null) return []
        (UserProject.findAllByProject(p) as List<UserProject>)*.user
    }

    static constraints = {
        user nullable: false
        project nullable: false
    }

    static mapping = {
        id composite: ['user', 'project']
        table 'project_field_partner_rep'
        user column: 'user_id'
        project column: 'project_id'
        version false
    }
}
