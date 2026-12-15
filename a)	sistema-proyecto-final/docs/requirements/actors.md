# Actores del Sistema

| ID | Actor | Tipo | Descripción y Responsabilidades |
| :--- | :--- | :--- | :--- |
| ACT-01 | Administrador | Primario | Gestiona catálogos maestros cerrados, registra prendas y SKUs, desbloquea usuarios, anula ventas y consulta reportes multilocales. |
| ACT-02 | Vendedor (Caja POS) | Primario | Inicia sesión con credenciales propias, consulta stock entre locales y registra ventas en mostrador emitiendo ticket interno. |
| ACT-03 | Cliente Final | Secundario | Consulta el catálogo público web (sin login) y recibe el ticket interno de compra en mostrador. |
| ACT-04 | Motor MySQL 8.0 | Sistema Externo | Garantiza integridad referencial (3FN), transacciones ACID y bloqueos pesimistas `FOR UPDATE`. |
