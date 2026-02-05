FROM golang:1.20-alpine AS builder
WORKDIR /src
COPY . .
RUN go build -o /app/main main.go

FROM alpine:3.18
COPY --from=builder /app/main /app/main
EXPOSE 9898
CMD ["/app/main"]
