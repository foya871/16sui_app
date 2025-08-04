part of 'local_server_native.dart';

// 对安全没有要求, RSA:1024
/*
openssl req -x509 -out localhost.crt -keyout localhost.key \
  -newkey rsa:1024 -nodes -sha256 \
  -subj '/CN=localhost' -extensions EXT -config <( \
   printf "[dn]\nCN=localhost\n[req]\ndistinguished_name = dn\n[EXT]\nsubjectAltName=DNS:localhost\nkeyUsage=digitalSignature\nextendedKeyUsage=serverAuth")
*/

const _certificate = '''-----BEGIN CERTIFICATE-----
MIICCjCCAXOgAwIBAgIUZT3tXraaqdmmH34uFqFeMqAcmOUwDQYJKoZIhvcNAQEL
BQAwFDESMBAGA1UEAwwJbG9jYWxob3N0MB4XDTI1MDUyMTE4MDMzNVoXDTI1MDYy
MDE4MDMzNVowFDESMBAGA1UEAwwJbG9jYWxob3N0MIGfMA0GCSqGSIb3DQEBAQUA
A4GNADCBiQKBgQCqRnervbnSQnTlIeCS1DIxDKkGTFkO6sKrZXUq0Ewfnur+vwoq
DNld10uI2bjIpBjCQkPjdw5xhr6obfetTq/7FA+JZhNDZ2K+4/yo6W+o0APvshja
Ft/GB6yhTBHed+aJikCxntdZTo6/POVURerTWCuz0lIPXEC33Srava1AHwIDAQAB
o1kwVzAUBgNVHREEDTALgglsb2NhbGhvc3QwCwYDVR0PBAQDAgeAMBMGA1UdJQQM
MAoGCCsGAQUFBwMBMB0GA1UdDgQWBBSVfcsrSDAGyryxloHpNw7dbDSunTANBgkq
hkiG9w0BAQsFAAOBgQA8xED4OBSBiOeM7zf77bo3syslB0vrBXTEP9Dy/ALtf1F4
W/MLbclKKrcjmu6OX/49BTKs/T8+K0krnLUAd5b2o94D3za2Z7VYq+7zDcMQDsUL
noZ1bCnWLJ4s0K7uNl5Wq24e6DP9dskBgV18fLKMwwDdJaF0eZCkOusAev3d5g==
-----END CERTIFICATE-----''';

const _privateKey = '''-----BEGIN PRIVATE KEY-----
MIICeAIBADANBgkqhkiG9w0BAQEFAASCAmIwggJeAgEAAoGBAKpGd6u9udJCdOUh
4JLUMjEMqQZMWQ7qwqtldSrQTB+e6v6/CioM2V3XS4jZuMikGMJCQ+N3DnGGvqht
961Or/sUD4lmE0NnYr7j/Kjpb6jQA++yGNoW38YHrKFMEd535omKQLGe11lOjr88
5VRF6tNYK7PSUg9cQLfdKtq9rUAfAgMBAAECgYEAkrnAO1x0uEsN4bgshTmWuo93
QvcdMu52qyz1JtxxDDprsvK59nw1/lgcPaOnSDWnJBXn3CVma8s5lXeVGmEY4HFG
oKc1aJmDKeRyhf/K3o7eM53MZMZu32zrfZWDpYZtVEw8Sho9mDKC3eD0mty79RVn
JMCNG6BC5K/OVJhzMpkCQQDZ1va9QGFy0Er01NDvAr9LxagGazYirMI+IxQRtM+Y
VjTXV5NfXEmtY5pwwtfWtoiW/hFF0neVE9+AtL4ewZKLAkEAyBp5IStViYS+KV5L
MOoUYz48qgYNXSEkKfP6ey1jLifOlVfC8Y/ba8EW07rlRVGhnfNAf5ayjuKD+BV/
7LufPQJBAJURXBFPsB+wV8rIox0bpSpF3OBfl1ENJXL98CrZr0GQpGJEBI46ChUD
1tiZDLhaeofQ3qMIDlrOmaBqjrtfPVcCQQCh60IPBAjAMYjK4sFHQHLk54yhLCqO
LG4eAI20NMLnq1Bv6kcVvwmXhPRaugYh9G8p55dOZvvvwP12trcAMcYlAkAmYxrY
mJaZPPni+bUlEFPPb4C3X2+FiNTSNGe+2LXWoTKkf+QermpkPohePfh7/KcJ0qRf
NXZqycuhRaBvBKda
-----END PRIVATE KEY-----''';
