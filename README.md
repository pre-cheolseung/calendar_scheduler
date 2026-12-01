# Calendar Scheduler

An app for saving and viewing schedules by date and time.

- Flutter 3.47.7
- Dart 3.13.5

## Preparation

- Table Calendar plugin
- SQL, SQLite and Drift plugin

## Key Components

- TableCalendar
- PadLeft
- IntrinsicHeight
- FloatingActionButton
- ModalBottomSheet
- TextFormField
- MediaQuery
- SQLite
- Drift
- Code Generation

- REST API
- Dio

## Additional Components

- DateFormat

## Plugin

- dio: ^5.11.1
- drift: ^2.35.4
- drift_flutter: ^0.3.1
- get_it: ^9.3.0
- intl: ^0.20.3
- path: ^1.9.1
- path_provider: ^2.1.6
- provider: ^6.1.5+1
- table_calendar: ^3.3.0
- uuid: ^4.6.0
- build_runner: ^2.17.1
- drift_dev: ^2.35.3

## Features

- Click the Add Schedule button to open a new schedule form
- Create a new event by entering event information in the new form
- Tap a date to view the schedule for that specific day
- Check how many events are available on the selected date
- Schedules can be stored in an SQLite database or on a server

## 기능

- 일정 추가 버튼을 누르면 새로운 일정 폼 실행
- 새로운 일정 폼에 일정 정보를 입력해서 새로운 일정 생성
- 달력의 날짜를 눌러서 특정 날짜의 일정을 조회 가능
- 선택한 날짜에 몇 개의 일정이 있는지 확인 가능
- 일정을 SQLite 데이터베이스에 저장하거나 서버에 저장 가능
