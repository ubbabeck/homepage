# Build the website into build/site
build:
    make -j

# Clean build directory
clean:
    make clean

# Rebuild (clean + build)
rebuild: clean build

# Watch for changes and rebuild CSS in build/site
watch:
    tailwindcss -i ./input.css -o ./build/site/output.css --watch

# Serve the website on http://localhost:8000
serve:
    @echo "Serving website on http://localhost:8000"
    cd build/site && python3 -m http.server 8000

# Build and serve (dev workflow)
dev: build serve
