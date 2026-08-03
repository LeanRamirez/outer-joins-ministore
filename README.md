# outer-joins-ministore

1-¿Por qué usaste LEFT JOIN para la Consulta 1 y no INNER JOIN? ¿Qué se perdería si usaras INNER JOIN?
  En la Consulta 1 usea LEFT JOIN y no INNER JOIN por que necesito analizar las coincidencias de la tabla izquierda con la tabla de la derecha y descartar los datos que no sirven y no coinciden de la tabla derecha.

¿Por qué usaste RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha en tu consulta?
En la Consulta 2 usamos RIGHT JOIN por que necesitamos los datos completos de la tabla derecha buscando las coincidencias con la tabla izquierda y descartando los datos que no coincidan

¿Qué representan los valores NULL en cada resultado? Explicá con un ejemplo concreto de los datos qué significa que venta_id sea NULL en la Consulta 1 y que producto_id de productos sea NULL en la Consulta 2.
Los valores NULL en cada resultados representan datos faltantes o ingresos corruptos, en la consulta 1 que venta_id sea NULL quiere decir que no existe venta para ese producto. En la consulta 2 que producto_id sea null quiere decir que es un ingreso de dato corrupto ya que no existe nombre de producto para ese id

¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio?

En un caso real de negocio usaría FULL OUTER JOIN cuando tenga un caso de estudio sobre clientes registrados pero que no tienen compras, usaría esos datos para ver como poder crearle la necesidad de compra o estudiar que tipo de campaña de marketing es la adecuada para implementar.
