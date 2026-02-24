set term qt
unset key
unset border
unset tics
set object 1 rectangle from screen 0,0 to screen 1,1 fillcolor rgb "black" behind

set xrange [0:10]
set yrange [-2:2]

set style line 1 lc rgb "#00ffff" lw 2
set style line 2 lc rgb "#009999" lw 1

i = 0
while (1) {
    plot \
        sin(x + i/15.0) * cos(x/2) ls 1, \
        0.5*sin(2*x + i/20.0) ls 2
    pause 0.03
    i = i + 1
}
