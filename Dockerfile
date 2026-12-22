ARG UID=1000
ARG GID=${UID}

ARG PHP_VERSION=8.5.14
ARG COMPOSER_VERSION=2.11.4

#######
# PHP #
#######

FROM php:${PHP_VERSION}-fpm-trixie AS php

LABEL org.opencontainers.image.authors="ambroise@rezo-zero.com"

ARG UID
ARG GID
ARG COMPOSER_VERSION

ENV IR_GC_PROBABILITY=400
ENV IR_GC_TTL=604800
# 1 year
ENV IR_RESPONSE_TTL=31557600
ENV IR_USE_FILECHECKSUM=0
ENV IR_USE_PASSTHROUGH_CACHE=1
ENV IR_DRIVER="gd"
ENV IR_CACHE_PATH=/app/public/assets
ENV IR_IGNORE_PATH=/assets
ENV IR_DEFAULT_QUALITY=80
ENV IR_IMAGES_PATH=/app/public/images
ENV IR_JPEGOPTIM_PATH=/usr/bin/jpegoptim
ENV IR_PNGQUANT_PATH=/usr/bin/pngquant

SHELL ["/bin/bash", "-e", "-o", "pipefail", "-c"]

COPY --link docker/crontab.txt /crontab.txt

RUN <<EOF
apt-get --quiet update
# Packages - System
apt-get --quiet --yes --no-install-recommends --verbose-versions install \
    less \
    nginx \
    cron \
    pngquant \
    supervisor \
    jpegoptim
