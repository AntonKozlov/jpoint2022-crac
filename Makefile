all : javac.png lambda.png javac1.png

%.png : %.plot %.data
	gnuplot -e "set output '$@'" -e "input = '$*.data'" $<

slides.pdf : index.html slides.css *.png *.svg
	docker run --rm -e HOME=$$HOME -v $$HOME:$$HOME -w $$PWD -u $$(id -u):$$(id -g) \
		astefanutti/decktape --chrome-arg=--allow-file-access-from-files $< $@
