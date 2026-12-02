{ ... }:
{
  # Ministry of Digital Development root (public) certificate
  security.pki.certificates = [ (builtins.readFile ../certs/wb-root-ca.pem) ];
}
