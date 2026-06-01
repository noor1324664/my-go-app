# Use Go 1.21 image as the build environment
FROM golang:1.21 as base

# Set the working directory inside the container to /app
WORKDIR /app

# Copy only the go.mod file into the container
COPY go.mod .

# Download all dependencies defined in go.mod
RUN go mod download

# Copy all project files from current directory into the container
COPY . .

# Build the Go application and create an executable file named "main"
RUN go build -o main .

# ---------------- Final Stage ----------------

# Use a minimal and secure base image (distroless image)
FROM gcr.io/distroless/base

# Copy the compiled binary from the build stage into the final image
COPY --from=base /app/main .

# Copy static files (HTML, CSS, JS, images) into the final image
COPY --from=base /app/static ./static

# Inform that the application will run on port 8080
EXPOSE 8080
