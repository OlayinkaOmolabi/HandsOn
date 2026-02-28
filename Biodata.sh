
#!/bin/bash
# Get user input
read -p "Enter First Name: " name
read -p "Enter Surname: " surname

# Convert to lowercase and remove spaces
lname=$(echo "$name" | tr '[:upper:]' '[:lower:]' | tr -d ' ')
lsurname=$(echo "$surname" | tr '[:upper:]' '[:lower:]' | tr -d ' ')

# Create username
username="${lname}${lsurname}@devopsclass.com"

# Create the user
sudo useradd -m -s /bin/bash "$username"

# Set password (prompt admin to set password)
sudo passwd "$username"

# Add user to sudo group
sudo usermod -aG sudo "$username"

# Display user details
echo "User Created Successfully!"
echo "Name: $name"
echo "Surname: $surname"
echo "Email/Username: $username"

