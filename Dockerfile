# Use lightweight Nginx alpine image
FROM nginx:alpine

# Set working directory inside container
WORKDIR /usr/share/nginx/html

# Clear existing static assets in Nginx web root
RUN rm -rf ./*

# Copy project files into container
COPY . /usr/share/nginx/html

# Expose HTTP port
EXPOSE 80

# Run Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
