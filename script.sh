#!/bin/bash
read -p "Enter the incident number: " incident
if ! grep -qw "^$incident" ticket_status.txt; then
    echo "Incident not found in ticket_status"
    exit 1
fi
incident_status=$(grep $incident ticket_status.txt | awk '{print $2}')
if [ -z $incident_status ]
then
	echo "Incident is not found."
	exit 1
fi

event=$(grep $incident events_tickets.txt | awk '{print $2}')
if [ $incident_status == "closed" ]
then
	event_status=$(grep $event events_status.txt | awk '{print $2}')
	if [ $event_status == "opened" ]
	then
		sed -i "/^$event /s/opened/closed/" events_status.txt
		echo "$event is closed sucessfully"
	else
		echo "$event is already closed"
	fi
else
	echo "$incident for $event is still opened"
fi
