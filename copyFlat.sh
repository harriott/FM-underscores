#!/bin/bash
# vim: set sw=2:

# Joseph Harriott  ven 28 août 2026

# grab certain files to  ~/Play0, flattened out
# ---------------------------------------------
#  bash $onGH/FM-underscores/copyFlat.sh

targetParentDir="$HOME/Play0"
if [ $targetParentDir ]; then
  jHM=$(date "+%y%m%d-%H%M%S")
  targetDir="$targetParentDir/copyFlat-$jHM"
  mkdir "$targetDir"

  # Comment out as necessary:
  databases='\|db\|sqlite'
  # movies='\|avi\|mkv\|mov\|mp4\|ogv'
  # stills='\|gif\|jpeg\|jpg\|png\|svg'

  regexes=$databases$movies$stills
  regex=${regexes:2}  # gets rid of first spurious \|

  mapfile -t wanted < <(find . -iregex ".*\.\($regex\)$")
  # for if in "${wanted[@]}"; do echo "$if"; done  # for checking

  errors="$targetParentDir/copyFlat-$jHM-errors.log"
  [[ -f "$errors" ]] && rm $errors
  echo "vim: tw=0:" > $errors
  echo "" >> $errors

  i=0
  for if in "${wanted[@]}"; do
    ((i+=1))
    iff="$if"
    iff=${iff/.\//}
    iff=${iff//\//--}
    iff=${iff// /_}
    # echo "$iff"  # for checking
    cp "$if" "$targetDir/$iff" 2>> $errors
  done
  # gvim $errors
  echo "- $i output's in $targetDir"
else
  echo "no  $targetParentDir"
fi

