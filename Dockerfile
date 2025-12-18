FROM golang:1.21.0-alpine

RUN apk add --no-cache sqlite

WORKDIR /app

COPY . .

RUN go mod download
RUN go mod tidy

CMD ["go", "run", "."]
