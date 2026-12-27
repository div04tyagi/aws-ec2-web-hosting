
#!/bin/bash

dnf update -y
dnf install -y httpd awscli

systemctl enable httpd
systemctl start httpd

mkdir -p /var/www/html

aws s3 cp s3://dtyagi-web-hosting/website-image.png /var/www/html/website-image.png

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My AWS Hosted Website</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            text-align: center;
        }

        header {
            background: #172554;
            color: white;
            padding: 25px;
        }

        .container {
            max-width: 500px;
            margin: 40px auto;
            padding: 20px;
        }

        img {
            width: 100%;
            max-width: 600px;
            border-radius: 12px;
        }

        p {
            color: #475569;
            font-size: 18px;
        }
    </style>
</head>
<body>

    <header>
        <h1>Welcome to My AWS Hosted Website</h1>
        <p>Deployed using Amazon EC2 and Apache</p>
    </header>

    <div class="container">
        <h2>Exploring the World</h2>
        <img src="website-image.png" alt="Beautiful mountain landscape">
        <p>My name is Divyansh Tyagi</p>
        <p>Exploring the CLOUD..</p>
    </div>

</body>
</html>
EOF
