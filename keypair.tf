#THis is code to create a KeyPair

#Generates a secure private key and encodes it as PEM.
#This will a private and public key. this is the algorithm used to encrypt the key

resource "tls_private_key" "ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}


#Create the key pair
# Grabbing the public part of the key above and creating it in AWS with the name MyNKey

resource "aws_key_pair" "ec2_key" {
  key_name   = "utc-key"
  public_key = tls_private_key.ec2_key.public_key_openssh
}

# Save file
#Grab that same key from tls_private_key and save the private part of the key locally for me with the same name MyNKey

resource "local_file" "ssh_key" {

  filename = "utc-key.pem"
  content  = tls_private_key.ec2_key.private_key_pem
}
