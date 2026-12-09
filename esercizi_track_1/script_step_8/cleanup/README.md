 # Cleanup 

 - Si devono eseguire i comandi in root, perchè bisogna avere i permessi di amministratore per accedere a /var/log
 - ``` cd /var/log ``` -> entra nella directory dei log di sistema
 - ``` cat /dev/null > messages ``` -> questo comando ripulisce il file messages dal momento che /dev/null è un file sempre vuoto, ogni cosa inserita al suo interno viene cancellata
 - ```/var/log/messages``` presenta i messaggi del kernel e dei servizi
 - ```cat /dev/null > wtmp ``` -> stesso discorso di prima, viene cancellato tutto il contenuto di wtmp
 - wtmp è un file binario che registra gli accessi, riavvii e spegnimenti
 - ``` echo "Log files cleaned up." ``` -> Questo comando avvisa che tutto è stato ripulito
