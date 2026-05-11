#!/bin/bash

TRASH="$HOME/.my_trash"
LOG="$TRASH/.metadata.log"
OUT="dashboard.html"

# HTML header
echo "<html>
<head>
<title>Trash Dashboard</title>
</head>
<body>
<h2>Trash Dashboard</h2>
<table border='1'>
<tr>
<th>Name</th>
<th>Path</th>
<th>Date</th>
</tr>" > "$OUT"

# Read log and build table
while IFS="|" read -r name path date; do
  echo "<tr>
<td>$name</td>
<td>$path</td>
<td>$date</td>
</tr>" >> "$OUT"
done < "$LOG"

# HTML footer
echo "</table>
</body>
</html>" >> "$OUT"

# Open in browser
xdg-open "$OUT" 2>/dev/null
