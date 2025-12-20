describe('Prueba tecnica en sistema OrangeHRM Demo - modulo login', () => {

    it('Login exitoso (Happy Path)', () => {
        cy.fixture("users").then((users) => {
            cy.visit('/')
            cy.get('input[name="username"]')
                .should('be.visible')
                .type(users.validUser.username)
            cy.get('input[name="password"]')
                .should('be.visible')
                .type(users.validUser.password)
            cy.get('button[type="submit"]').click()
            cy.url().should('include', '/dashboard')
            cy.get('header').should('be.visible')
        })
    })

    it('Login inválido (Case Error)', () => {
        cy.fixture("users").then((users) => {
            cy.visit('/')
            cy.get('input[name="username"]')
                .should('be.visible')
                .type(users.invalidUser.username)

            cy.get('input[name="password"]')
                .should('be.visible')
                .type(users.invalidUser.password)

            cy.get('button[type="submit"').click()

            cy.get('.oxd-alert-content')
                .should('be.visible')
                .and('contain', 'Invalid credentials')

            cy.url().should('not.include', '/dashboard')
        })
    })

    it('Logout exitoso', () => {
        cy.fixture("users").then((users) => {
            cy.visit('/')
            cy.get('input[name="username"]')
                .should('be.visible')
                .type(users.validUser.username)

            cy.get('input[name="password"]')
                .should('be.visible')
                .type(users.validUser.password)
            cy.get('button[type="submit"]').click()

            cy.url().should('include', '/dashboard')

            cy.get('.oxd-userdropdown-name').click()
            cy.contains('Logout').click()

            cy.url().should('include', '/auth/login')
     
            cy.visit('/dashboard')
            cy.url().should('include', '/auth/login')

        })
    })
})