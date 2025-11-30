ARG NODE_VERSION=18.16.0
ARG NODE_LINUX_DISTRO=alpine
ARG NODE_ALPINE_VERSION

FROM node:${NODE_VERSION}-${NODE_LINUX_DISTRO}${NODE_ALPINE_VERSION}

ARG NODE_LINUX_DISTRO=alpine

ARG APP_TEMPLATE=svelte
ARG SVELTEKIT_TEMPLATE=demo
ARG SVELTEKIT_TYPES=jsdoc
ARG SVELTEKIT_ADDONS=devtools-json drizzle="database:postgresql" eslint prettier lucia="demo:yes" mdsvex paraglide="demo:yes" playwright storybook sveltekit-adapter="adapter:node" vitest

ARG ENVIRONMENT=development
ARG USERNAME=svelte
ARG UID=1000
ARG GID=1000

ARG SSH_LOCAL_PATH
ARG SSH_LOCAL_KEY
ARG SSH_GIT_ALIAS=git-remote
ARG SSH_GIT_HOSTNAME=github.com
ARG SSH_PORT=22
ARG SSH_IDENTITIES_ONLY=yes
ARG SSH_STRICT_HOST_KEY_CHECKING=no

# Defaults to production, docker-compose overrides this to development on build and run.
ENV NODE_ENV $ENVIRONMENT

# Copying some build scripts to the container
COPY --chmod=755 .devcontainer/scripts scripts

# Create the user
RUN if [ "${NODE_LINUX_DISTRO}" = "alpine" ]; then \
      /bin/sh /scripts/alpine-build.sh $USERNAME $UID $GID ; \
    elif [ "${NODE_LINUX_DISTRO}" = "" ]; then \
      /bin/sh /scripts/debian-build.sh $USERNAME $UID $GID ; \
    fi      

RUN node -v

RUN mkdir "/.npm" \
  && chown -R $UID:node "/.npm"

# Add ssh keys and config for git commits / pulls / pushes
RUN /bin/sh /scripts/ssh.sh \
  $USERNAME \
  $SSH_GIT_ALIAS \
  $SSH_GIT_HOSTNAME \
  $SSH_IDENTITIES_ONLY \
  $SSH_STRICT_HOST_KEY_CHECKING

RUN /bin/sh /scripts/ssh.sh \
  root \
  $SSH_GIT_ALIAS \
  $SSH_GIT_HOSTNAME \
  $SSH_IDENTITIES_ONLY \
  $SSH_STRICT_HOST_KEY_CHECKING

ENV NODE_ENV ${ENVIRONMENT}

USER ${USERNAME}

# Exposing Vite Port for development
EXPOSE 5173

# This build script generates a template if an app doesn't exist,
# installs dependencies, builds the app, and runs the dev environment
# if in development mode
ENTRYPOINT /bin/sh /scripts/entrypoint.sh ${USERNAME} ${ENVIRONMENT} ${APP_TEMPLATE} ${SVELTEKIT_TEMPLATE} ${SVELTEKIT_TYPES} ${SVELTEKIT_ADDONS}