# Opulent Casting Bars para WoW 3.3.5a

[Read in English](README.md)

Port de **Opulent Casting Bars** a World of Warcraft 3.3.5a (WotLK, interfaz 30300, Lua 5.1), probado en Warmane.

Opulent Casting Bars reemplaza la barra de casteo del jugador por barras muy vistosas: cada escuela de magia tiene sus propias texturas, partículas y animaciones (fuego, escarcha, arcano, sombra, sagrado, naturaleza y muchas más).

## Créditos

Opulent Casting Bars fue creado para WoW retail por su autor original. Todo el arte, los temas y el código original son suyos. Este repositorio solo adapta el addon para que funcione en el cliente 3.3.5a.

## Qué cambia el port

- Las máscaras de textura de retail (`CreateMaskTexture` / `AddMaskTexture`) no existen en 3.3.5a. Se emulan cambiando el ancho de cada textura y sus coordenadas, lo que da el mismo revelado de izquierda a derecha. Algunas máscaras con forma (relleno de Arcane, vórtice de Void, ícono de Engrenages, línea de Water) muestran la textura completa.
- `C_Timer`, `C_Spell`, `SetColorTexture`, `SetShown`, `BackdropTemplate` y el panel de opciones de retail tienen alternativa para 3.3.5a.
- La información del casteo usa los valores de `UnitCastingInfo` / `UnitChannelInfo` de 3.3.5a. El ID del hechizo sale de `GetSpellLink` y la escuela se aprende del registro de combate.
- Trae la versión 3.3.5 de LibSharedMedia-3.0, para no reemplazar la que usan otros addons.

## Instalación

1. Copiá la carpeta `OpulentCastingBars` en `World of Warcraft\Interface\AddOns`.
2. Reiniciá el juego (o entrá con el personaje) y activá el addon en la lista de AddOns.

## Comandos

- `/ocb`: abre las opciones
- `/ocb test [escuela] [segundos]`: muestra un casteo de prueba, por ejemplo `/ocb test fire 5`
- `/ocb stop`: corta la prueba
- `/ocb lock` / `/ocb unlock`: bloquea o desbloquea la barra
- `/ocb schools`: lista las escuelas disponibles
- `/ocb help`: muestra la lista de comandos