rm -rf /var/lib/apt/lists/*

# User
addgroup --gid ${GID} php
adduser --home /home/php --shell /bin/bash --uid ${UID} --gecos php --ingroup php --disabled-password php

# App
install --verbose --owner php --group php --mode 0755 --directory /app/public/images /app/public/assets

/usr/bin/crontab -u php /crontab.txt
chown -R php:php /app

# Php extensions
curl -sSLf  https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions \
    --output /usr/local/bin/install-php-extensions
chmod +x /usr/local/bin/install-php-extensions
# PHP 8.6 images ship no PEAR and pear.php.net serves an empty installer: take it from its GitHub mirror
if ! command -v pecl >/dev/null; then
    curl -sSLf https://raw.githubusercontent.com/pear/pearweb_phars/master/install-pear-nozlib.phar \
        --output /tmp/install-pear.phar
    php -n /tmp/install-pear.phar -d "$(php-config --prefix)/lib/php" -b "$(php-config --prefix)/bin"
    rm /tmp/install-pear.phar
fi
# ponytail: no imagick release builds on PHP 8.6 yet, use master until one does
install-php-extensions \
    @composer-${COMPOSER_VERSION} \
    exif \
    gd \
    $(php -r 'echo PHP_VERSION_ID >= 80600 ? "imagick/imagick@master" : "imagick";') \
    mbstring \
    opcache \
    zip

install --verbose --owner php --group php --mode 0755 --directory /var/lib/nginx --directory /var/log/nginx
chown -R php:php /var/log/nginx
EOF

COPY --link docker/etc/php/zz-docker.conf              /usr/local/etc/php-fpm.d/zz-docker.conf
COPY --link docker/etc/nginx/nginx.conf                /etc/nginx/nginx.conf
COPY --link docker/etc/nginx/mime.types                /etc/nginx/mime.types
COPY --link docker/etc/nginx/conf.d/_gzip.conf         /etc/nginx/conf.d/_gzip.conf
COPY --link docker/etc/nginx/conf.d/_security.conf     /etc/nginx/conf.d/_security.conf
COPY --link docker/etc/nginx/conf.d/default.conf       /etc/nginx/conf.d/default.conf
COPY --link docker/etc/supervisor/supervisord.conf     /etc/supervisor/supervisord.conf
COPY --link docker/etc/supervisor/conf.d/services.conf /etc/supervisor/conf.d/services.conf
COPY --link --chmod=755 docker/docker-php-entrypoint   /usr/local/bin/docker-php-entrypoint

WORKDIR /app


##################
# PHP Production #
##################

FROM php AS php-prod

ARG UID
ARG GID

ENV IR_DEBUG=0

RUN ln -sf ${PHP_INI_DIR}/php.ini-production ${PHP_INI_DIR}/php.ini
COPY --link docker/etc/php/conf.d/strict.ini ${PHP_INI_DIR}/conf.d/zz-strict.ini
COPY --link docker/etc/php/conf.d/php.prod.ini ${PHP_INI_DIR}/conf.d/zz-app.ini

# Composer
COPY --link --chown=${UID}:${GID} composer.* ./

RUN composer install --no-cache --prefer-dist --no-dev --no-autoloader --no-scripts --no-progress

COPY --link --chown=${UID}:${GID} . .

RUN composer dump-autoload --classmap-authoritative --no-dev

# Declare volumes with the correct user
USER php

VOLUME /app/public/images \
       /app/public/assets

USER root

CMD [ "supervisord", "-n",  "-u", "root", "-c", "/etc/supervisor/supervisord.conf" ]

EXPOSE 80

###########
# PHP Dev #
###########

FROM php AS php-dev

ENV IR_DEBUG=1

RUN ln -sf ${PHP_INI_DIR}/php.ini-development ${PHP_INI_DIR}/php.ini
COPY --link docker/etc/php/conf.d/strict.ini ${PHP_INI_DIR}/conf.d/zz-strict.ini

# Declare volumes with the correct user
USER php

VOLUME /app

USER root

CMD [ "supervisord", "-n",  "-u", "root", "-c", "/etc/supervisor/supervisord.conf" ]

EXPOSE 80


##############
# FrankenPHP #
##############

FROM dunglas/frankenphp:php${PHP_VERSION}-trixie AS frankenphp

LABEL org.opencontainers.image.authors="ambroise@rezo-zero.com"

ARG UID
ARG GID
ARG COMPOSER_VERSION

ENV SERVER_NAME=":80"
ENV FRANKENPHP_CONFIG="worker /app/public/index.php"
ENV IR_GC_PROBABILITY=400
ENV IR_GC_TTL=604800
# 1 year
ENV IR_RESPONSE_TTL=31557600
ENV IR_USE_FILECHECKSUM=0
ENV IR_USE_PASSTHROUGH_CACHE=1
ENV IR_DRIVER="gd"
ENV IR_CACHE_PATH=/app/public/assets
ENV IR_IGNORE_PATH=/assets
ENV IR_DEFAULT_QUALITY=80
ENV IR_IMAGES_PATH=/app/public/images
ENV IR_JPEGOPTIM_PATH=/usr/bin/jpegoptim
ENV IR_PNGQUANT_PATH=/usr/bin/pngquant

SHELL ["/bin/bash", "-e", "-o", "pipefail", "-c"]

RUN <<EOF
apt-get --quiet update
# Packages - System
apt-get --quiet --yes --no-install-recommends --verbose-versions install \
    less \
    pngquant \
    jpegoptim
rm -rf /var/lib/apt/lists/*

# User
addgroup --gid ${GID} php
adduser --home /home/php --shell /bin/bash --uid ${UID} --gecos php --ingroup php --disabled-password php

# App
install --verbose --owner php --group php --mode 0755 --directory /app/public/images /app/public/assets
chown -R php:php /app

# Php extensions
curl -sSLf  https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions \
    --output /usr/local/bin/install-php-extensions
chmod +x /usr/local/bin/install-php-extensions
# PHP 8.6 images ship no PEAR and pear.php.net serves an empty installer: take it from its GitHub mirror
if ! command -v pecl >/dev/null; then
    curl -sSLf https://raw.githubusercontent.com/pear/pearweb_phars/master/install-pear-nozlib.phar \
        --output /tmp/install-pear.phar
    php -n /tmp/install-pear.phar -d "$(php-config --prefix)/lib/php" -b "$(php-config --prefix)/bin"
    rm /tmp/install-pear.phar
fi
# ponytail: no imagick release builds on PHP 8.6 yet, use master until one does
install-php-extensions \
    @composer-${COMPOSER_VERSION} \
    exif \
    gd \
    $(php -r 'echo PHP_VERSION_ID >= 80600 ? "imagick/imagick@master" : "imagick";') \
    mbstring \
    opcache \
    zip

setcap CAP_NET_BIND_SERVICE=+eip /usr/local/bin/frankenphp

chown --recursive ${UID}:${GID} /data/caddy /config/caddy
EOF

WORKDIR /app

#######################
# Php - franken - Dev #
#######################

FROM frankenphp AS frankenphp-dev

ENV IR_DEBUG=1
ENV XDEBUG_MODE=off

COPY --link docker/etc/php/conf.d/strict.ini ${PHP_INI_DIR}/conf.d/zz-strict.ini
COPY --link docker/etc/caddy/Caddyfile.dev /etc/frankenphp/Caddyfile

RUN mv "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

USER php

VOLUME /app

#########################
# Php - franken - Build #
#########################

# Everything the production image runs, gathered in /rootfs: no compiler, package manager, composer nor shell
FROM frankenphp AS frankenphp-build

COPY --link composer.* ./

RUN composer install --no-cache --prefer-dist --no-dev --no-autoloader --no-scripts --no-progress

COPY --link . .

# Overwrite default entrypoint with worker.php
COPY --link ./public/worker.php /app/public/index.php

RUN composer dump-autoload --classmap-authoritative --no-dev

RUN <<EOF
lib_dir=$(dirname "$(realpath "$(ldconfig -p | grep -m1 -oP 'libc\.so\.6 .*=> \K\S+')")")
# Loaded at runtime with dlopen(), so ldd does not see them: ImageMagick coders and libheif plugins
dirs=(/usr/local/lib/php/extensions /usr/local/etc/php /etc/ImageMagick-7 "$lib_dir"/ImageMagick-* "$lib_dir"/libheif)
bins=(/usr/local/bin/frankenphp /usr/bin/jpegoptim /usr/bin/pngquant)

mkdir -p /rootfs/usr/lib /rootfs/usr/local/bin /rootfs/usr/bin
cp --preserve=all /usr/local/bin/frankenphp /rootfs/usr/local/bin/
cp --preserve=all /usr/bin/jpegoptim /usr/bin/pngquant /rootfs/usr/bin/
for dir in "${dirs[@]}"; do
    mkdir -p "/rootfs$(dirname "$dir")"
    cp -a "$dir" "/rootfs$dir"
done
cp "$PHP_INI_DIR/php.ini-production" "/rootfs$PHP_INI_DIR/php.ini"

# Shared libraries of every binary and module, flattened into /usr/lib like the FrankenPHP hardening docs
find "${bins[@]}" "${dirs[@]}" -type f -name '*.so*' -o -type f -perm -u+x \
    | xargs -r ldd 2>/dev/null \
    | grep -oP '=> \K/\S+' \
    | sort -u \
    | xargs -r cp -n -L --target-directory=/rootfs/usr/lib
EOF

########################
# Php - franken - Prod #
########################

# Debian 13 like the builder: copied libraries must match its glibc
FROM gcr.io/distroless/base-debian13 AS frankenphp-prod

LABEL org.opencontainers.image.authors="ambroise@rezo-zero.com"

ARG UID
ARG GID

ENV SERVER_NAME=":80"
ENV FRANKENPHP_CONFIG="worker /app/public/index.php"
ENV XDG_CONFIG_HOME=/config
ENV XDG_DATA_HOME=/data
ENV GODEBUG=cgocheck=0
ENV IR_DEBUG=0
ENV IR_GC_PROBABILITY=400
ENV IR_GC_TTL=604800
# 1 year
ENV IR_RESPONSE_TTL=31557600
ENV IR_USE_FILECHECKSUM=0
ENV IR_USE_PASSTHROUGH_CACHE=1
ENV IR_DRIVER="gd"
ENV IR_CACHE_PATH=/app/public/assets
ENV IR_IGNORE_PATH=/assets
ENV IR_DEFAULT_QUALITY=80
ENV IR_IMAGES_PATH=/app/public/images
ENV IR_JPEGOPTIM_PATH=/usr/bin/jpegoptim
ENV IR_PNGQUANT_PATH=/usr/bin/pngquant

COPY --link --from=frankenphp-build /rootfs /
COPY --link docker/etc/php/conf.d/strict.ini /usr/local/etc/php/conf.d/zz-strict.ini
COPY --link docker/etc/php/conf.d/php.prod.ini /usr/local/etc/php/conf.d/zz-app.ini
COPY --link docker/etc/caddy/Caddyfile.prod /etc/frankenphp/Caddyfile

# Caddy state and cache folders are the only writable paths: the code stays owned by root
COPY --link --from=frankenphp-build --chown=${UID}:${GID} /data /data
COPY --link --from=frankenphp-build --chown=${UID}:${GID} /config /config
COPY --link --from=frankenphp-build --chown=0:0 /app /app
COPY --link --from=frankenphp-build --chown=${UID}:${GID} /app/public/images /app/public/images
COPY --link --from=frankenphp-build --chown=${UID}:${GID} /app/public/assets /app/public/assets

USER ${UID}:${GID}

WORKDIR /app

VOLUME /app/public/images \
       /app/public/assets

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/frankenphp", "run", "--config", "/etc/frankenphp/Caddyfile"]
