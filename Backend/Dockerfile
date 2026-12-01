FROM node:22-alpine
WORKDIR /app
# Copy package manifests first so dependency installation is cached when only code changes
COPY package*.json ./
# Install production dependencies (falls front to npm install if there is no package-lock.json)
RUN npm ci --omit=dev || npm install --omit=dev
# Copy the rest of your backend source files
COPY . .
EXPOSE 5000
# Update "server.js" if your entry file has a different name or path (e.g., "src/index.js")
CMD ["node", "server.js"]