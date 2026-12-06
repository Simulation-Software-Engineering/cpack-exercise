From ubuntu:24.04

# Install a few dependencies
RUN apt-get -qq update && \
    apt-get -qq -y install \
        build-essential \
        cmake \
        git \
        libboost-all-dev \
        wget \
        libdeal.ii-dev \
        vim \
        tree \
        lintian \
        unzip && \
    rm -rf /var/lib/apt/lists/*

    # Get, unpack, build, and install yaml-cpp        

# Build and install yaml-cpp 0.6.3
RUN mkdir -p /software && \
    cd /software && \
    wget https://github.com/jbeder/yaml-cpp/archive/refs/tags/yaml-cpp-0.6.3.zip && \
    unzip yaml-cpp-0.6.3.zip && \
    cd yaml-cpp-yaml-cpp-0.6.3 && \
    mkdir build && \
    cd build && \
    cmake -DYAML_BUILD_SHARED_LIBS=ON .. && \
    make -j"$(nproc)" && \
    make install

# This is some strange Docker feature. Normally, you don't need to add /usr/local to these
ENV LIBRARY_PATH $LIBRARY_PATH:/usr/local/lib/
ENV LD_LIBRARY_PATH $LD_LIBRARY_PATH:/usr/local/lib/
ENV PATH $PATH:/usr/local/bin/

# Set working directory
WORKDIR /src

# Copy automatic packaging script into the image
COPY build-and-package.sh /usr/local/bin/build-and-package.sh

# Make script executable
RUN chmod +x /usr/local/bin/build-and-package.sh

# Automatically build and package when container starts
ENTRYPOINT ["/usr/local/bin/build-and-package.sh"]
