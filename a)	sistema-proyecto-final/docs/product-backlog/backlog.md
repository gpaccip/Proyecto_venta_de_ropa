# Product Backlog Priorizado 

# 1. Filtros de Calidad del Backlog: DoR y DoD

1.1. Definition of Ready (DoR)
Una Historia de Usuario puede ingresar a un Sprint Planning solo si satisface:

- Formato estándar "Como [rol], Quiero [acción], Para [beneficio]".
- Criterios de aceptación verificables (Dado / Cuando / Entonces).
- Sin dependencias circulares o bloqueantes asignadas a sprints posteriores.
- Desglose arquitectónico en Clean Architecture + CQRS y tablas reales de database/schema.sql.
- Mockup o contrato /api/v1/ definido y trazabilidad explícita hacia.

1.2. Definition of Done (DoD)
Una Historia de Usuario se considera Terminada (Done) únicamente cuando:

- El código cumple Clean Architecture (Capa de Dominio libre de dependencias externas).
- Criterios Gherkin y Casos de Prueba validados por QA.
- Pull Request revisado por el Tech Lead (Aron Cachicatari) con pipeline CI en verde.
- Migraciones/scripts SQL verificados en contenedor Docker MySQL 8.0 y aceptación del Product Owner.

# Título de la Historia de Usuario usados
- Autenticación y bloqueo al tercer Fallo.
- Registro de Prendas, Fotos HD y Stock Inicial
- Edición de Prendas, Precios y Filtro por Rango Tarifario
