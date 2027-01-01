FROM nginx:1.27-alpine

# 清理默认配置
RUN rm -rf /etc/nginx/conf.d/* /usr/share/nginx/html/*

# 写入自定义 Nginx 配置
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 拷贝已构建的 dist 到匹配 base 的子目录
COPY dist/ /usr/share/nginx/html/The-Mythical-Man-Month-zh/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
