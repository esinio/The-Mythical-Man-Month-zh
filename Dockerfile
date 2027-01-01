FROM nginx:1.27-alpine

RUN rm -rf /etc/nginx/conf.d/* /usr/share/nginx/html/*

# 拷贝 deploy 目录下的 nginx 配置
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf

# 拷贝上游仓库编译出的 VitePress 产物（注意路径是 src/docs/.vitepress/dist/）
COPY src/docs/.vitepress/dist/ /usr/share/nginx/html/The-Mythical-Man-Month-zh/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
