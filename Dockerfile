FROM ubuntu:22.04

# Install dependencies, enable universe repo, and install nano and vim
RUN apt-get update && apt-get install -y software-properties-common && \
    add-apt-repository universe && \
    apt-get update && apt-get install -y \
    build-essential \
    cmake \
    ruby \
    ruby-dev \
    dos2unix \
    nano \
    vim \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy project files into the container
COPY . .

# Convert all .sh scripts to Unix format and make them executable
RUN find . -type f -name "*.sh" -exec dos2unix {} \; && \
    find . -type f -name "*.sh" -exec chmod +x {} \;

# Build the project (continue even if build fails)
RUN mkdir -p build && cd build && cmake .. && make -j$(nproc) || true

# Start a bash shell by default
CMD ["bash"]
