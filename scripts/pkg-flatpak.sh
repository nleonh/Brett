#!/bin/bash

# RUN THIS SCRIPT FROM THE PROJECT'S ROOT DIRECTORY WITHOUT ARGUMENTS

PKG_NAME="com.github.lakis01_Brett"

set -e
trap 'echo "Something went wrong. Exiting..."' ERR
echo "Let's create a FlatPak package!"

echo "Checking that your correctly started this script from the project root."
[ "$(basename "$PWD")" = "Brett" ]

mkdir -p tmp

echo "Checking whether FlatPak is installed. Version:"
flatpak --version

echo "Adding FlatPak remote."
flatpak remote-add --if-not-exists --user flathub https://flathub.org/repo/flathub.flatpakrepo

echo "Installing Sdk and Platform"
flatpak install --user flathub \
  org.freedesktop.Platform//26.08 \
  org.freedesktop.Sdk//26.08 \
  org.freedesktop.Sdk.Extension.rust-stable//26.08 --noninteractive

echo "Running cargo vendor"
cargo vendor --locked vendor > ./tmp/flatpak-cargo-config.toml

echo "Invoking flatpak-builder"
flatpak-builder --user --install --force-clean build-dir "./packaging/flatpak/$PKG_NAME.yml"

echo "Running"
flatpak run com.github.lakis01-Brett
