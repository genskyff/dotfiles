{%- if os() != "windows" -%}

rex.bind("cmd+l", "com.superlogical.terminal.clear")

{% endif -%}

rex.bind("alt+n", "pane.split.auto")
rex.bind("alt+p>x", "pane.close")
rex.bind("alt+j", "pane.focus_next")
rex.bind("alt+k", "pane.focus_previous")

rex.bind("alt+t>n", "client.tab.new")
rex.bind("alt+t>x", "client.tab.close")
rex.bind("alt+t>r", "client.tab.rename")
rex.bind("alt+l", "client.tab.next")
rex.bind("alt+h", "client.tab.previous")
rex.bind("alt+o", "client.tab.move.forward")
rex.bind("alt+i", "client.tab.move.backward")

-- Press a prefix twice to send it to the program
rex.bind("alt+p>alt+p", "pane.send_key", { key = "alt+p" })
rex.bind("alt+t>alt+t", "pane.send_key", { key = "alt+t" })
