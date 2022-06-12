set terminal pngcairo enhanced font "Arial,30" fontscale 1.0 size 1600, 800 crop
#set terminal svg dynamic size 1600, 1000

set samples 600, 600

set tmargin 0

#set title "Time to javac" font ", 0"
set notitle
#unset title
#set xlabel "ms"


set offset 0,0,0,5
barwidth = 1.5
barspace = -10.0

set key right bottom

unset border
set tics scale 0
set grid #noxtics nomxtics ytics
set style fill solid noborder
#set xtics 1000

set ytics offset 0,first -barwidth/2

unset xlabel
unset xtics

plot \
input using ($2*0.5):($0*barspace+1*barwidth):($2*0.5):(barwidth/2):yticlabel(1) title "Real Time (ms)" with boxxyerrorbars linecolor rgb "red", \
input using ($2+0.5):($0*barspace+1*barwidth):2 with labels left notitle, \
input using ($3*0.5):($0*barspace+0*barwidth):($3*0.5):(barwidth/2) title "CPU User Time (ms)" with boxxyerrorbars linecolor rgb "blue", \
input using ($3+0.5):($0*barspace+0*barwidth):3 with labels left notitle

