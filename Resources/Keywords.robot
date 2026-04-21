*** Settings ***
Library         SeleniumLibrary
Resource        ../Data/Variables.robot

*** Keywords ***
Abrir Navegador
    Open Browser                        ${URL}                              ${browser}

Seleccionar Producto
    Wait Until Page Contains Element    css=a[href='prod.html?idp_=6']
    Click Element                       css=a[href='prod.html?idp_=6']

Verificar Producto En Pagina
    Wait Until Page Contains            ${producto}
    Page Should Contain                 ${producto}

Agregar Al Carrito
    Click Element                       xpath=//a[@class='btn btn-success btn-lg']
    Handle Alert                        accept

Ir Al Carrito
    Click Element                       id=cartur

Verificar Producto En Carrito
    Wait Until Page Contains            ${producto}
    Page Should Contain                 ${producto}

Realizar Orden
    Click Element                       xpath=//button[text()='Place Order']
    Wait Until Element Is Visible       id=orderModal

Llenar Formulario De Compra
    Input Text                          id=name        ${nombre_compra}
    Input Text                          id=country     ${pais_compra}
    Input Text                          id=city        ${ciudad_compra}
    Input Text                          id=card        ${tarjeta_compra}
    Input Text                          id=month       ${mes_compra}
    Input Text                          id=year        ${anio_compra}

Confirmar Compra
    Click Button                        xpath=//button[text()='Purchase']

Verificar Compra Exitosa
    Wait Until Element Is Visible       xpath=//h2[contains(text(),'Thank you')]
    Page Should Contain                 Thank you for your purchase!
    Click Button                        xpath=//button[text()='OK']