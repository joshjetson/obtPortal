package com.obtPortal

import grails.gorm.transactions.Transactional
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.security.crypto.password.PasswordEncoder

@Transactional
class BootstrapService {

    @Autowired
    PasswordEncoder passwordEncoder

    def createRoles() {
        if (!Role.count()) {
            Role.findOrSaveWhere(authority: 'ROLE_ADMIN')
            Role.findOrSaveWhere(authority: 'ROLE_USER')
            Role.findOrSaveWhere(authority: 'ROLE_PSS')
            Role.findOrSaveWhere(authority: 'ROLE_FPR')
        }
    }

    def createDevelopmentUsers() {
        if (!User.count()) {
            // Admin user
            User admin = new User(
                username: 'admin',
                password: passwordEncoder.encode('admin123'),
                enabled: true
            ).save(failOnError: true)
            UserRole.create(admin, Role.findByAuthority('ROLE_ADMIN'))
            UserRole.create(admin, Role.findByAuthority('ROLE_USER'))

            // PSS user
            User pss = new User(
                username: 'pss',
                password: passwordEncoder.encode('pss123'),
                enabled: true
            ).save(failOnError: true)
            UserRole.create(pss, Role.findByAuthority('ROLE_USER'))
            UserRole.create(pss, Role.findByAuthority('ROLE_PSS'))

            // FPR user 1 - Maria (Africa projects)
            User fpr = new User(
                username: 'fpr',
                password: passwordEncoder.encode('fpr123'),
                enabled: true
            ).save(failOnError: true)
            UserRole.create(fpr, Role.findByAuthority('ROLE_USER'))
            UserRole.create(fpr, Role.findByAuthority('ROLE_FPR'))

            // FPR user 2 - John (Asia projects)
            User fpr2 = new User(
                username: 'john',
                password: passwordEncoder.encode('john123'),
                enabled: true
            ).save(failOnError: true)
            UserRole.create(fpr2, Role.findByAuthority('ROLE_USER'))
            UserRole.create(fpr2, Role.findByAuthority('ROLE_FPR'))

            // FPR user 3 - Sarah (Americas projects)
            User fpr3 = new User(
                username: 'sarah',
                password: passwordEncoder.encode('sarah123'),
                enabled: true
            ).save(failOnError: true)
            UserRole.create(fpr3, Role.findByAuthority('ROLE_USER'))
            UserRole.create(fpr3, Role.findByAuthority('ROLE_FPR'))

            println "Created admin user: admin/admin123"
            println "Created PSS user: pss/pss123"
            println "Created FPR users: fpr/fpr123, john/john123, sarah/sarah123"
        }
    }

