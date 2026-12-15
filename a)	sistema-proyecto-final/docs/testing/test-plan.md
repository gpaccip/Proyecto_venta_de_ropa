# Plan de Pruebas (Estándar IEEE 829 / Shift Left) — SYSELL Web

## 1. Objetivo y Enfoque
Verificar tempranamente (*Shift Left*) las reglas críticas de seguridad, inventario y ventas de Machi's mediante pruebas BDD (Gherkin) y TDD (unitarias/integración) ejecutadas automáticamente en cada Pull Request.

## 2. Alcance de Pruebas
- **Pruebas Funcionales:** Bloqueo exacto al 3.er fallo (`CP-06`), generación de SKU único (`CP-15`), emisión de ticket interno (`CP-44/76`).
- **Pruebas No Funcionales / Seguridad (OWASP API):** Prevención de *Price Tampering* (`CP-NF-14`) y control de concurrencia ACID con bloqueo pesimista (`CP-NF-08`).

## 3. Entorno y Criterios de Salida
- **Entorno:** Contenedor Docker (PHP 8.2 + MySQL 8.0) replicado en GitHub Actions.
- **Criterio de Aprobación:** 100% de escenarios Gherkin y tests automatizados en verde, 0 defectos `[Bloqueante] P0/P1` abiertos.
