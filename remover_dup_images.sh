#!/bin/zsh

echo "Start remover_dup_images.sh"

DELETED_IMAGES=0

cd ~

cur_dir=$(pwd)

find $cur_dir -name "*.jpg" >> dup_tmp.txt
find $cur_dir -name "*.jpeg" >> dup_tmp.txt
find $cur_dir -name "*.svg" >> dup_tmp.txt

for i in $(cat dup_tmp.txt); do
	 sha256sum $i >> dup_tmp_hsh.txt
done

cat dup_tmp_hsh.txt | cut -d " " -f 1| sort | uniq -c | awk '$1>1 {print $2}' >> dup_tmp_to_remove.txt

rm dup_tmp.txt

for i in $(cat dup_tmp_to_remove.txt); do
	count=$(grep $i "dup_tmp_hsh.txt" | wc -l)
	n=$((count-1))
	for k in $(grep $i "dup_tmp_hsh.txt" -m $n | awk '{print $2}'); do
		rm $k
		((DELETED_IMAGES++))
	done 
done

rm dup_tmp_hsh.txt
rm dup_tmp_to_remove.txt

echo "Script was finished successfully. Deleted duplicates: $DELETED_IMAGES"



