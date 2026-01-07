FROM debian:latest AS build-env

RUN apt-get update
RUN apt-get install -y curl git wget unzip xz-utils zip libglu1-mesa-dev clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++6
RUN apt-get clean

RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter

ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"

RUN flutter doctor -v
RUN flutter channel stable
RUN flutter upgrade

WORKDIR /app
COPY pubspec.* ./
RUN flutter pub get

COPY . .

RUN flutter config --enable-web
RUN flutter create . --platforms web
RUN flutter build web --release

FROM nginx:alpine

COPY --from=build-env /app/build/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