    def createDevelopmentData() {
        if (!Organization.count()) {
            User fpr = User.findByUsername('fpr')
            User john = User.findByUsername('john')
            User sarah = User.findByUsername('sarah')

            // Create organizations
            Organization org1 = new Organization(
                name: 'Bible Translation Partners'
            ).save(failOnError: true)

            Organization org2 = new Organization(
                name: 'Global Scripture Access'
            ).save(failOnError: true)

            Organization org3 = new Organization(
                name: 'Asia Pacific Bible Society'
            ).save(failOnError: true)

            Organization org4 = new Organization(
                name: 'Latin America Scripture Union'
            ).save(failOnError: true)

            // Create projects
            Date now = new Date()
            Calendar cal = Calendar.getInstance()

            // Project 1 - Year 1 started 6 months ago
            cal.setTime(now)
            cal.add(Calendar.MONTH, -6)
            Date project1Start = cal.getTime()

            Project project1 = new Project(
                title: 'Swahili Audio Bible Translation',
                organization: org1,
                fieldPartnerRep: fpr,
                startDate: project1Start
            ).save(failOnError: true)

            // Project 1 - Year 1
            cal.setTime(project1Start)
            Date year1Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date year1End = cal.getTime()

            ProjectYear py1 = new ProjectYear(
                project: project1,
                yearNumber: 1,
                startDate: year1Start,
                endDate: year1End,
                totalFunding: 1690.00
            ).save(failOnError: true)

            // Project 2 - started 18 months ago (has 2 years)
            cal.setTime(now)
            cal.add(Calendar.MONTH, -18)
            Date project2Start = cal.getTime()

            Project project2 = new Project(
                title: 'Hausa New Testament Recording',
                organization: org2,
                fieldPartnerRep: fpr,
                startDate: project2Start
            ).save(failOnError: true)

            // Project 2 - Year 1 (complete)
            cal.setTime(project2Start)
            Date p2y1Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date p2y1End = cal.getTime()

            ProjectYear py2y1 = new ProjectYear(
                project: project2,
                yearNumber: 1,
                startDate: p2y1Start,
                endDate: p2y1End,
                totalFunding: 2500.00
            ).save(failOnError: true)

            // Project 2 - Year 2 (current)
            cal.add(Calendar.DAY_OF_MONTH, 1)
            Date p2y2Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date p2y2End = cal.getTime()

            ProjectYear py2y2 = new ProjectYear(
                project: project2,
                yearNumber: 2,
                startDate: p2y2Start,
                endDate: p2y2End,
                totalFunding: 3000.00
            ).save(failOnError: true)

            // Add some expenses for Project 1
            new Expense(
                project: project1,
                projectYear: py1,
                submittedBy: fpr,
                amount: 350.00,
                description: 'Recording equipment rental',
                dateSubmitted: new Date() - 30,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project1,
                projectYear: py1,
                submittedBy: fpr,
                amount: 404.00,
                description: 'Translation team travel expenses',
                dateSubmitted: new Date() - 15,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project1,
                projectYear: py1,
                submittedBy: fpr,
                amount: 125.00,
                description: 'Office supplies and materials',
                dateSubmitted: new Date() - 5,
                status: ExpenseStatus.PENDING
            ).save(failOnError: true)

            // Add expenses for Project 2
            new Expense(
                project: project2,
                projectYear: py2y1,
                submittedBy: fpr,
                amount: 2400.00,
                description: 'Year 1 translation work completed',
                dateSubmitted: new Date() - 200,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project2,
                projectYear: py2y2,
                submittedBy: fpr,
                amount: 800.00,
                description: 'Audio recording sessions',
                dateSubmitted: new Date() - 45,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            // Add prayer requests
            new PrayerRequest(
                project: project1,
                submittedBy: fpr,
                request: 'Please pray for our translation team as they work on difficult passages in the book of Revelation.',
                dateSubmitted: new Date() - 10
            ).save(failOnError: true)

            new PrayerRequest(
                project: project2,
                submittedBy: fpr,
                request: 'We need prayer for funding to continue into Year 3 of this project.',
                dateSubmitted: new Date() - 3
            ).save(failOnError: true)

            // Add impact stories
            new ImpactStory(
                project: project1,
                submittedBy: fpr,
                title: 'Village Elder Receives Audio Bible',
                story: 'Last week, we had the privilege of delivering the first audio recordings to a village elder who has been blind since childhood. He wept with joy as he heard the Scriptures in his own language for the first time. He said, "I have waited my whole life to hear God\'s Word. Now I can listen every day."',
                dateSubmitted: new Date() - 20
            ).save(failOnError: true)

            new ImpactStory(
                project: project2,
                submittedBy: fpr,
                title: 'Youth Group Starts Using Recordings',
                story: 'The local youth group has started using our audio recordings during their weekly meetings. Over 30 young people are now engaging with Scripture who previously had no access to Bibles in their heart language.',
                dateSubmitted: new Date() - 7
            ).save(failOnError: true)

            // =========================================
            // Projects for John (Asia)
            // =========================================
            cal.setTime(now)
            cal.add(Calendar.MONTH, -9)
            Date project3Start = cal.getTime()

            Project project3 = new Project(
                title: 'Thai Gospel of John Recording',
                organization: org3,
                fieldPartnerRep: john,
                startDate: project3Start
            ).save(failOnError: true)

            cal.setTime(project3Start)
            Date p3y1Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date p3y1End = cal.getTime()

            ProjectYear py3 = new ProjectYear(
                project: project3,
                yearNumber: 1,
                startDate: p3y1Start,
                endDate: p3y1End,
                totalFunding: 2200.00
            ).save(failOnError: true)

            new Expense(
                project: project3,
                projectYear: py3,
                submittedBy: john,
                amount: 650.00,
                description: 'Studio rental for recording sessions',
                dateSubmitted: new Date() - 60,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project3,
                projectYear: py3,
                submittedBy: john,
                amount: 320.00,
                description: 'Voice actor compensation',
                dateSubmitted: new Date() - 25,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project3,
                projectYear: py3,
                submittedBy: john,
                amount: 180.00,
                description: 'Audio editing software license',
                dateSubmitted: new Date() - 2,
                status: ExpenseStatus.PENDING
            ).save(failOnError: true)

            new PrayerRequest(
                project: project3,
                submittedBy: john,
                request: 'Please pray for clear pronunciation and authentic delivery as we record the Gospel of John.',
                dateSubmitted: new Date() - 5
            ).save(failOnError: true)

            new ImpactStory(
                project: project3,
                submittedBy: john,
                title: 'Taxi Driver Hears Scripture',
                story: 'A local taxi driver heard our test recording playing and asked for a copy. He now listens during his commute and has started sharing it with passengers. He told us, "This is changing how I see my work - every ride is an opportunity."',
                dateSubmitted: new Date() - 12
            ).save(failOnError: true)

            // =========================================
            // Projects for Sarah (Americas)
            // =========================================
            cal.setTime(now)
            cal.add(Calendar.MONTH, -4)
            Date project4Start = cal.getTime()

            Project project4 = new Project(
                title: 'Quechua Psalms Translation',
                organization: org4,
                fieldPartnerRep: sarah,
                startDate: project4Start
            ).save(failOnError: true)

            cal.setTime(project4Start)
            Date p4y1Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date p4y1End = cal.getTime()

            ProjectYear py4 = new ProjectYear(
                project: project4,
                yearNumber: 1,
                startDate: p4y1Start,
                endDate: p4y1End,
                totalFunding: 1800.00
            ).save(failOnError: true)

            new Expense(
                project: project4,
                projectYear: py4,
                submittedBy: sarah,
                amount: 275.00,
                description: 'Community meeting space rental',
                dateSubmitted: new Date() - 40,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project4,
                projectYear: py4,
                submittedBy: sarah,
                amount: 95.00,
                description: 'Transportation to mountain villages',
                dateSubmitted: new Date() - 8,
                status: ExpenseStatus.PENDING
            ).save(failOnError: true)

            new PrayerRequest(
                project: project4,
                submittedBy: sarah,
                request: 'We need wisdom as we translate poetic Hebrew into Quechua while preserving the beauty and meaning of the Psalms.',
                dateSubmitted: new Date() - 6
            ).save(failOnError: true)

            new ImpactStory(
                project: project4,
                submittedBy: sarah,
                title: 'Grandmother Finally Understands',
                story: 'An elderly grandmother in our village has attended church for 40 years but never understood the Spanish Bible readings. When she heard Psalm 23 in Quechua for the first time, tears streamed down her face. She said, "Now I know what the shepherd psalm means. God is MY shepherd!"',
                dateSubmitted: new Date() - 15
            ).save(failOnError: true)

            // Second project for Sarah
            cal.setTime(now)
            cal.add(Calendar.MONTH, -14)
            Date project5Start = cal.getTime()

            Project project5 = new Project(
                title: 'Guarani Audio New Testament',
                organization: org4,
                fieldPartnerRep: sarah,
                startDate: project5Start
            ).save(failOnError: true)

            cal.setTime(project5Start)
            Date p5y1Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date p5y1End = cal.getTime()

            ProjectYear py5y1 = new ProjectYear(
                project: project5,
                yearNumber: 1,
                startDate: p5y1Start,
                endDate: p5y1End,
                totalFunding: 2000.00
            ).save(failOnError: true)

            cal.add(Calendar.DAY_OF_MONTH, 1)
            Date p5y2Start = cal.getTime()
            cal.add(Calendar.YEAR, 1)
            cal.add(Calendar.DAY_OF_MONTH, -1)
            Date p5y2End = cal.getTime()

            ProjectYear py5y2 = new ProjectYear(
                project: project5,
                yearNumber: 2,
                startDate: p5y2Start,
                endDate: p5y2End,
                totalFunding: 2500.00
            ).save(failOnError: true)

            new Expense(
                project: project5,
                projectYear: py5y1,
                submittedBy: sarah,
                amount: 1850.00,
                description: 'Year 1 recording and production costs',
                dateSubmitted: new Date() - 180,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project5,
                projectYear: py5y2,
                submittedBy: sarah,
                amount: 450.00,
                description: 'Distribution materials and USB drives',
                dateSubmitted: new Date() - 30,
                status: ExpenseStatus.APPROVED
            ).save(failOnError: true)

            new Expense(
                project: project5,
                projectYear: py5y2,
                submittedBy: sarah,
                amount: 220.00,
                description: 'Community distribution events',
                dateSubmitted: new Date() - 3,
                status: ExpenseStatus.PENDING
            ).save(failOnError: true)

            println "Created 4 organizations"
            println "Created 5 projects with project years"
            println "Created sample expenses, prayer requests, and impact stories"
        }
    }
}
