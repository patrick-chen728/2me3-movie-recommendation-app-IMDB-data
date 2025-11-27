#!/usr/bin/env bash
sed 's/,/;/g' < $1 | sed 's/\t/,/g' > $2
