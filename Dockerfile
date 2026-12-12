FROM node:14-alpine AS build
WORKDIR /app
COPY . .
RUN npm install

FROM nginx:1.19
ADD https://example.com/site.conf /etc/nginx/conf.d/site.conf
COPY --from=build /app /usr/share/nginx/html
EXPOSE 22 80
