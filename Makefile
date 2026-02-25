# Variables
GEN_DIR = internal/gen

.PHONY: gen-all gen-sqlc gen-proto

gen-all: gen-sqlc gen-proto

gen-sqlc:
	cd $(GEN_DIR) && sqlc generate -f sqlc.yaml

gen-proto:
	protoc --proto_path=$(GEN_DIR) \
	       --go_out=$(GEN_DIR) \
	       --go_opt=paths=source_relative \
	       --go-grpc_out=$(GEN_DIR) \
	       --go-grpc_opt=paths=source_relative \
	       proto/info.proto

#gen-sqlc:
#	C:\Users\Yan\Downloads\Compressed\sqlc_1.30.0_windows_amd64\sqlc.exe generate

#gen-proto:
#	C:\Users\Yan\Downloads\protoc-33.5-win64\bin\protoc.exe --go_out=. --go-grpc_out=. *.proto
