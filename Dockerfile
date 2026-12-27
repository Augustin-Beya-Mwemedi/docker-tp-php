FROM php:8.2-apache
LABEL org.opencontainers.image.title="tp-docker-php" \
      org.opencontainers.image.description="Application pédagogique PHP Apache"
ARG APP_VERSION=1.0.0
ENV APP_VERSION=${APP_VERSION}
WORKDIR /var/www/html
COPY index.php health.php info.php ./
RUN chown -R www-data:www-data /var/www/html
EXPOSE 80
HEALTHCHECK --interval=20s --timeout=3s --start-period=10s --retries=3 \
    CMD php -r '$ctx = stream_context_create(["http" => ["timeout" => 2]]); exit(@file_get_contents("http://127.0.0.1/health.php", false, $ctx) === false ? 1 : 0);'
