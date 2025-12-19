Feature: Autenticación y gestión de sesión de usuario en sistema OrangeHRM
# Happy Path
Scenario: Acceso exitoso con credenciales válidas
  Given el usuario se encuentra en la página de inicio de sesión
   When el usuario ingresa un nombre de usuario válido
    And ingresa una contraseña válida
    And presiona el botón de inicio de sesión
   Then el usuario es redirigido al dashboard del sistema
    And se muestra la información correspondiente a su cuenta
# Casos negativos
Scenario: Acceso denegado con credenciales inválidas
  Given el usuario se encuentra en la página de inicio de sesión
   When el usuario ingresa credenciales inválidas
    And presiona el botón de inicio de sesión
   Then se muestra un mensaje de error indicando credenciales inválidas
    And el usuario permanece en la pantalla de inicio de sesión
# Recuperación de contraseña
Scenario: Solicitud de restablecimiento de contraseña
  Given el usuario se encuentra en la página de inicio de sesión
   When el usuario selecciona la opción "Olvidé mi contraseña"
    And es redirigido a la página de recuperación de contraseña
    And ingresa un nombre de usuario válido
    And presiona el botón de restablecer contraseña
   Then el sistema muestra un mensaje de confirmación indicando que la solicitud fue enviada
Scenario: Solicitud de restablecimiento de contraseña de un usuario inexistente
  Given el usuario se encuentra en la página de inicio de sesión
   When el usuario selecciona la opción "Olvidé mi contraseña"
    And es redirigido a la página de recuperación de contraseña
    And ingresa un nombre de usuario inexistente
    And presiona el botón de restablecer contraseña
   Then el sistema muestra un mensaje genérico de confirmación de solicitud
    And no se revela si el usuario ingresado existe o no en el sistema
# Edge Case
Scenario: Ingreso de caracteres no permitidos en nombre de usuario y contraseña
  Given el usuario se encuentra en la página de inicio de sesión
   When el usuario ingresa credenciales con caracteres no permitidos
    And presiona el botón de inicio de sesión
   Then se muestra un mensaje de error indicando que las credenciales ingresadas no son válidas.
    And el usuario permanece en la pantalla de inicio de sesión
Scenario: Ingreso de inyección SQL en las credenciales
  Given el usuario se encuentra en la página de inicio de sesión
   When el usuario ingresa credenciales con inyección SQL
    And presiona el botón de inicio de sesión
   Then se muestra un mensaje de error indicando credenciales inválidas
    And el usuario permanece en la pantalla de inicio de sesión
#Sesiones
Scenario: Cierre de sesión exitoso
  Given el usuario se encuentra autenticado en el sistema
   When el usuario selecciona la opción de cerrar sesión
   Then el sistema cierra la sesión del usuario
    And el usuario es redirigido a la página de inicio de sesión
Scenario: Intento de acceso sin sesión activa
  Given el usuario ha cerrado sesión previamente
   When el usuario intenta acceder al sistema mediante el historial del navegador o regresando a la página anterior
   Then el sistema redirige al usuario a la página de inicio de sesión
    And no se muestra información correspondiente a su cuenta