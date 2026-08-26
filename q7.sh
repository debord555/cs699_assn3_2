#!/bin/bash

TARGET_USER=$1

generate_report() {
    echo 
    echo "##### List of Logged-in Users with Login Time #####"
    who

    num_users=$(who | wc -l)
    echo 
    echo "No. of logged in users: $num_users"

    if ! [ -z $TARGET_USER ]; then
        echo
        loggedin=$(who | awk '{ print $1 }' | uniq | grep "$1")
        if [ -z $loggedin ]; then
            echo "User $TARGET_USER is NOT logged in currently"
        else
            echo "User $TARGET_USER is logged in currently"
        fi
    fi

    echo
    echo "##### Last 10 logins #####"
    last -10 | head -n 10

    echo
    echo "Number of unique users logged in: $(who | awk '{print $1}' | uniq | wc -l)"

    echo
    echo "##### Recent Logins #####"
    last -3 | head -n 3
}

dt=$(date "+%Y%m%d_%H%M%S")
report_name=report_q7_$dt.txt
generate_report | tee $report_name
echo
echo "This report has been saved to $report_name"
