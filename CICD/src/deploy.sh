#!/bin/bash

set -e

CAT_PATH="SimpleBashUtils/src/cat/s21_cat"
GREP_PATH="SimpleBashUtils/src/grep/s21_grep"

chmod a+x $CAT_PATH $GREP_PATH

scp $CAT_PATH $GREP_PATH deonande@10.0.2.16:/usr/local/bin/