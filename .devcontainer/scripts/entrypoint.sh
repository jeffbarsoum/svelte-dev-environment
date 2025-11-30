#!bin/sh
### Argument processing

# defaults to 'svelte'
USERNAME=$1
shift
echo "USERNAME: " $USERNAME

#options: 'development', 'production'
ENVIRONMENT=$1
shift
echo "ENVIRONMENT: " $ENVIRONMENT

# options:
## 'local': './svelte-frontend' already contains app at build time
## 'svelte': generate a vanilla svelte SPA using the latest vite associated with your chosen Node version
## 'sveltekit': generate a sveltekit template using 'npx sv create', set options below
APP_TEMPLATE=$1
shift
echo "APP_TEMPLATE: " $APP_TEMPLATE

# options: 'playground <playground-URL>', 'template <template-type>'
# eg 'playground "https://svelte.dev/playground/hello-world"'
# eg 'template library'
SVELTEKIT_TEMPLATE=$1
shift
echo "SVELTEKIT_TEMPLATE: " $SVELTEKIT_TEMPLATE

# options: 'ts', 'jsdoc', 'no-types'
SVELTEKIT_TYPES=$1
shift
echo "SVELTEKIT_TYPES: " $SVELTEKIT_TYPES

# a space-separated list of addons with their options
# eg 'eslint prettier lucia="demo:yes"'
SVELTEKIT_ADDONS=$1
echo "SVELTEKIT_ADDONS: " $SVELTEKIT_ADDONS


# remove directory if it exists and is empty
# if [ -d "/data/app" ] && [ -z "$(ls -A /data/app)" ]; then 
#   rm -r "/data/app";
# fi

# set APP_TEMPLATE to 'local' if it exists and is not empty
if [ -d "/data/app" ] && ! [ -z "$(ls -A /data/app)" ]; then 
  APP_TEMPLATE='local';
fi

# make /data dir if it does not exist
if ! [[ -d "/data/app" ]]; then 
  mkdir -p /data/app;
fi


# Template will be installed in /data/app
cd /data/app;

# Install a Svetle SPA template
if [ "$APP_TEMPLATE" = "svelte" ]; then
  npm create vite@latest ./ -- --template svelte;
fi

# For SvelteKit template setups
if [ "$APP_TEMPLATE" = "sveltekit" ]; then
  SVELTEKIT_OPTIONS="$(printf "--%s " "$SVELTEKIT_TEMPLATE")";

  if [ "$SVELTEKIT_TYPES" = "no-types" ]; then
    SVELTEKIT_OPTIONS+="--no-types ";
  else
    SVELTEKIT_OPTIONS+="$(printf "--types=%s " "$SVELTEKIT_TYPES")";
  fi

  if [[ -z "$SVELTEKIT_ADDONS" ]]; then
    SVELTEKIT_OPTIONS+="--no-add-ons ";
  else
    SVELTEKIT_OPTIONS+="$(printf "--add %s " "$SVELTEKIT_TYPES")";
  fi
  eval "npx sv create ${SVELTEKIT_OPTIONS} ." ;
fi

# Install dependencies and build app
# cd /data/app;
npm install;
npm run build;

if [ "$APP_TEMPLATE" != "local" ]; then
  chown -R "$USERNAME":node . ;
fi

# If development mode, start dev-mode
if [ "$ENVIRONMENT" = "development" ]; then
  echo "Running dev mode..."
  bash ;
  npm run dev -- --host 0.0.0.0 ;
fi