"""Bridge an actual WSL bash PTY to the local browser terminal."""
import fcntl
import os
import pty
import select
import signal
import struct
import sys
import termios

pid, master = pty.fork()
if pid == 0:
    os.environ['TERM'] = 'xterm-256color'
    os.environ['LANG'] = 'C.UTF-8'
    os.environ['LC_ALL'] = 'C.UTF-8'
    os.environ['PS1'] = r'\u@\h:\W\$ '
    os.environ['PROMPT_COMMAND'] = ''
    os.execvp('bash', ['bash', '--noprofile', '--norc', '-i'])

fcntl.ioctl(master, termios.TIOCSWINSZ, struct.pack('HHHH', 54, 100, 0, 0))
try:
    while True:
        ready, _, _ = select.select([master, sys.stdin.fileno()], [], [])
        if master in ready:
            try:
                data = os.read(master, 65536)
            except OSError:
                break
            if not data:
                break
            os.write(sys.stdout.fileno(), data)
        if sys.stdin.fileno() in ready:
            data = os.read(sys.stdin.fileno(), 65536)
            if not data:
                break
            os.write(master, data)
finally:
    try:
        os.kill(pid, signal.SIGHUP)
    except ProcessLookupError:
        pass
    os.close(master)
