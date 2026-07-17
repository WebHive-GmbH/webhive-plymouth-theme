## Plymouth Theme for Webhive GmbH

*webhive-plymouth-themne* is a theme for Plymouth, the boot splash tool for Linux. It's designed with Linux Mint in mind, but can be used in any installation that uses Plymouth.

Here you can see how it will look like (without the animations):

![semitransparent buildings before a blue background with three yellow honeycombs and some lettering](./screenshot.png)

## How to install the theme

From the terminal, run the install script:

    sudo ./install.sh

## How to uninstall the theme

From the terminal, run this command:

    sudo /usr/share/plymouth/themes/webhive-plymouth-themne/uninstall.sh

## How to preview the theme

After installing, you can preview the theme without having to reboot. Just run this command from the terminal:

    sudo /usr/share/plymouth/themes/webhive-plymouth-themne/preview.sh

It runs for 5 seconds by default. You can optionally specify the number of seconds to run the preview:

    sudo /usr/share/plymouth/themes/webhive-plymouth-themne/preview.sh 10

#### Note: previewing the theme requires *plymouth-x11*. To install the package:

    sudo apt-get install plymouth-x11


## License

Copyright (C) 2026 Manuel Manhart

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
