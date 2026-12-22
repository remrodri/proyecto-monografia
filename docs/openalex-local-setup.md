# Configuración local de OpenAlex

## Objetivo

Permitir consultas reproducibles sin escribir la clave en comandos, scripts, documentación o archivos versionados.

## Preparación

1. Regenerar la clave que fue compartida en la conversación.
2. Copiar `.env.example` como `.env` en la raíz del proyecto.
3. Escribir la clave nueva después de `OPENALEX_API_KEY=` sin espacios adicionales.
4. No compartir el archivo `.env` ni su contenido.

El archivo `.gitignore` excluye `.env` y sus variantes, mientras conserva `.env.example` como plantilla sin secretos.

## Ejemplo local

```text
OPENALEX_API_KEY=clave_nueva_aqui
```

El valor mostrado es únicamente un marcador. Nunca debe utilizarse como una clave real.

## Uso

Los scripts OpenAlex buscarán la clave en este orden:

1. parámetro temporal `ApiKey`, reservado para pruebas controladas;
2. archivo local `.env`;
3. variable de proceso `OPENALEX_API_KEY`.

El flujo normal del proyecto utilizará `.env`. Ningún informe debe copiar el valor de la clave.

## Comprobación de seguridad

Antes de guardar cambios o publicar el proyecto se verificará que:

- `.env` esté ignorado;
- `.env.example` no contenga valores;
- ninguna salida JSON o CSV contenga la clave;
- los comandos documentados no incluyan secretos.
