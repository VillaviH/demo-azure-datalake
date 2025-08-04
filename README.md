# Demo Azure Data Lake con Terraform

Este demo crea una arquitectura básica de Azure Data Lake Gen2 usando Terraform y módulos. Ideal para clases demostrativas.

## Estructura
- `modules/resource_group`: Módulo para crear un grupo de recursos.
- `modules/data_lake`: Módulo para crear una cuenta de almacenamiento tipo Data Lake Gen2.
- `main.tf`: Archivo principal que usa los módulos.

## Requisitos
- [Terraform](https://www.terraform.io/downloads.html)
- Una suscripción de Azure
- Autenticación configurada (por ejemplo, usando `az login`)

## Autenticación en Azure
Antes de ejecutar Terraform, asegúrate de estar autenticado en Azure. Puedes hacerlo con la CLI de Azure:

```sh
az login
```

Esto abrirá una ventana en tu navegador para iniciar sesión con tu cuenta de Azure. Una vez autenticado, Terraform podrá crear los recursos en tu suscripción.

Si tienes varias suscripciones, puedes seleccionar una específica con:

```sh
az account set --subscription "<ID o nombre de la suscripción>"
```

## Pasos para ejecutar
1. Inicializa el proyecto:
   ```sh
   terraform init
   ```
2. Previsualiza los cambios:
   ```sh
   terraform plan
   ```
3. Aplica la infraestructura:
   ```sh
   terraform apply
   ```

## Diagrama de arquitectura

```mermaid
graph TD
    A[Terraform] --> B[Proveedor Azure]
    B --> C[Grupo de Recursos: demo-datalake-rg]
    C --> D[Storage Account: demodatalakeXXXXX]
    D --> E[Data Lake Gen2 habilitado]
```

## ¿Para qué sirve?
Esta arquitectura te permite almacenar archivos (CSV, JSON, Parquet, etc.) y procesarlos con servicios de Azure como Synapse, Databricks o Data Factory.

## Ejemplo: almacenar y procesar datos

1. **Almacenar datos**
   - Usa [Azure Storage Explorer](https://azure.microsoft.com/es-es/features/storage-explorer/) para conectarte a la cuenta de almacenamiento creada.
   - Sube archivos a un contenedor en el Data Lake (por ejemplo, un archivo CSV).

2. **Procesar datos**
   - Puedes usar Azure Synapse Analytics, Databricks o Data Factory para leer y procesar los archivos.
   - Ejemplo con Synapse (consulta SQL sobre un archivo CSV):
     ```sql
     SELECT *
     FROM OPENROWSET(
         BULK 'https://<nombre_storage>.dfs.core.windows.net/<contenedor>/archivo.csv',
         FORMAT = 'CSV'
     ) AS datos
     ```

3. **Mostrar resultados**
   - Los resultados pueden visualizarse en Synapse Studio, Databricks Notebook o exportarse a Power BI.

## Ejemplo de archivo CSV
Puedes usar este archivo de ejemplo para subirlo al Data Lake:

```csv
id,nombre,edad
1,Ana,23
2,Juan,31
3,Luisa,27
4,Carlos,35
```

## Mostrar datos en Azure Databricks

1. Sube el archivo `ejemplo.csv` al contenedor de tu Data Lake.
2. En un notebook de Databricks, usa el siguiente código para leer y mostrar el archivo:

```python
# Configura la ruta al archivo en Data Lake
data_path = "abfss://<contenedor>@<nombre_storage>.dfs.core.windows.net/ejemplo.csv"

# Lee el archivo CSV
df = spark.read.option("header", True).csv(data_path)

# Muestra los datos
df.show()
```

Reemplaza `<contenedor>` y `<nombre_storage>` por los valores reales de tu despliegue.

### Importante para Databricks Community Edition

Antes de leer el archivo, debes configurar la clave de acceso de tu storage:

1. Ve al portal de Azure, busca tu cuenta de almacenamiento y copia una de las claves de acceso.
2. En tu notebook de Databricks, ejecuta este código antes de leer el archivo:

```python
spark.conf.set(
  "fs.azure.account.key.<nombre_storage>.dfs.core.windows.net",
  "<tu_clave_de_acceso>"
)
```
Reemplaza `<nombre_storage>` por el nombre real de tu storage y `<tu_clave_de_acceso>` por la clave copiada.

Luego puedes ejecutar el código para leer y mostrar el archivo CSV.

## Procesar y visualizar datos en Azure Databricks

**¿Tiene costo?**
Sí, Azure Databricks es un servicio de pago. Puedes usar el nivel gratuito (Community Edition) para pruebas, pero en Azure se cobra por uso de clúster y almacenamiento.

**Pasos para procesar y visualizar el archivo CSV:**

1. Inicia un clúster en Databricks.
2. Crea un notebook en Databricks y usa el siguiente código:

```python
# Configura la ruta al archivo en Data Lake
data_path = "abfss://<contenedor>@<nombre_storage>.dfs.core.windows.net/ejemplo.csv"

# Lee el archivo CSV
df = spark.read.option("header", True).csv(data_path)

# Muestra los datos de forma legible
df.display()  # Si usas Databricks, esto muestra una tabla interactiva
# O usa df.show() para una tabla en consola
```

**Visualización:**
- `df.display()` muestra los datos en una tabla interactiva en el notebook de Databricks.
- Puedes filtrar, ordenar y exportar los datos desde la interfaz.
- También puedes graficar los datos directamente desde el notebook.

**Recomendación:**
- Para clases, usa un clúster pequeño y apágalo al terminar para evitar costos.
- Si solo quieres visualizar, puedes usar Databricks Community Edition (requiere registro, pero no cobra).

## Explicación rápida
- Se crea un grupo de recursos en Azure.
- Se crea una cuenta de almacenamiento con Data Lake Gen2 habilitado.
- Los nombres se parametrizan y se usa un sufijo aleatorio para evitar duplicados.

## Limpieza
Para eliminar los recursos creados:
```sh
terraform destroy
```

---
Este demo es solo para fines educativos. No olvides destruir los recursos para evitar costos innecesarios.
