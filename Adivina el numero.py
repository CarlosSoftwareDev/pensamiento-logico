import random
numerosecreto = random.randint(1, 10)
intentos = 0

while True: 
    intentos += 1
    numero_usuario = int(input("Ingrese un número entre el 1 y el 10: "))

    if numero_usuario < 1 or numero_usuario > 10:
        print("Por favor, ingrese un número dentro del rango (1-10).")
        continue

    if numero_usuario == numerosecreto:
        print(f"Felicidades! adivinaste el número secreto en {intentos} intentos")
        break
    elif numero_usuario < numerosecreto:
        print("El número secreto es más **alto**. Intenta de nuevo.")
    else:
        print("El numero secreto es mas **bajo**. Intenta de nuevo.")
    

