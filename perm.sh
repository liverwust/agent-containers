#!/bin/sh

find home/agent \
	-user lwust \
	-execdir chown 2147484647 {} \;

find home/agent \
	-type d \
	-execdir setfacl -m default:user:lwust:rw {} \;

find home/agent \
	-type d \
	-execdir setfacl -m user:lwust:rwx {} \;

find home/agent \
	-type f \
	-execdir setfacl -m user:lwust:rw {} \;
