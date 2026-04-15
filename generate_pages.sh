#!/bin/bash

# Create directory for HTML pages
mkdir -p pages

# Generate 50 HTML pages with placeholder content
for i in {1..50}; do
  cat > "pages/page_$i.html" <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI API Development - Topic $i</title>
    <meta name="description" content="Learn about AI API development techniques for topic $i. Expert insights and best practices.">
</head>
<body>
    <h1>AI API Development: Topic $i</h1>
    <p>This page provides in-depth information about AI API development techniques for topic $i.</p>
    <p>Content will be generated programmatically in the next phase.</p>
</body>
</html>
EOF
done

echo "Generated 50 HTML pages in pages/ directory"
