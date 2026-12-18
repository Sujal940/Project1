# Project1: Refund Calculator CI/CD

 

A small project demonstrating C compilation, a Python web server, Docker containerization, Kubernetes batch jobs, and automated testing with GitHub Actions.

 

## Idea

This project implements a refund calculator (`refund.c`) packaged into a container and paired with a lightweight status web page (`server.py` and `index.html`). It uses a one-off Kubernetes `Job` and a scheduled `CronJob` to run the refund calculation, with GitHub Actions verifying changes automatically.

 

## Files

- **`refund.c`**: Calculates a refund amount from an input amount and percentage (`amount * (rate / 100.0)`). Defaults to `100.0` at `15.0%` if no arguments are provided.

- **`server.py`**: Multi-threaded Python HTTP server serving the web status page.

- **`index.html`**: Simple status page confirming the service is running.

- **`Dockerfile`**: Builds the container image with Python and compiles `refund.c`.

- **`Job.yaml`**: Kubernetes configuration for running the refund calculation once.

- **`CronJob.yaml`**: Kubernetes configuration for running the refund calculation on a schedule.

- **`test.sh`**: Compiles `refund.c` and checks the refund calculation output.

- **`test-web.sh`**: Starts `server.py`, verifies the status page responds, and shuts it down.

- **`.github/workflows/ci.yml`**: Runs `test.sh` automatically on pushes and pull requests.

- **`.github/workflows/ci-website.yml`**: Runs `test-web.sh` automatically on pushes and pull requests.

- **`.gitignore`**: Keeps temporary and generated files out of Git.

 

## How to Run Locally

 

### Compile and run the C program

```bash

gcc refund.c -o refund

./refund 200 10

Run the automated tests

chmod +x test.sh test-web.sh

./test.sh

./test-web.sh

Start the web server

python3 server.py

 

Then open http://localhost:8000 in your browser

AI Assistance

AI tools were used to help draft documentation (README.md), clean up index.html, and review CI/CD workflows and testing steps for this project. All code, configurations, and final commits were reviewed and verified before submission.


