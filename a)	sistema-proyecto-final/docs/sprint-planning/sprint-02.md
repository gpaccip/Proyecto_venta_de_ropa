# Sprint 02 — Terminal POS Atómica, Seguridad OWASP y CI/CD

- **Meta del Sprint (Sprint Goal):** Entregar el registro de ventas POS resistente a concurrencia y manipulación de precios con pipeline CI/CD estricto.
- **Duración:** 1 semana | **Capacidad del equipo:** 13 SP
- **Historias comprometidas:** HU-003 (13 SP).

## Sprint Backlog (Desglose de Tareas)
| Issue | HU | Tarea Técnica | Responsable | Estado |
| :---: | :---: | :--- | :--- | :---: |
| #6 | HU-003 | Implementar `RegistrarVentaHandler` con `SELECT ... FOR UPDATE` | Aron Cachicatari | Done |
| #7 | HU-003 | Ignorar precio del cliente y calcular total desde `productos.precio_venta` | Aron Cachicatari | Done |
| #8 | HU-003 | Diseñar vista de Ticket Interno con leyenda no tributaria SUNAT | Luis Condori | Done |
| #9 | HU-003 | Automatizar `ventas_pos.feature`, `CP-NF-08`, `CP-NF-14` y GitHub Actions | Giorgini Pacci | Done |
| #10 | HU-003 | Revisión de incremento (Sprint Review) y aceptación de cliente Machi's | Johan Mamani | Done |
