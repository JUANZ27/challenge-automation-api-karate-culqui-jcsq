# Reto técnico API - Restful Booker con Karate Framework

Proyecto de automatización API para el reto técnico solicitado.
Endpoint base:

```text
https://restful-booker.herokuapp.com
```

## Alcance automatizado

Se automatizan los endpoints requeridos en el documento del examen técnico:

- Auth - CreateToken
- Booking - GetBooking
- Booking - UpdateBooking

Se incluyen escenarios happy path y unhappy path.

## Tecnologías

- Java 11+
- Maven
- Karate Framework 1.4.1
- JUnit 5
- Cucumber HTML Reporting

## Estructura

```text
src/test/java/runners
  └── TestRunner.java
src/test/resources
  ├── karate-config.js
  ├── data
  │   ├── create-booking.json
  │   └── update-booking.json
  └── features
      ├── auth.feature
      └── booking.feature
```

## Ejecución

Ejecutar todos los escenarios:

```bash
mvn clean test
```

Ejecutar por tag:

```bash
mvn test -Dkarate.options="--tags @auth"
mvn test -Dkarate.options="--tags @booking"
mvn test -Dkarate.options="--tags @happy"
mvn test -Dkarate.options="--tags @unhappy"
```

## Reportes

Al finalizar la ejecución se generan reportes en:

```text
target/karate-reports/karate-summary.html
target/cucumber-html-reports/overview-features.html
```

## Consideraciones

Para que los escenarios de GetBooking y UpdateBooking sean estables, el proyecto crea un booking de prueba antes de consultar o actualizar. Esto evita depender de IDs existentes en el ambiente público.

