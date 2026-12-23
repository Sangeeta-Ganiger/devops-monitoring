FROM ubuntu:22.04
WORKDIR /app
RUN apt-get update && apt-get install -y curl
COPY monitor.sh log_scanner.sh alert.sh .
RUN chmod +x monitor.sh log_scanner.sh alert.sh
CMD ["./monitor.sh"]
