package com.obtPortal

import grails.plugin.springsecurity.annotation.Secured

@Secured(['ROLE_ADMIN'])
class UserManagementController {

    UniversalDataService universalDataService

    def index() {
        def users = universalDataService.list(User)
        def roles = universalDataService.list(Role)
        [users: users, roles: roles]
    }

    def create() {
        def roles = universalDataService.list(Role)
        [roles: roles]
    }

    def save() {
        def role = universalDataService.getById(Role, params.long('roleId'))
        def user = universalDataService.createUserWithRole(params, role)

        if (user) {
            flash.message = "User ${user.username} created successfully"
            redirect action: 'index'
        } else {
            flash.error = "Failed to create user"
            redirect action: 'create'
        }
    }

    def edit(Long id) {
        def user = universalDataService.getById(User, id)
        def roles = universalDataService.list(Role)
        def currentRole = UserRole.findByUser(user)?.role
        [user: user, roles: roles, currentRole: currentRole]
    }

    def update(Long id) {
        def user = universalDataService.getById(User, id)
        def newRole = universalDataService.getById(Role, params.long('roleId'))

        if (user) {
            // Update user properties
            universalDataService.update(User, id, params)

            // Update role if changed
            if (newRole) {
                universalDataService.updateUserRole(user, newRole)
            }

            flash.message = "User ${user.username} updated successfully"
            redirect action: 'index'
        } else {
            flash.error = "User not found"
            redirect action: 'index'
        }
    }

    def delete(Long id) {
        def user = universalDataService.getById(User, id)

        if (user && universalDataService.deleteUser(user)) {
            flash.message = "User deleted successfully"
        } else {
            flash.error = "Failed to delete user"
        }

        redirect action: 'index'
    }
}
