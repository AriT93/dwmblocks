// Modify this file to change what commands output to your statusbar, and
// recompile using the make command.

/* buffer size for capturing output of the programs used for updating blocks */
#define CMDOUTLENGTH 150

/* DELIMITERENDCHAR must be less than 32.
 * At max, DELIMITERENDCHAR - 1 number of clickable blocks are allowed.
 * Raw characters larger than DELIMITERENDCHAR and smaller than ' ' in ASCII
   character set can be used for signaling color change in status.
 * The character corresponding to DELIMITERENDCHAR + 1 ('\x0b' when
   DELIMITERENDCHAR is 10) will switch the active colorscheme to the first one
   defined in colors array in dwm's config.h and so on.
 * If you wish to change DELIMITERENDCHAR, don't forget to update its value in
   dwm.c and color codes in your pathu programs. */
#define DELIMITERENDCHAR 10

/* delimiter specified as an array of characters
 * (don't remove DELIMITERENDCHAR at the end) */
static const char delimiter[] = {' ', '|', ' ', DELIMITERENDCHAR};

#include "block.h"

/* 1 interval = INTERVALs seconds, INTERVALn nanoseconds */
#define INTERVALs 1
#define INTERVALn 0

static Block blocks[] = {
    /*      pathu                                                   pathc
       interval        signal */
    {"/home/abturet/.config/dwmblocks/dwmblocks_updates_zenburn.sh", NULL, 3600, 1},
    {"/home/abturet/.config/dwmblocks/dwmblocks_notifications_zenburn.sh",
     "/home/abturet/.config/dwmblocks/dwmblocks_notifications_click.sh", 5, 2},
    {"/home/abturet/.config/dwmblocks/dwmblocks_cpu_zenburn.sh",
     "/home/abturet/.config/dwmblocks/dwmblocks_cpu_click.sh", 5, 3},
    {"/home/abturet/.config/dwmblocks/dwmblocks_mem_zenburn.sh", NULL, 10, 4},
    {"/home/abturet/.config/dwmblocks/dwmblocks_wlan_zenburn.sh", NULL, 10, 5},
    {"/home/abturet/.config/dwmblocks/dwmblocks_clock_zenburn.sh", NULL, 60, 6},
    {NULL} /* just to mark the end of the array */
};
