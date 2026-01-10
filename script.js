// ===========================
// COMPROBADOR DE PALINDROMOS
// ===========================
// Paso 1: Solicitar la frase o palabra al usuario
const input= prompt("Ingrese una palabra o frase:");
// Paso 2: Limpiar el texto ingresado
const textoLimpio = input.replaceAll(" ","").toLowerCase();


// Paso 3: Invertir el texto limpio
// split("") --> Divide el string en un array de caracteres
// reverse() --> Invierte el orden de los caracteres



const textoInvertido= textoLimpio.split("").reverse().join("");

// Paso 4: Comprobar si el texto Limpio e invertido son iguales

if(textoLimpio==textoInvertido){
  console.log("ES UN PALINDROMO")
}else{
  console.log("NO ES UN PALINDROMO")
}