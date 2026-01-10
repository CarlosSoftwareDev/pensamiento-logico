# Estado inicial
piso_actual = 1
direccion = "subir"

# Diccionario de solicitudes {piso_origen: piso_destino}
solicitudes = {
    2: 10,  # Vos
    5: 1,   # Pedro
    8: 7,   # Juan
    3: 4    # Carla
}

# Lista para saber quién está dentro del ascensor (guardamos sus destinos)
pasajeros_dentro = []

# El ciclo continúa mientras haya gente esperando O gente dentro del ascensor
while solicitudes or pasajeros_dentro:
    
    print(f"\n--- Piso actual: {piso_actual} (Dirección: {direccion}) ---")

    # 1. Lógica para DEJAR personas (Descenso)
    if piso_actual in pasajeros_dentro:
        # Quitamos todas las instancias de este piso (por si varias personas bajan aquí)
        while piso_actual in pasajeros_dentro:
            pasajeros_dentro.remove(piso_actual)
        print(f"[PARAR Y DEJAR] Pasajero llegó a su destino.")

    # 2. Lógica para RECOGER personas (Ascenso)
    if piso_actual in solicitudes:
        destino_persona = solicitudes[piso_actual]
        
        # Determinamos hacia dónde va la persona
        direccion_persona = "subir" if destino_persona > piso_actual else "bajar"
        
        # REGLA DE OPTIMIZACIÓN: Solo recogemos si va en nuestra misma dirección
        if direccion_persona == direccion:
            pasajeros_dentro.append(destino_persona)
            del solicitudes[piso_actual] # Ya no está esperando en el piso
            print(f"[PARAR Y RECOGER] Pasajero sube. Destino: Piso {destino_persona}")
        else:
            print(f"[PASAR DE LARGO] Hay alguien esperando para {direccion_persona}, pero yo voy {direccion}.")

    # 3. Lógica de MOVIMIENTO
    if direccion == "subir":
        if piso_actual < 10:
            piso_actual += 1
        else:
            direccion = "bajar"
            piso_actual -= 1
    else: # direccion == "bajar"
        if piso_actual > 1:
            piso_actual -= 1
        else:
            direccion = "subir"
            piso_actual += 1

print("\n========================================")
print("¡TODOS HAN LLEGADO A SU DESTINO!")
print("========================================")