all : slides.pdf javac.png lambda.png javac1.png

%.png : %.plot %.data
	gnuplot -e "set output '$@'" -e "input = '$*.data'" $<

slides.pdf : index.html slides.css *.png *.svg
	dr astefanutti/decktape --chrome-arg=--allow-file-access-from-files index.html slides.pdf
 
	touch $@
