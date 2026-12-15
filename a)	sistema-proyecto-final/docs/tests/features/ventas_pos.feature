Feature: Núcleo Comercial SYSELL Web — Seguridad, Inventario Multilocal y Ventas POS

  Scenario Outline: Bloqueo de cuenta exactamente al 3.er intento fallido (HU-001 / RF-06)
    Given que el usuario "vendedor1" está activo con <intentos_previos> fallos consecutivos
    When intenta iniciar sesión con una contraseña incorrecta
    Then el sistema responde con estado HTTP <codigo_http>
    And el estado de bloqueo del usuario es <bloqueado>

    Examples:
      | intentos_previos | codigo_http | bloqueado |
      | 0                | 401         | 0         |
      | 1                | 401         | 0         |
      | 2                | 423         | 1         |

  Scenario Outline: Registro de prenda con SKU único y stock por local (HU-002 / RF-15)
    Given que existen los catálogos maestros para "<cat>", "<mod>", "<col>" y "<tal>"
    When el administrador registra la prenda con stock <stock> en el Local <local_id>
    Then el sistema responde con estado HTTP <codigo_http>
    And el SKU generado es "<sku_esperado>"

    Examples:
      | cat | mod | col | tal | stock | local_id | codigo_http | sku_esperado    |
      | CAM | OXF | AZM | M   | 10    | 1        | 201         | CAM-OXF-AZM-M   |
      | CAM | OXF | AZM | M   | -5    | 1        | 400         | NINGUNO         |

  Scenario Outline: Venta POS atómica con precio de servidor y control de stock (HU-003 / RF-44, RNF-08, RNF-14)
    Given que la prenda "CAM-OXF-AZM-M" tiene precio oficial 120.00 y stock <stock_inicial> en Local 1
    When el vendedor registra una venta de <cantidad> unidad(es) enviando precio_cliente <precio_enviado>
    Then el sistema responde con estado HTTP <codigo_http>
    And el total cobrado registrado es <total_esperado>
    And el stock restante en Local 1 es <stock_final>

    Examples:
      | stock_inicial | cantidad | precio_enviado | codigo_http | total_esperado | stock_final |
      | 5             | 2        | 120.00         | 201         | 240.00         | 3           |
      | 5             | 1        | 0.01           | 201         | 120.00         | 4           |
      | 1             | 2        | 120.00         | 409         | 0.00           | 1           |
