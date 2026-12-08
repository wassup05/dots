#!/usr/bin/env bash

awww img $HOME/.config/wallpapers/$(shuf -e $(ls ~/.config/wallpapers) -n 1)
