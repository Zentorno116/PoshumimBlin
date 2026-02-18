# PoshumimBlin


### Запуск контейнера. В WSL или WSL2

#### Сборка контейнера
`docker build -t name .`

#### Запуск контейнера
`docker run -v $(pwd):/opt/poshumim --env-file=.env" --gpus=all -e TZ=Europe/Moscow -itd cost-prediction /bin/bash `
 
#### Вход в контейнер
`docker exec -it poshumim /bin/bash`


### Работа с библиотеками poerty

#### Добавить библиотеку
`poetry add [lib]`
`poetry remove [lib]`


#### Подключение к контейнеру
    В общем случае лучше подключаться с помощью vscode к локальному контейнеру. (Кнопка слева снизу).