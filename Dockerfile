FROM python:3.12-slim-bookworm
RUN addgroup --system --gid 10001 falconapp     && adduser --system --uid 10001 --ingroup falconapp --no-create-home falconapp
WORKDIR /generated-app
COPY --chown=falconapp:falconapp . .
ENV HOST=0.0.0.0
ENV PORT=8080
EXPOSE 8080
USER 10001:10001
CMD ["sh", "-c", "python -m http.server ${PORT:-8080} --bind ${HOST:-0.0.0.0} --directory ."]
