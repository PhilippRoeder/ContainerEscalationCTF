# Start from the official Docker-in-Docker (DinD) image
FROM docker:dind

# We also need the Docker client CLI to run commands
RUN apk add --no-cache docker-cli

# Copy the vulnerable webapp's build files into the 'host'
COPY webapp/ /home/webapp/

# Copy the flag into the 'host's' root directory
COPY flag.txt /var/flag.txt
RUN chmod 444 /var/flag.txt

# Copy and set up the entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Run our script
ENTRYPOINT ["entrypoint.sh"]