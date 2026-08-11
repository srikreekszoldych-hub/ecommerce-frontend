# Stage 1: Build the React application
FROM node:14-alpine as build
WORKDIR /usr/src/app

# Declare the build argument so Railway can pass the backend URL
ARG REACT_APP_API_URL
# Set it as an environment variable for the build command
ENV REACT_APP_API_URL=$REACT_APP_API_URL

COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Serve the built static files using Nginx
FROM nginx:alpine
COPY --from=build /usr/src/app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]