#!/usr/bin/env bash

#set -o errexit
set -o errtrace
#set -o nounset
#set -o pipefail

CRT=''
CCCONT=''
IMAGENAME='quay.io/ivanhorvath/ccutil:amazing'

_ccutil_check_ready()
{
    _ccutil_check_crt
    
    if [ -z "${CCCONT}" ]
    then
        IMAGEID=$(${CRT} images -n -q ${IMAGENAME} 2>/dev/null)
        if [ -z "${IMAGEID}" ]
        then
            echo 'INFO: Pulling image for ccutil...this will take some time depending on network speed...'
            ${CRT} pull ${IMAGENAME}
        else
            echo 'INFO: ccutil image is present'
        fi
    fi
    
    if [ -z "${CCCONT}" ]
    then
        _ccutil_start
    fi
}

_ccutil_check_crt()
{
    if [ -z "${CRT}" ]
    then
        if rpm -qi podman &>/dev/null;
        then
            CRT=$(which podman)
        else
            # we could offer to run packagemanager install here, but that brings too much complexity across platforms
            echo 'ERROR: Please install podman and try to issue the command again (sudo dnf install -y podman)'
            return 1
        fi
    fi
}

_ccutil_install()
{
    echo 'INFO: Adding bccutil to your .bashrc, unless it is already present'
    LINE='CCFILE=${HOME}/.runccutil.sh;[ -f $CCFILE ] && source $CCFILE'
    grep -qxF "${LINE}" ${HOME}/.bashrc || echo "${LINE}" >> ${HOME}/.bashrc
}

