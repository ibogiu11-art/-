#\!/bin/bash
BG=$(base64 -i image/bg.jpg)
IMG1=$(base64 -i image/1.png)
IMG2=$(base64 -i image/2.png)
IMG3=$(base64 -i image/3.png)
IMG4=$(base64 -i image/4.png)

sed -e "s|image/bg.jpg|data:image/jpeg;base64,${BG}|" \
    -e "s|image/1.png|data:image/png;base64,${IMG1}|" \
    -e "s|image/2.png|data:image/png;base64,${IMG2}|" \
    -e "s|image/3.png|data:image/png;base64,${IMG3}|" \
    -e "s|image/4.png|data:image/png;base64,${IMG4}|" \
    index.html > navigation-demo-standalone.html

echo "Done\! File size:"
ls -lh navigation-demo-standalone.html
