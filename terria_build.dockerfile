FROM node:14

LABEL Description="TerriaJS dockerized for the Marine Institute's Ireland's Marine Institute Applications"

# ------------
# Nodejs, Gdal
# ------------

RUN apt-get update && apt-get install -y git gdal-bin
RUN apt-get update && apt-get install -y git nodejs
RUN apt-get update && apt install -y software-properties-common

# ---------------------
# TerriaJS installation
# ---------------------

RUN npm install -g gulp
RUN mkdir -p /usr/local/app/
WORKDIR /usr/local/app/

# ----------------------------------------
# Use the original TerriaMap branch
# ----------------------------------------

RUN git clone https://github.com/IrishMarineInstitute/TerriaMap /usr/local/app/mi_version
RUN git clone https://github.com/TerriaJS/TerriaMap /usr/local/app/TerriaMap

WORKDIR /usr/local/app/TerriaMap

# ----------------------------------------
# Customization for Marine Institute
# ----------------------------------------

COPY ./mi_version/reactjs_copy_in/Text.tsx /usr/local/app/TerriaMap/node_modules/terriajs/lib/Styled/Text.tsx
COPY ./mi_version/reactjs_copy_in/translation.json /usr/local/app/TerriaMap/node_modules/terriajs/lib/Language/en/translation.json
COPY ./mi_version/reactjs_copy_in/bing-aerial-labels.png /usr/local/app/TerriaMap/node_modules/terriajs/wwwroot/images/bing-aerial-labels.png
COPY ./mi_version/reactjs_copy_in/bing-aerial.png /usr/local/app/TerriaMap/node_modules/terriajs/wwwroot/images/bing-aerial.png
COPY ./mi_version/lib/Styles/variables.scss /usr/local/app/TerriaMap/lib/Styles/variables.scss
COPY ./mi_version/lib/Views/GlobalDisclaimer.html /usr/local/app/TerriaMap/lib/Views/GlobalDisclaimer.html
COPY ./mi_version/lib/Views/RelatedMaps.jsx /usr/local/app/TerriaMap/lib/Views/RelatedMaps.jsx
COPY ./mi_version/wwwroot/images/infomar.png /usr/local/app/TerriaMap/wwwroot/images/
COPY ./mi_version/wwwroot/images/marine.png /usr/local/app/TerriaMap/wwwroot/images/
COPY ./mi_version/wwwroot/images/marineplan.png /usr/local/app/TerriaMap/wwwroot/images/
COPY ./mi_version/wwwroot/images/white.png /usr/local/app/TerriaMap/wwwroot/images/
COPY ./mi_version/wwwroot/images/datacatalog.png /usr/local/app/TerriaMap/wwwroot/images/
COPY ./mi_version/wwwroot/images/ISDE.png /usr/local/app/TerriaMap/wwwroot/images/
COPY ./mi_version/wwwroot/images/basemaps/dark-matter.png /usr/local/app/TerriaMap/wwwroot/images/basemaps/dark-matter.png
COPY ./mi_version/wwwroot/images/basemaps/marine.png /usr/local/app/TerriaMap/wwwroot/images/basemaps/
COPY ./mi_version/wwwroot/images/basemaps/positron.png /usr/local/app/TerriaMap/wwwroot/images/basemaps/positron.png
COPY ./mi_version/wwwroot/images/basemaps/voyager.png /usr/local/app/TerriaMap/wwwroot/images/basemaps/voyager.png
COPY ./mi_version/wwwroot/config.json /usr/local/app/TerriaMap/wwwroot/config.json
COPY ./mi_version/wwwroot/init/simple.json /usr/local/app/TerriaMap/wwwroot/init/simple.json
COPY ./mi_version/wwwroot/about.html /usr/local/app/TerriaMap/wwwroot/about.html

## Force git to use "https://" instead of "git://" urls

RUN git config --global url."https://github.com/".insteadOf git://github.com

## Install

# RUN npm install -g yarn
RUN yarn install && yarn gulp
RUN yarn start
EXPOSE 3001

# --------------------
# Run within container
# --------------------

CMD [ "node", "node_modules/terriajs-server/lib/app.js", "--config-file", "devserverconfig.json" ]

### Final config (from original docker compose)

# COPY ./devserverconfig.json /usr/local/app/TerriaMap/devserverconfig.json
# COPY ./config.json /usr/local/app/TerriaMap/wwwroot/config.json
# COPY ./onegeology.json /usr/local/app/TerriaMap/wwwroot/init/onegeology.json
