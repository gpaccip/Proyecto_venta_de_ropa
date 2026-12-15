# Sistema de Gestión — Tienda de Ropa para Varón

Equipo de Desarrollo

Integrante / Rol Oficial / Responsabilidades Clave
Johan Anibal Mamani Catacora / Product Owner / Jefe de Proyecto (PM / PO)	Gestión del alcance, priorización del backlog, interlocución con Machi's y aprobación final (A).
Aron Rene Cachicatari Quito / Líder Técnico (Tech Lead) / Desarrollador Full-Stack	Clean Architecture + CQRS, API Laravel, React/TS, modelo MySQL 8.0, Code Review técnico (A / R) y DevOps Docker.
Luis Fernando Condori Caljaro / Analista Funcional / Diseñador UI/UX	Levantamiento de requisitos, modelado UML/DFD, prototipado responsive y experiencia POS.
Giorgini Disalvatore Pacci Perez / Analista QA (QA Lead) / Scrum Master	Ceremonias Scrum, remoción de impedimentos, suite IEEE 829, TDD/E2E y verificación estricta DoR/DoD.

Contexto del Proyecto
El presente informe documenta el proceso integral de ingeniería de software para la especificación, arquitectura y diseño de un sistema comercial orientado a la gestión de inventario y catálogo digital público para la tienda de indumentaria masculina Machi's (Tacna, Perú). Partiendo de un diagnóstico crítico del trabajo previo heredado de Análisis de Sistemas (v1.0).



Módulos Oficiales del Sistema 
M1 — Autenticación y Seguridad: Roles ADMINISTRADOR y VENDEDOR, autenticación dual Laravel Sanctum, bloqueo exacto al 3.er fallo consecutivo (RF-06) y reseteo de claves por Administrador (RF-73).
M2 — Gestión de Inventario: Prendas con galería HD (imagenes_producto), variantes SKU [CAT]-[MOD]-[COL]-[TAL], catálogos maestros cerrados (RF-74), stock multilocal, Kardex con ajustes/transferencias (RF-20), filtros combinables (RF-75) y alertas de reposición entre locales (RF-77).
M3 — Registro y Gestión de Ventas POS: Terminal POS con descuentos, pagos mixtos y vuelto, tickets digitales internos sin SUNAT (RF-76), anulación supervisada por Admin (RF-53) y operación offline en IndexedDB con sincronización por lotes.
M4 — Reportes y Análisis Estratégico: Reportes netos (excluyendo anuladas) por fecha, local, vendedor, categoría y marca, ranking Top 10 / baja rotación, comparativo multilocal y exportación PDF/Excel.
M5 — Catálogo Digital Web Público: Vitrina responsiva Mobile-first (RF-72) sin registro (RF-67), filtros por categoría/talla/color (RF-68), fotos HD (RF-69), stock físico por tienda (RF-70) y difusión por WhatsApp/OpenGraph (RF-71).
