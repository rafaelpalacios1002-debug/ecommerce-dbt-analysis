# 🔧 Proyecto dbt: Analytics de Ventas E-commerce

Proyecto de portafolio que aplica **dbt (data build tool)** para transformar datos crudos de una tienda online en modelos analíticos limpios, testeados y documentados. Corre 100% local sobre **DuckDB** — no requiere ninguna cuenta en la nube ni credenciales.

## 🧱 Arquitectura del proyecto

```
seeds (CSV crudos)
      │
      ▼
staging (limpieza, renombrado — vistas)
      │
      ▼
marts (lógica de negocio — tablas)
```

- **seeds/** — 5 archivos CSV que simulan datos crudos de un sistema de ventas (clientes, productos, categorías, pedidos, líneas de pedido)
- **models/staging/** — una vista 1:1 por cada fuente, con nombres de columna estandarizados
- **models/marts/** — modelos de negocio: dimensiones (`dim_customers`, `dim_products`), tabla de hechos (`fct_orders`) y un agregado mensual (`monthly_revenue`)

## 📁 Modelos incluidos

| Modelo | Capa | Descripción |
|---|---|---|
| `stg_customers`, `stg_products`, `stg_categories`, `stg_orders`, `stg_order_items` | staging | Limpieza y tipado de cada fuente |
| `dim_customers` | marts | Cliente + total de pedidos + lifetime value |
| `dim_products` | marts | Producto + categoría + unidades y revenue vendidos |
| `fct_orders` | marts | Un pedido por fila, con totales agregados desde sus líneas |
| `monthly_revenue` | marts | Ingresos mensuales con acumulado (running total) sobre pedidos completados |

## ✅ Calidad de datos

38 tests automatizados sobre los modelos, incluyendo:
- `unique` y `not_null` en todas las llaves primarias
- `relationships` (integridad referencial) entre staging y entre marts
- `accepted_values` para validar el campo `status` de los pedidos

Ejecutar `dbt build` corre seeds + modelos + tests en un solo paso. Este proyecto pasa **52/52** sin errores ni advertencias.

## ▶️ Cómo ejecutarlo

Requiere Python 3.9+.

```bash
pip install dbt-core dbt-duckdb

# copiar el perfil de ejemplo a la ubicación que dbt espera
mkdir -p ~/.dbt
cp profiles.yml.example ~/.dbt/profiles.yml

# cargar los seeds, correr los modelos y ejecutar los tests
dbt build

# generar y ver el linaje interactivo
dbt docs generate
dbt docs serve
```

`dbt docs serve` abre un sitio local con el grafo de dependencias (DAG) completo, descripciones de cada modelo y columna, y los resultados de los tests.

## 🛠️ Habilidades demostradas

- Modelado en capas (staging → marts), el estándar de la industria
- Tests de calidad de datos declarativos (`not_null`, `unique`, `relationships`, `accepted_values`)
- Uso de `ref()` para construir un DAG de dependencias explícito y documentado
- Configuración de materializaciones por carpeta (`view` en staging, `table` en marts)
- Window functions dentro de un modelo dbt (`sum() over()` para el acumulado mensual)
- Documentación automática del proyecto (`dbt docs`)

---

*Datos sintéticos generados para fines demostrativos — no representan una empresa real.*
