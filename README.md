# dialog for SCO OpenServer 5

Proper menus for your shell scripts. One line gives you a menu, a checklist, a form, a calendar or a progress bar, in colour, on the console or over a terminal session.

![A menu, a checklist, a form and a calendar on the OpenServer console](dialog.png)

This is Thomas Dickey's [dialog](https://invisible-island.net/dialog/) 1.3, packaged by SCO Expert and tested on OpenServer 5.0.5, 5.0.6 and 5.0.7. It needs nothing else installed.

**[Download dialog](https://github.com/scoexpert/dialog-for-SCO-OpenServer-5/releases/latest)** · [More SCO OpenServer 5 binaries](https://scoexpert.com/guides/sco-openserver-5-binaries/)

## Install

As root, in an empty directory on the SCO machine, download the package with [our curl](https://github.com/scoexpert/curl-for-SCO-OpenServer-5):

```sh
/usr/local/bin/curl -LO https://github.com/scoexpert/dialog-for-SCO-OpenServer-5/releases/download/v1.3.20260721/dialog-1.3.20260721-vols.tar.gz
```

Or download it on another machine and copy it over. Then, in the same directory:

```sh
gunzip -c dialog-1.3.20260721-vols.tar.gz | tar xf -
/etc/custom -i -z `pwd`/dialog-1.3.20260721-vols -p Scoexpert:DIALOG
/etc/custom -v strict -p Scoexpert:DIALOG
/usr/local/bin/dialog --version
```

The third command should report 0 discrepancies. If there is already a `/usr/local/bin/dialog`, the package won't replace it. Move it aside first.

## Use it

Ask a question. The exit status is the answer: 0 for Yes, 1 for No, 255 for Escape.

```sh
if /usr/local/bin/dialog --yesno "Start the backup now?" 7 40
then
	echo "starting"
fi
```

Anything the user types or picks is written to standard error, so send that to a file:

```sh
dialog --menu "Which report?" 12 40 3 \
	1 "Stock" \
	2 "Orders" \
	3 "Invoices" 2> /tmp/answer
cat /tmp/answer
```

Show progress by piping in numbers:

```sh
for n in 10 40 70 100; do echo $n; sleep 1; done | dialog --gauge "Copying files" 7 50
```

There is a small working menu to copy from in the package. It is also here as [example.sh](example.sh). Try it:

```sh
/opt/K/Scoexpert/DIALOG/1.3.20260721/share/doc/dialog/example.sh
```

The full manual is plain text: `more /opt/K/Scoexpert/DIALOG/1.3.20260721/share/doc/dialog/dialog.txt`

## Good to know

- **In PuTTY**, use the [PuTTY settings from our guide](https://scoexpert.com/guides/putty-settings-sco-openserver/). They give you colour, proper lines round the boxes, and working function keys.
- **The Delete key** interrupts programs on OpenServer by default, so pressing it in a form ends dialog. Put `stty intr '^C'` in your script or `.profile`, and Delete will delete. Ctrl-C then interrupts instead.
- **Colour** needs a terminal type that has it. The console has it; SCO's own `xterm` doesn't, so there you get plain and highlighted text.
- **Plain text only.** Accented letters and other UTF-8 characters are treated as separate bytes.

## Remove

```sh
/etc/custom -p Scoexpert:DIALOG -r
```

## Source

`dialog-1.3.20260721-source.tar.gz` on the [release page](https://github.com/scoexpert/dialog-for-SCO-OpenServer-5/releases/latest) has the original source of dialog and of ncurses, which is built in, and our one change. The change is also in [sco](sco/README), with how it was built. It makes colours and lines come out right on the consoles of all three versions, and in PuTTY.

## Licence

dialog is free to use and share under the [GNU LGPL version 2.1](LICENCE). ncurses has its own [short licence](LICENCE.ncurses).
