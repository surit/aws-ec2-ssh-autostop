# EC2 SSH Auto-Stop

Automatically shuts down a Linux EC2 instance (Ubuntu / Amazon Linux) after 30 minutes with no active SSH sessions.

## Usage in EC2 User Data (During Launch)
Paste this into **Advanced details -> User data**:

\`\`\`bash
#!/bin/bash
curl -sSL https://githubusercontent.com<YOUR_USERNAME>/aws-ec2-ssh-autostop/main/install.sh | bash
\`\`\`

### Custom Timeout (e.g., 15 minutes)
\`\`\`bash
#!/bin/bash
curl -sSL https://githubusercontent.com<YOUR_USERNAME>/aws-ec2-ssh-autostop/main/install.sh | bash -s -- 15
\`\`\`
