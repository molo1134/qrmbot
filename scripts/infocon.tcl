# SANS Internet Storm Center Infocon status.

# 2-clause BSD license.
# Copyright (c) 2026 molo1134@github. All rights reserved.

bind pub - !infocon infocon_pub
bind msg - !infocon infocon_msg

set infoconbin "/home/eggdrop/bin/infocon"

proc infocon_pub { nick host hand chan text } {
	global infoconbin
	putlog "infocon pub: $nick $host $hand $chan"
	set fd [open "|${infoconbin}" r]
	fconfigure $fd -encoding utf-8
	while {[gets $fd line] >= 0} {
		putchan $chan "$line"
	}
	close $fd
}

proc infocon_msg { nick uhand handle input } {
	global infoconbin
	putlog "infocon msg: $nick $uhand $handle"
	set fd [open "|${infoconbin}" r]
	fconfigure $fd -encoding utf-8
	while {[gets $fd line] >= 0} {
		putmsg "$nick" "$line"
	}
	close $fd
}
