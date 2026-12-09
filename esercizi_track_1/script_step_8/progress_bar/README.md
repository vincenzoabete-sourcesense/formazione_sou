 # A Simple Implementation of a Progress Bar 

Vengono dichiarate le variabili interval=1 e long_interval=10, che rispettivamente serviranno per calcolare i secondi di attesa tra un puntino e l'altro la durata di tutto il lavoro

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

1. ```trap "exit" SIGUSR1``` quando questo processo riceve il segnale USR1, termina. Il comando trap intercetta il segnale, come una trappola.

2. ```sleep $interval; sleep $interval``` -> aspetta 2 secondi prima di stampare il primo puntino
3. Viene fatto partire un ciclo infinito che stampa un puntino senza andare a capo, aspettando un secondo tra un puntino ed un altro.
4. ```pid=$!``` -> prende il PID dell'ultimo processo in background ossia la barra

Qui viene gestito il caso in cui si termina il processo anticipatamente premendo "control C".
``` bash
trap "echo !; kill -USR1 $pid; wait $pid"  EXIT
```

- Quando si preme (^C) durante l'esecuzione del programma, viene stampato !. Viene inviato segnale USR1 alla barra per fermarla e aspetta che finisca il processo.

Viene stampata la stringa iniziale e finale prima degli 8 puntini e viene lanciato l'intervallo lungo di 10 secondi.

``` bash
echo -n 'Long-running process '
sleep $long_interval
echo ' Finished!'
```

- ```kill -USR1 $pid```  -> manda il segnale USR1 alla barra: il suo trap la fa terminare
- ```wait $pid ``` -> aspetta che il processo della barra sia davvero chiuso
- ```trap EXIT ``` -> rimuove il trap EXIT in quanto la barra è già ferma e quindi ormai non serve più

- ```exit $?``` ->  esce con il codice di uscita dell'ultimo comando (trap → 0), codice di successo


