FROM falcon99-app:stage1-core
ENTRYPOINT []
WORKDIR /generated-app
COPY . .
ENV HOST=0.0.0.0
ENV PORT=8080
EXPOSE 8080
CMD ["/bin/bash", "-lc", "/opt/falcon99-venv/bin/python -m http.server ${PORT:-8080} --bind ${HOST:-0.0.0.0} --directory ."]
