 # A Simple Implementation of a Progress Bar 

All'inizio dello script, vengono dichiarate le variabili interval=1 e long_interval=10, che rispettivamente serviranno per calcolare i secondi di attesa tra un puntino e l'altro e la durata di tutto il lavoro

Viene aperto un gruppo di comandi che girerà tutto in background grazie a ```&```
``` bash
{
     trap "exit" SIGUSR1
     sleep $interval; sleep $interval
     while true
     do
       echo -n '.'     # Use dots.
       sleep $interval
     done; } &         # Start a progress bar as a background process.
```

1. ```trap "exit" SIGUSR1``` -> quando questo processo riceve il segnale USR1, termina. Il comando trap intercetta il segnale, come una trappola.

2. ```sleep $interval; sleep $interval``` -> aspetta 2 secondi prima di stampare il primo puntino
3. Viene fatto partire un ciclo infinito che stampa un puntino senza andare a capo, aspettando un secondo tra un puntino ed un altro.
4. ```pid=$!``` -> prende il PID dell'ultimo processo in background ossia quello relativo alla progress bar

Qui viene gestito il caso in cui si termina il processo anticipatamente premendo "control C".
``` bash
trap "echo !; kill -USR1 $pid; wait $pid"  EXIT
```

- Quando si preme (^C) durante l'esecuzione del programma, viene stampato !. Viene inviato segnale USR1 al processo della barra per fermarla e si aspetta che finisca il processo.


``` bash
echo -n 'Long-running process '
sleep $long_interval
echo ' Finished!'
```

Viene stampata la stringa iniziale e finale prima degli 8 puntini e viene lanciato l'intervallo lungo di 10 secondi.



``` bash
kill -USR1 $pid
wait $pid              # Stop the progress bar.
trap EXIT

exit $?
```

1. ```kill -USR1 $pid```  -> manda il segnale USR1 alla barra: il suo trap la fa terminare
2. ```wait $pid ``` -> aspetta che il processo della barra sia davvero chiuso
3. ```trap EXIT ``` -> rimuove il trap EXIT in quanto la barra è già ferma e quindi ormai non serve più
4. ```exit $?``` ->  esce con il codice di uscita dell'ultimo comando (trap → 0), codice di successo

# Output
Lo script attende due secondi, a causa dei due interval inviati, e stampa 8 puntini a causa della differenza long_interval-interval

``` bash
$ ./progress_bar.sh 
Long-running process ........ Finished!
```


# Output 2

Lo script stampa due puntini, poi viene fermato dopo "Control C" e stampa '!' finale

``` bash
./progress_bar.sh 
Long-running process ..^C!
```






