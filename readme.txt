================================================================================
  PRUEBAS DE API REST - PETSTORE
  Herramienta: Karate DSL 1.4.1 + JUnit 5 + Maven
================================================================================

DESCRIPCION
-----------
Suite de pruebas automatizadas para la API pública de PetStore
(https://petstore.swagger.io/v2). Cubre el flujo completo de gestión
de mascotas: creación, consulta por ID, actualización y consulta por estado.

ESCENARIOS CUBIERTOS
--------------------
  1. Añadir una mascota          → POST   /pet
  2. Consultar mascota por ID    → GET    /pet/{id}
  3. Actualizar nombre y estado  → PUT    /pet
  4. Consultar por estado "sold" → GET    /pet/findByStatus?status=sold

REQUISITOS PREVIOS
------------------
  - Java 17 o superior instalado
      Verificar: java -version
  - Apache Maven 3.6 o superior instalado
      Verificar: mvn -version
  - Conexión a internet activa (la API es remota)
  - No se requiere instalar ningún servidor ni base de datos local

ESTRUCTURA DEL PROYECTO
------------------------
  pom.xml                                        → Configuración Maven y dependencias
  readme.txt                                     → Este archivo
  conclusiones.txt                               → Hallazgos del ejercicio
  src/
  └── test/
      └── java/
          └── petstore/
              ├── PetStoreRunner.java            → Clase ejecutora (JUnit 5)
              └── pets/
                  └── pets.feature               → Escenarios de prueba (Gherkin)

INSTRUCCIONES DE EJECUCION
--------------------------
Paso 1 — Clonar o descargar el repositorio:
  git clone <URL_DEL_REPOSITORIO>
  cd pruebatecnicav2

Paso 2 — Compilar el proyecto y descargar dependencias:
  mvn clean compile

Paso 3 — Ejecutar los tests:
  mvn test

Paso 4 — Ver el reporte HTML:
  Abrir en el navegador el archivo:
  target/karate-reports/karate-summary.html

  En Windows se puede abrir directamente desde consola:
  start target\karate-reports\karate-summary.html

RESULTADO ESPERADO
------------------
  - 4 scenarios ejecutados
  - 4 scenarios passed
  - 0 scenarios failed
  - Reporte generado en: target/karate-reports/karate-summary.html

NOTAS IMPORTANTES
-----------------
  * La API https://petstore.swagger.io/v2 es pública y compartida.
    Ocasionalmente puede tener tiempos de respuesta elevados o datos
    inconsistentes de otros usuarios. Si algún test falla por timeout,
    volver a ejecutar con: mvn test

  * El ID de mascota utilizado (8574321) es un valor fijo elegido para
    minimizar colisiones con otros usuarios de la misma API.

  * Los reportes en target/ no se incluyen en el repositorio (.gitignore).
    Deben generarse localmente ejecutando: mvn test

DEPENDENCIAS PRINCIPALES (pom.xml)
------------------------------------
  - com.intuit.karate:karate-junit5:1.4.1
  - org.junit.jupiter:junit-jupiter:5.10.1
  - maven-surefire-plugin:3.2.5

================================================================================
