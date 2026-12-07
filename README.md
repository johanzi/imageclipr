## imageclipr

RStudio Addin: Copy images from clipboard into RMarkdown .Rmd files.

I modified the original (https://github.com/Toniiiio/imageclipr) so that the images are created in a subdirectory `images` so that the Markdown is not swarmed by images files. I also changed the default name of the files to a shorter name `img_[running number].png`.

## Installation

`devtools::install_github('johanzi/imageclipr')`

## Dependencies

R packages `library(rstudioapi)`,  (`library(rmarkdown)` for markdown files)

For linux [xclip](https://github.com/astrand/xclip) is required.
For debian, ubuntu,... install it with:

```
sudo apt-get install xclip 
```

## Technical walkthrough

(highlevel): https://stackoverflow.com/questions/55541345/copy-and-paste-an-image-from-clipboard-to-rmarkdown-rmd-code

## Usage

### Select the addin

![](images/img_1.png)

### Adding a keyboard shortcut (Recommended)

In RStudio go to Tools - Modify Keyboard Shortcuts...

![](images/img_2.png)

Working on Windows, the best combo is the Win+Shift+S to make a snapshot and Ctrl+B to integrate the snapshot in your markdown.

If you are too lazy to create a specific keyboard to "Paste Image to Rmd file", the combo Ctrl+Shit+P is giving you access to all Addins commands and then you can start writing "Paste" to find the "Paste Image to Rmd file" command. Most used command will appear on the top so it should be two clicks away on the next iteration.

![](images/img_4.png)


# Clean up unused images

I added a addin function to remove the images in `images/` that are not in the markdown. One needs to open the Addins icon and click on `Clean unused images`. A prompt will appear to ask for confirmation before deletion.

![](images/img_5.png)

If some images are present in `/images` but not in the markdown, a confirmation message will show up:

![](images/img_7.png)

If no images are unusued, the following pop-up message will show up:

![](images/img_6.png)


# To do

- Add a addin that cleans up the `images/` directory of all images that are not in the markdown. => Done, tested on Windows but still not on Linux
- Check if my modifications are working on Linux (tested only on Windows so far) => Done, works fine but need to install xclip first


# Authors

Original author:
* **Tonio Liebrand** - [Toniiiio](https://github.com/Toniiiio)

Updates in this fork
* **Johan Zicola** - [johanzi](https://github.com/johanzi)


# License

This project is licensed under a not so well defined licence - see the [LICENSE](LICENSE) file for details

