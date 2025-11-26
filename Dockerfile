FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
COPY package.json package-lock.json* ./
RUN if [ -f package-lock.json ]; then npm ci --production; else npm install --production; fi

# Copy app source
COPY . .

# Expose port and run
EXPOSE 3000
CMD [ "npm", "start" ]
