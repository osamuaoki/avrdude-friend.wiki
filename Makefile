# Test makefile

all:
#	markdown <Home.md >Home.html 
#	markdown_py <Home.md >Home_py.html 
#	pandoc -f markdown -t html <Home.md >Home_pan.html 
	pandoc -f markdown_github -t html <Home.md >Home.html

%.html: %.md
	pandoc -f markdown_github -t html <$*.md >$*.html
