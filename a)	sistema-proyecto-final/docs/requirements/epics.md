# Épicas y Requerimientos del Proyecto — SYSELL Web

## EP-01: Autenticación y Seguridad de Accesos (Módulo M1)
- **RU-01:** El propietario requiere evitar accesos no autorizados bloqueando cuentas tras intentos fallidos repetitivos.
- **RF-06:** El sistema deberá bloquear automáticamente la cuenta del usuario exactamente al 3.er intento fallido consecutivo de inicio de sesión.
- **RNF-02:** El sistema deberá almacenar contraseñas con Bcrypt (cost >= 12) y retornar mensajes genéricos para prevenir enumeración de usuarios.

## EP-02: Gestión de Inventario Multilocal y Catálogos Cerrados (Módulo M2)
- **RU-02:** El administrador necesita registrar prendas sin duplicidad de texto libre y saber exactamente qué stock hay en Local 1 y Local 2.
- **RF-15 / RF-74:** El sistema deberá generar un SKU único `[CAT]-[MOD]-[COL]-[TAL]` empleando catálogos maestros cerrados y registrar el stock inicial asociado a `(variante_id, local_id)`.
- **RNF-12:** La arquitectura de datos deberá permitir incorporar nuevos locales sin modificar el código fuente.

## EP-03: Punto de Venta (POS) Atómico y Antifraude (Módulo M3)
- **RU-03:** Los vendedores deben registrar ventas rápidamente en caja garantizando que nunca se venda dos veces la última prenda ni se alteren precios.
- **RF-44 / RF-76:** El sistema deberá registrar ventas descontando stock de forma atómica y emitir un ticket digital interno con leyenda "Sin validez tributaria SUNAT".
- **RNF-08 / RNF-14:** El sistema deberá usar bloqueo pesimista `SELECT ... FOR UPDATE` devolviendo HTTP `409` ante stock agotado y calcular siempre subtotales/totales con `precio_venta` leído desde el servidor.
