#!/bin/sh

# 1. Start the Docker daemon in the background
dockerd-entrypoint.sh &

# 2. Wait for the Docker daemon to be ready
echo "Waiting for Docker daemon to start..."
while (! docker info > /dev/null 2>&1); do
    sleep 1
done
echo "Docker daemon started."

# 3. Go to the webapp directory that we copied
cd /home/webapp

# 4. Build the inner container
echo "Building vulnerable webapp..."
docker build -t ctf-challenge-app .

# 5. Run the inner container
#
#    !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
#    !! THIS IS THE NEW INTENTIONAL VULNERABILITY !!
#    !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
#
#    Instead of --privileged, we are mounting the
#    *outer* container's root filesystem (/) into a
#    directory inside the *inner* container.
#
echo "Running vulnerable webapp..."
docker run -d \
    -p 8080:80 \
    --name my-ctf-challenge \
    -v /:/mnt/host-fs \
    ctf-challenge-app

# 6. Keep the 'host' container running
echo "Challenge is live. Tailing /dev/null to keep host running."
tail -f /dev/null