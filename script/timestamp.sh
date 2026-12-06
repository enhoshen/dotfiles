# I record screenshots of anime I watch with timestamp.
# This script contains functions to post process the recorded
# markdown file and images.

md-png-compress() {
  # under folder with images subfolder, compress png to webp, replace all *png links
  # to *.webp
  #
  # - *.md <-
  # - images <-
  #     |- *.png
  #     |- compressed
  cd images/
  compress png
  mv compressed/*.webp ./
  rm *.png
  cd -
  for i in *.md; do sed -i -e "s/png/webp/" $i; done
}

get-images-from-md() {
  # get image links from markdown file $1
  MD=$(basename $1)
  for i in $(grep -o -E --regexp="images/.*\.(webp|png)" ${MD}); do echo $i; done
}
mv-images-from-md() {
  # $1: path of a markdown file *.md
  # create markdown file folder $1/images
  # then move images found in $1 originally stored
  # under images/ to $1/images
  NAME=$(basename $1 .md)
  mkdir ${NAME}/images/ -p
  for i in $(get-images-from-md $1); do mv $i ${NAME}/images/; done
  mv $(basename $1) ${NAME}/
}

md-compress-all() {
  BASE=$(pwd)
  for i in $(ls ./); do
    [[ -d $i ]] && cd $i && md-png-compress
    cd ${BASE}
  done
}
tab() {
  # return $1 number of white spcaes
  printf "%${1}s"
}
retab-item() {
  # $1 the search pattern
  # $2 the number of identation
  # $3 is the file path
  tab=$(tab $2)
  sed -i -E -e "/${1}/s/^(\s*)//" ${MD}
  sed -i -E -e "/${1}/s/^/${tab}/" ${MD}
}
md-retab() {
  # get image links from markdown file $1
  MD=$(basename $1)
  # retab image items, image link has to be under images/ subfolder
  # of the md file folder
  image_pattern="\!\[.*\]\(images"
  # - [<text>]( or * [<text>](
  timestamp_pattern="[\*-] \[.*\]\("
  retab-item ${image_pattern} 8 ${MD}
  # retab timestamp items
  retab-item ${timestamp_pattern} 4 ${MD}
  sed -i -E -e '/^\s*$/d' ${MD}
}
md-retab-all() {
  BASE=$(pwd)
  for i in $(ls ./); do
    [[ -d $i ]] && cd $i
    for ii in $(ls *.md); do
      md-retab $ii
    done
    cd ${BASE}
  done
}
