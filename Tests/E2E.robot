*** Settings ***
Library         SeleniumLibrary
Resource        ../Resources/Keywords.robot
Resource        ../Data/Variables.robot

*** Test Cases ***
TC_001 E2E Compra
    Abrir Navegador
    Seleccionar Producto
    Verificar Producto En Pagina
    Agregar Al Carrito
    Ir Al Carrito
    Verificar Producto En Carrito
    Realizar Orden
    Llenar Formulario De Compra
    Confirmar Compra
    Verificar Compra Exitosa