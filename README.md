# AnimalPlus Backend 🐾

Marketplace comunitario de mascotas construido con una arquitectura moderna de microservicios.

## 🏛️ Arquitectura
El proyecto sigue una arquitectura de microservicios con un patrón de **API Gateway**. Cada servicio interno está diseñado siguiendo los principios de la **Arquitectura Hexagonal Simplificada** (Domain / Application / Infrastructure) para garantizar un código limpio, testeable y agnóstico al framework.

### Stack Tecnológico
* **Lenguaje:** Java 21
* **Framework:** Spring Boot 3.4.1 / Spring Cloud 2024.0.0
* **Base de Datos:** PostgreSQL 17 (Instancia Docker con segregación lógica de BDs)
* **Seguridad:** JJWT 0.12.6 (Autenticación descentralizada)
* **Herramientas:** MapStruct, Lombok, Maven, Docker Compose

### Microservicios
* **`api-gateway`** (`:8080`): Enrutador central y validación de tokens JWT.
* **`auth-service`** (`:8081`): Gestión de identidades, registro, login y generación de JWT.
* **`user-service`** (`:8082`): Gestión de perfiles de usuario.
* **`publication-service`** (`:8083`): Lógica del marketplace (publicaciones, filtros).
* **`media-service`** (`:8084`): Gestión de imágenes y multimedia.

## 🚀 Cómo empezar (Desarrollo Local)

### 1. Prerrequisitos
* Java 21 instalado (`java -version`)
* Docker y Docker Desktop corriendo
* IDE recomendado: IntelliJ IDEA o VSCode (con Extension Pack for Java)

### 2. Infraestructura Base
Levanta la instancia central de base de datos PostgreSQL. Esto ejecutará el script inicial que crea todas las bases de datos lógicas (`animalplus_auth`, `users`, etc.):
```bash
docker compose up -d
```

### 3. Ejecutar los Servicios
En un esquema de microservicios, el orden de arranque inicial es vital. 

1. **Auth Service (El Guardián):**
```bash
cd auth-service
mvn spring-boot:run
```
2. **API Gateway (El Recepcionista):**
```bash
cd api-gateway
mvn spring-boot:run
```
*(Puedes correr los demás servicios de la misma manera desde tu IDE o terminal según necesites trabajar en ellos).*

## 📜 Reglas Arquitectónicas Inquebrantables
* **Inyección de Dependencias:** Únicamente por constructor. Prohibido usar `@Autowired` en los atributos.
* **Modelos de Dominio:** Clases Java puras. Está estrictamente prohibido usar anotaciones de Spring (como `@Entity`) o Lombok dentro de la capa `domain/model`.
* **Commits:** El proyecto exige *Conventional Commits* (`feat:`, `fix:`, `chore:`, `docs:`, etc.).
