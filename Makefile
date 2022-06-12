all : javac.png lambda.png javac1.png

%.png : %.plot %.data
	gnuplot -e "set output '$@'" -e "input = '$*.data'" $<
