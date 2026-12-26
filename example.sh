#!/bin/sh
# A small menu made with dialog. Copy it, change it, keep what is useful.
# The answer comes on standard error, so it is sent to a file.
D=/usr/local/bin/dialog
A=/tmp/menu.$$
umask 077
# Delete is the interrupt key on OpenServer. Use Ctrl-C while the menu runs, so
# that Delete deletes, and put things back at the end.
T=`stty -g`
trap 'stty $T; rm -f $A $A.txt' 0
stty intr '^C'
trap 'exit 1' 1 2 15

while :
do
	$D --clear --backtitle "`uname -n`" --title "Main menu" --cancel-label "Quit" \
		--menu "What would you like to see?" 13 50 5 \
		1 "Free disk space" \
		2 "Who is logged in" \
		3 "Printer queues" \
		4 "Look up a process" 2> $A || break
	case "`cat $A`" in
	1) df -v > $A.txt 2>&1; title="Free disk space" ;;
	2) who > $A.txt 2>&1; title="Logged in" ;;
	3) lpstat -t > $A.txt 2>&1; title="Printers" ;;
	4) $D --title "Process" --inputbox "Part of its name:" 8 40 2> $A || continue
	   ps -ef | grep "`cat $A`" | grep -v grep > $A.txt; title="Processes" ;;
	esac
	[ -s $A.txt ] || echo "Nothing to show." > $A.txt
	$D --title "$title" --exit-label "Back" --textbox $A.txt 20 76
done
clear
