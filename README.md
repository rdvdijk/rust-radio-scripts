# Rust Radio scripts

This is a collection of bash scripts that I (@rdvdijk) use on the
Rust Radio server. Most of the scripts relate to the maintenance 
of FLAC shows.

## flac-rename.sh

Rename the FLAC files in the current folder according to the
[etree.org naming standard](http://wiki.etree.org/index.php?page=NamingStandards).
This script assumes that the folder itself has already been renamed
accordingly.

Alias: `flacrn`

## flac-tagger.sh

Tags FLAC files using an infofile that contains show information
and song titles. This script requires
[a specific fork](https://github.com/rdvdijk/flactagger/tree/combined-album)
of the `flactagger.rb` Ruby script, originally written by Tochiro.

Alias: `ft`

## flac-tagger-folders.sh

Runs `flac-tagger.sh` in every sub-subfolder of the current folder,
using the shortest `.txt` filename in each folder as infofile. Asks
for confirmation per folder.

## flac-create-ffp.sh

Create a `.ffp.txt` file of FLAC fingerprints in the current folder.

Alias: `ffp`

## flac-length.sh

Print the length of a set of FLAC files in [H:MM:SS] format.

To print the length of 'disks', these scripts can be used:

* flac-length-d1.sh
* flac-length-d2.sh
* flac-length-d3.sh

Alias: `dlen`

## flac-to-mp3.sh

Convert the FLAC files in the current directory to MP3 files.

Alias: `flac2mp3`

## remove-checksums.sh

Remove the `ffp`, `md5`, `fingerprint` and `st5` checksums in the
current folder.

Alias: `rmchecksums`

## wav-to-16bit-44khz.sh

Convert the `.wav` files in the current folder to 16-bit 44kHz
files.

Alias: `to1644`

## backup-infofile.sh

Rename a show infofile according to the etree.org naming standard,
and create a backup of the original.

Alias: `orig`

## flac-print-tags.sh

Print a table of FLAC tags in the current directory.

Alias: `pt`

## wav-tweak-fffe-header.sh

Replaces the `WAVE_FORMAT_EXTENSIBLE` header with `WAVE_FORMAT_PCM`,
to allow some code (like `ssrc_hp`) to work again.

Alias: `tweakwav`

## flac-24bit-folder-to-16bit.sh

Converts a folder of 24-bit FLAC files to 16-bit. This script uses
a few of the other scripts in this project.

Alias: `24to16`

## flac-tags.sh

Backs up FLAC Vorbis tags, which can then be restored. Useful to
restore tags after editing or converting a set of FLAC files.

Alias: `tags`


## cd-show.sh

Change to the folder of a show in `~/flac`, given its date. Asks which
folder to use if there are multiple versions of the show:

    cd-show.sh 2001-06-21

This script must be sourced to be able to change the current folder, so
it needs an alias:

    alias cd-show.sh='source /path/to/cd-show.sh'

## archive-show.sh

Move a show folder into its year folder in `~/flac`:

    archive-show.sh ny2001-06-21.rotterdam.dm.flac16

This moves the folder into `~/flac/ny2001.flac16/`. The script fails if
the year folder can't be determined or doesn't exist, or if it already
contains the show.
