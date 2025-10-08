# Use an official Nginx image as the base image
FROM nginx:latest

# Remove the default Nginx configuration
RUN rm -rf /usr/share/nginx/html/*

# Copy your custom HTML content (optional)
# You can replace this with your own website files
COPY ./html /usr/share/nginx/html/
# If you don't have a local 'html' folder, adjust the path accordingly.

# Expose port 80
EXPOSE 80

# Nginx starts automatically
CMD ["nginx", "-g", "daemon off;"]
