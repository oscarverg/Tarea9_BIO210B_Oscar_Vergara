#El Orquestador de la Tarea 9

#----------------------------

#Creador del directorio resultados

DIR="resultados"

if [ -d "$DIR" ]; then
	rm -r "$DIR"
fi

mkdir "$DIR"

#Exportador de el nombre del archivo csv final (CSV_FINAL).

CSV_FINAL="resultados/final.csv"

echo "filename,length,A,G,T,C" > "$CSV_FINAL"

#---------------------------

#Recorrer todos los archivos .fasta mediante ciclo iterativo

for file in data/*.fasta; do
	python3 calcular_features.py "$file" >> "$CSV_FINAL"
done

#---------------------------

#Gráficos usando graficar_distribucion.R

echo "Generando Gráfico..."

Rscript graficar_distribucion.R "$CSV_FINAL" "resultados/grafico_final.png"

echo "Proceso finalizado"
