#-----Script calcular_features.py----------------

import sys
import os

#---------------------------------------------------------

def leer_fasta(ruta):
	#La funcion recibe un parámetro "RUTA"
	secuencias= {}
#Se define un diccionario vacío, en el cual se guardaran las secuencias leídas
	with open (ruta, "r") as f:
#Lee el archivo fasta y lo asocia a "f". Con el with asegura que el archivo se cierre cuando termine de leer
		identificador= None
#inicia variable identificador
		sec =[]
#crea lista vacía "sec", en donde se guardarán las lineas de la secuencia actual
		for linea in f:
#recorre el archivo línea por línea
			linea= linea.strip()
#Elimina espacios en blanco en la linea,evitando saltos de linea en las secuencias
			if linea.startswith(">"):
#si lalinea empieza con ">" (es decir, es un header)
				if identificador:
					secuencias[identificador] = "".join(sec)
#Si ya habia un header previo (">") une sec en una sola cadena y la guarda en el diccionario, asociando con su identificador
				identificador= linea[1:]
#Extrae identificador actual, quita ">" y guarda el resto de línea en identificador
				sec=[]
#Reinicia la lista donde se guardarán las lineas de la secuencia
			else:
				sec.append(linea)
#Si la linea no es cabecera (>) la añade a la secuencia, ya que es parte de ella
		if identificador:
			secuencias[identificador] = "".join(sec)
#Al terminar de leer el archivo (fuera del bucle for) corrobora si queda un identificador pendiente y lo guarda (útilpara ultima secuencia)
	return secuencias
#devuelve el diccionario de secuencias

#----------------------------------------------------------------------------------------------

def calcular_features(seq):

	L= len(seq)
#define L como el largo de la secuencia
	if L ==0:
		return (0,0,0,0,0)
#Si el largo de la secuencia es 0 retorna valores 0 para todas las bases nitrogenadas

	A= seq.count("A")/L
	G= seq.count("G")/L
	C= seq.count("C")/L
	T= seq.count("T")/L

#Calcula el porcentaje de cada base nitrogenada en la secuencia, en relación al largo de esta.

	return (L, A, G, C, T)

#----------------------------------------------------------------------------------------------

if __name__== "__main__":
#Este bloque se ejecuta al ser ejecutado elscript directamente
	if len(sys.argv) != 2:
#Corrobora argumentos pasados por sys.argv, si son más o menos de 2 indica como usar el programa
		print("Uso: python3 calcular_features.py archivo.fasta")
		sys.exit(1)

	ruta=sys.argv[1]
#si se ejecuta bien,toma como argumento RUTA el elemento "1" pasado con sys argv en bash
	nombre_archivo= os.path.basename(ruta)
#obtiene nommbre del archivo sin la ruta completa
	fasta= leer_fasta(ruta)
#se llama la función leer_fasta con la ruta ya mencionada anteriormente
	for id_seq, seq in fasta.items():
#Itera sobre pares identificador y secuencia del diccionario. fasta.items devuelve tuplas (no entendí bien)
		L, A, G, C, T= calcular_features(seq)

#Devuelve una tupla con 5 valores ordenados, y los desempaqueta en 5 variables: L=tupla[0], A=tupla[1], etc.

		print(f"{nombre_archivo},{L},{A:.2f},{G:.2f},{T:.2f},{C:.2f}")

