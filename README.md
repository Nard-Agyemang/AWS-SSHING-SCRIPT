# AWS SSH Helper Script

This script automates the process of connecting to an AWS EC2 instance using your PEM key. It handles file permissions and the SSH connection command for you.

## Prerequisites

- **Bash Environment**: Designed for Linux-like environments (WSL, Linux, macOS).
- **AWS PEM Key**: You must have your `.pem` key file downloaded.
- **AWS Instance IP**: You need the Public IPv4 address or DNS of your EC2 instance.

## Usage

1.  Make the script executable (only needed once):
    ```bash
    chmod +x sshScript.sh
    ```

2.  Run the script:
    ```bash
    ./sshScript.sh
    ```

3.  Follow the prompts:
    - **Enter the path**: Specify where your PEM key is stored.
      - *Default*: `~/Downloads` (Press Enter to use this).
    - **Insert your Public address**: Paste the Public IP of your EC2 instance.

## Configuration

- The script assumes the key file is named `labsuser.pem`. You can modify the `pemKey` variable in the script if your key has a different name.

## Notes

- The script automatically sets the required `chmod 400` permissions on your key file before connecting.
