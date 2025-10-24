# Use an official Ubuntu as a parent image
FROM ubuntu:22.04

# Set environment variables to avoid interactive prompts during the install process
ENV DEBIAN_FRONTEND=noninteractive

# Update the package repository and install Nginx and MySQL server
RUN apt-get update && apt-get install -y \
    nginx \
    mysql-server \
    && rm -rf /var/lib/apt/lists/*

# Configure the default website for Nginx
COPY ./index.html /var/www/html/index.html

# Expose ports for Nginx and MySQL
EXPOSE 80 3306

# Start Nginx and MySQL in the foreground
CMD service mysql start && service nginx start && tail -f /dev/null
