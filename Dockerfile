# Use the official Ubuntu base image
FROM ubuntu:latest

# Disable interactive prompts during package install
ENV DEBIAN_FRONTEND=noninteractive

# Update and install required packages
RUN apt-get update && \
    apt-get install -y neofetch curl && \
    apt-get clean

# Set the default command to run neofetch and start sshx.io
CMD bash -c "neofetch && curl -sSf https://sshx.io/get | sh -s run"