_ccutil_start()
{
    echo 'INFO: checking if ccutil container is running, will start if not, that could take a few seconds'
    if [ -z "${CCCONT}" ]
    then
        podmanarray=($(${CRT} container inspect ccutil --format '{{.Id}} {{.State.Status}}'))
        # array will be filled with
        # 0 = container id
        # 1 = state of container
        if [[ ${#podmanarray[@]} -eq 0 ]]
        then
            ${CRT} run --privileged --ulimit host -d -v ${HOME}:/docs:rw --name ccutil ${IMAGENAME}
            echo 'INFO: ccutil container is running'
        else
            if [[ ${podmanarray[1]} == running ]]
            then
                CCCONT=${podmanarray[0]}
            else
                if [[ ${podmanarray[1]} == configured ]]
                then
                    echo 'INFO: Container already present, trying to start it'
                    ${CRT} start ccutil
                    # if starting an already existing but non-running container fails, we blow it away and start from scratch
                    if [ $? -gt 0 ]
                    then
                        ${CRT} rm -f ccutil
                    fi
                else
                    echo 'WARNING: There was some problem with the existing container, had to be shut down, trying to restart container again'
                    _ccutil_shutdown
                fi
               
                _ccutil_start
            fi
        fi
    fi
}

_ccutil_update()
{
    \curl -s file.rdu.redhat.com/~ihorvath/runccutil.sh -o ${HOME}/.runccutil.sh
    source ${HOME}/.runccutil.sh
    echo 'INFO: new version of bccutil tools fetched and reloaded'
}

_ccutil_update_image()
{
    _ccutil_shutdown
    ${CRT} pull ${IMAGENAME}
    _ccutil_start
}

_ccutil_shutdown()
{
    _ccutil_check_crt
    echo 'INFO: Starting container shutdown, should take just a few seconds...'
    ${CRT} stop ccutil
    ${CRT} rm ccutil
    CCCONT=''
    echo 'INFO: Container stopped.'
}

_ccutil_usage()
{
    printf "%b" "
Usage

  bccutil           run without options in any folder with master.adoc to start a compile

  -h|--help            what you are reading right now
  -i|--install         add the script to your .bashrc, so next shell session bccutil is already available
  -u|--update          pull new version of control script
  -v|--version         current version of the helper tool
  --shutdown        stops the container, you can use this when you don't need ccutil anymore

  Additionally if you want to override the default command( which is 'ccutil compile --lang=en-US) you can:
  Just type:
    bccutil compile <any options here that you wish, --lang=de-DE --format pdf>
    or
    bccutil translate <--lang US ES>

  You can also add --open to it, like this:
    bccutil compile --lang=en-US --format pdf --open
  and if your xdg-open is set up properly, then it should open a browser for html-single and some kind of
  pdf viewer for pdfs

  Experimental feature is calling publican:
    bccutil publican <all the flags that you wish to use>

"
}

bccopen()
{
    if [ -d build/ ]
    then
	build_folder="build/tmp/"
    elif [ -d tmp/ ]
    then
	build_folder="tmp/"
    fi

    if [ -z "${build_folder}" ]
    then
	echo "ERROR: build or tmp folder is not present"
	return 5
    fi

    if [[ $2 =~ "pdf" ]]
    then
        name=$(ls ${build_folder}/${1}/pdf/*pdf|head -1)
    fi
    if [[ $2 =~ "html-single" ]]
    then
        name=${build_folder}/${1}/${2}/index.html
    fi

    xdg-open ${name}
}

bccutil()
{
    if ! (( ${EUID:-0} || "$(id -u)" ))
    then
        echo 'ERROR: Running as root is not supported'
        return 7
    fi
    
    local DEFAULT_CMD='compile --lang=en-US'

    OPENAFTER=no
    OPENAS=html-single
    OPENLANG=en-US

    set -- ${1:-$DEFAULT_CMD} ${@:2:$#}

    case "$1" in
        (-h|--help)
            _ccutil_usage
            return 0
            ;;
        (--shutdown)
            _ccutil_shutdown
            return 0
            ;;
        (-u|--update)
            _ccutil_update
            echo 'INFO: bccutil command updated'
            return 0
            ;;
        (--imageupdate)
            _ccutil_update_image
            echo 'INFO: bccutil image updated and restarted'
            return 0
            ;;
        (-i|--install)
            _ccutil_install
            return 0
            ;;
        (-v|--version)
            echo 'bccutil 0.13beta'
            return 0
            ;;
        (compile)
            CMD='ccutil compile'
            shift
            PRMS=( "$@" )
            ;;
        (translate)
            CMD='ccutil translate'
            shift
            PRMS=( "$@" )
            ;;
        (clean)
            CMD='ccutil clean'
            shift
            PRMS=( "$@" )
            ;;
        (publican)
            CMD=''
            PRMS=( "$@" )
            ;;
        (-*)
            echo "'$1' is not a known flag, please see -h or --help for valid options"
            return 1
            ;;
        (*)
            echo "'$1' is not understood, please see -h/--help for valid commands"
            return 2
            ;;
    esac

    if [ -z "${CCCONT}" ]
    then
        _ccutil_check_ready
    fi

    if [ "${PWD}" == "${HOME}" ]
    then
        echo 'WARNING: Are you sure you have docs in your home folder? Please cd to a folder where there is a master.adoc or publican.cfg present and try again'
    else
        for idx in ${!PRMS[@]}; do
            if [[ ${PRMS[$idx]} == "--open" ]]
            then
                OPENAFTER=yes
            fi
            # TODO: could be refactored so the whole array gets checked once for substr
            if [[ ${PRMS[$idx]} =~ "pdf" ]]
            then
                OPENAS=pdf
            fi
        done

        PRMS=("${PRMS[@]/--open/}")
        # ${CRT} exec -w /docs/${PWD/${HOME}\/} ccutil ${CMD} ${PRMS[@]}
        ${CRT} exec -w /docs${PWD/${HOME}\/} ccutil ${CMD} ${PRMS[@]}

        if [[ "${OPENAFTER}" == "yes" ]]
        then
            bccopen ${OPENLANG} ${OPENAS}
        fi
    fi
}
