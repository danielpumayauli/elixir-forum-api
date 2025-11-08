# Forum API

API REST desarrollada con **Elixir** y **Phoenix Framework**, que implementa una arquitectura modular para gestionar usuarios, publicaciones y comentarios.


## Tecnologías principales

- **Elixir** 1.17+
- **Phoenix** 1.7+
- **Ecto** (ORM para bases de datos)
- **SQLite** (base de datos relacional)
- **Jason** (serialización JSON)

## Estructura del proyecto
```text
lib/
├── forum/ # Contexto principal (lógica de negocio)
│ ├── accounts/ # Módulo de usuarios
│ ├── posts/ # Módulo de publicaciones
│ └── comments/ # Módulo de comentarios
└── forum_web/ # Capa web (controladores, vistas, router)
├── controllers/
├── templates/
└── router.ex
```


---

## Diagrama de relaciones

```text
┌──────────────┐         ┌──────────────┐         ┌──────────────┐
│    User      │ 1     n │    Post      │ 1     n │   Comment    │
│──────────────│---------│──────────────│---------│──────────────│
│ id           │         │ id           │         │ id           │
│ username     │         │ title        │         │ body         │
│ email        │         │ body         │         │ post_id      │
│              │         │ user_id      │         │ user_id      │
└──────────────┘         └──────────────┘         └──────────────┘
         ▲                                              │
         └──────────────────────────────────────────────┘
              (Un usuario puede comentar varios posts)
```

## Configuración y ejecución

### 1. Instalar dependencias
```bash
mix deps.get
```

### 2. Crear y migrar la base de datos
```bash
mix ecto.create
mix ecto.migrate
```

### 3. Ejecutar el servidor
```bash
mix phx.server
```

### 4. Endpoints principales
| Método | Ruta                         | Descripción                    |
| ------ | -------------------------    | ------------------------------ |
| GET    | `/api/users`                 | Lista todos los usuarios       |
| GET    | `/api/users/{user_id}`       | Ver usuario                    |
| DELETE | `/api/users/{user_id}`       | Eliminar usuario               |
| UPDATE | `/api/users/{user_id}`       | Actualizar usuario             |
| POST   | `/api/users`                 | Crea un nuevo usuario          |
| GET    | `/api/posts`                 | Lista todas las publicaciones  |
| GET    | `/api/posts/{post_id}`       | Ver publicación                |
| DELETE | `/api/posts/{post_id}`       | Eliminar publicación           |
| UPDATE | `/api/posts/{post_id}`       | Actualizar publicación         |
| POST   | `/api/posts`                 | Crea una nueva publicación     |
| GET    | `/api/comments`              | Lista todos los comentarios    |
| GET    | `/api/comments/{comment_id}` | Ver comentario                 |
| DELETE | `/api/comments/{comment_id}` | Eliminar comentario            |
| UPDATE | `/api/comments/{comment_id}` | Actualizar comentario          |
| POST   | `/api/comments`              | Agrega un comentario a un post |

### 5. Estructura de datos de ejemplo

- Users
```json
{
  "username": "daniel",
  "email": "daniel@example.com"
}
```

- Posts
```json
{
  "title": "Primer Post",
  "body": "Contenido del post",
  "user_id": 1
}
```

- Comments
```json
{
  "body": "Buen aporte!",
  "post_id": 10,
  "user_id": 1
}
```
## Sugerencias para escalar en producción

El proyecto actualmente está diseñado con una arquitectura modular y ligera para desarrollo.  
Para llevarlo a un entorno de **producción escalable**, se recomiendan las siguientes mejoras:

### Base de datos
- **Migrar de SQLite a PostgreSQL** o MySQL para entornos productivos (mayor concurrencia, replicación y soporte en la nube).
- Implementar **índices** en columnas clave (`user_id`, `post_id`) para optimizar consultas.
- Agregar **constraints y más validaciones** de integridad referencial entre entidades y DTO.

### Infraestructura
- Desplegar en **Docker** o **Kubernetes** para mejorar portabilidad y escalabilidad.
- Configurar un **balanceador de carga** (por ejemplo, NGINX o AWS ALB) para distribuir el tráfico.
- Habilitar **CDN** y caching para contenido estático si fuera necesario.

### Seguridad
- Añadir **autenticación y autorización** mediante **JWT** o **Guardian**.
- Proteger rutas sensibles con **pipelines autenticadas** y encriptar información sensible.
- Aplicar **rate limiting** para evitar abuso de endpoints públicos.

### Observabilidad y monitoreo
- Exponer métricas con **Telemetry** y **Prometheus**.
- Configurar alertas en tiempo real sobre errores o tiempos de respuesta elevados.

### Pruebas y CI/CD
- Implementar **GitHub Actions**, **GitLab CI** o **Jenkins** para automatizar:
  - Ejecución de tests
  - Deploy automatizado a staging/prod
- Agregar **tests de integración** y **pruebas de carga**.

### Despliegue en la nube
- Desplegar el proyecto en servicios como:
  - **AWS ECS/Fargate**, **GCP Cloud Run** para mayor control. O **Fly.io**
- Usar **S3 o Cloud Storage** para almacenar archivos de usuario o posts (imágenes, documentos).
- Configurar **variables de entorno seguras** con **Vault** o el gestor de secretos del servicio cloud.

---
## Autor

Daniel Pumayauli
<br>
Backend Engineer — Elixir, Python, Java, NodeJS, AWS


## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix
