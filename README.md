# info-service
A Go gRPC and RESTful service to handle news that should be displayed from a consumer client (frontend). 

```text
info-service/
├── config/
│   └─── config.json                  # $CONFIG_FILE
├── domain/
│       └── config.go                 # Para cargar el config.json
├── internal/    
|   ├── gen/                 
|   │   ├── db/                       # Capa de base de datos (sqlc generado)
|   │   │   ├── db.go                
|   │   │   ├── models.go
|   │   │   ├── querier.go            # Interfaz que agrupa las Queries
|   │   │   └── query.sql.go
|   |   └── proto/                    # Go Protocol Buffer Generated Code
|   │       ├── info.pb.go
|   │       └── info_grpc.pb.go
│   ├── repository/                   # Capa de repositorio que usa db
|   |   └── info_repository.go
│   ├── service/                      # Lógica de negocio (casos de uso)
│   │   └── info_service.go
│   ├── transport/                    # Capa de transporte (handlers de API)
│   |   ├── grpc/                     # Implementación del servidor gRPC
│   |   │   ├── server.go             # Estructura del servidor gRPC y registro
│   |   │   └── info_handler.go       # Implementación de los métodos de Info
│   |   └── http/                     # Handlers HTTP (Gin)
│   |       ├── server.go             # Configuración del servidor HTTP (Gin)
│   |       └── info_handler.go       # Handlers REST para información
│   ├── query.sql                     # Consultas SQL para sqlc
|   ├── schema.sql                    # Esquema de la base de datos
|   ├── sqlc.yaml                     # Configuración de sqlc
|   └── info.proto                    # Definiciones de API (Protocol Buffers)     
├── go.mod
├── main.go                           # Entrypoint
├── Dockerfile
└── Makefile                          # Para automatizar generación de código
```