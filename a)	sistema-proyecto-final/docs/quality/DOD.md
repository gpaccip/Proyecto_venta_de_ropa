# Definition of Done (DoD) — Compromiso Formal del Incremento (Scrum 2020)

Un ítem del Sprint Backlog se considera **DONE** únicamente cuando cumple al 100%:
1. Código implementado en rama efímera (`feature/` o `fix/`) respetando Clean Architecture + CQRS.
2. Pull Request revisado por al menos un par bajo protocolo **HRT** (Humildad, Respeto, Confianza) con cierre explícito `LGTM`.
3. Suite automatizada (pruebas unitarias + escenarios Gherkin) ejecutada en **GitHub Actions** con 100% de checks en verde (0 errores tolerados).
4. Verificado localmente en entorno **Docker** reproducible con MySQL 8.0.
5. Matriz de Trazabilidad (`docs/testing/traceability-matrix.md`) actualizada y sin defectos críticos abiertos.
