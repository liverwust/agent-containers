#!/bin/sh

chown -R 2147484647 home/agent

find home/agent \
	-type d \
	-execdir setfacl -m default:user:lwust:rw {} \;

find home/agent \
	-type d \
	-execdir setfacl -m user:lwust:rwx {} \;

find home/agent \
	-type f \
	-execdir setfacl -m user:lwust:rw {} \;

chmod 1777 tmp
