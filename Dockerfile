FROM node:24-slim
RUN npm install -g --ignore-scripts toolscope-mcp@0.1.1
CMD ["toolscope-mcp", "mcp"]
