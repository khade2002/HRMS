FROM nginx:stable-alpine

WORKDIR /usr/share/nginx/html

COPY dist/hrms/browser ./

COPY default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
