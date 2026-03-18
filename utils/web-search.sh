#!/bin/bash
# Quickly open web search results

if [ $# -eq 0 ]; then
    echo -n "Enter search query: "
    read -r query
else
    query="$*"
fi

# Encode spaces natively in bash
encoded_query="${query// /+}"
open "https://duckduckgo.com/?q=${encoded_query}"
