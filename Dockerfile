FROM ubuntu:24.04

# Install build tools and dependencies
RUN apt-get update && \
    apt-get install -y \
        build-essential \
        cmake \
        git \
        libboost-all-dev \
        libdeal.ii-dev \
        libyaml-cpp-dev \
        dpkg-dev \
        file \
        vim \
        tree \
        lintian \
    && rm -rf /var/lib/apt/lists/*

# Copy source code into the image
WORKDIR /app

COPY CMakeLists.txt ./
COPY main.cpp ./
COPY cmake/ cmake/
COPY fem/ fem/
COPY filesystem/ filesystem/
COPY flatset/ flatset/
COPY yamlParser/ yamlParser/

# Directory for generated packages
RUN mkdir -p /output

# Automatically build and export packages
CMD ["/bin/bash", "-c", "set -e; cmake -S /app -B /tmp/build -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON; cmake --build /tmp/build -j2; cd /tmp/build; make package; cp *.tar.gz *.deb /output/"]