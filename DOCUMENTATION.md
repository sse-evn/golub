# EchoZero Backend — Полная техническая документация

> **Стек:** Go 1.24 · PostgreSQL + PostGIS · gorilla/mux · gorilla/websocket · JWT (HS256) · AES-256-GCM · bcrypt

---

## 1. Конфигурация (.env)

| Переменная | Описание |
|---|---|
| `JWT_SECRET` | Секрет для подписи JWT (HS256) |
| `PORT` | Порт HTTP-сервера (по умолчанию `1515`) |
| `DATABASE_URL` | PostgreSQL connection string |
| `MESSAGE_ENCRYPTION_KEY_B64` | Base64-ключ 32 байта для AES-256-GCM шифрования сообщений |

---

## 2. Аутентификация

Все защищённые эндпоинты требуют заголовок:
```
Authorization: Bearer <JWT_TOKEN>
```

JWT содержит `user_id` (int64) и `username` (string), срок — 7 дней.

WebSocket-соединения передают токен через query-параметр `?token=<JWT>`.

---

## 3. REST API Endpoints

Базовый путь: `/api`

### 3.1 Публичные

| Метод | Путь | Описание |
|---|---|---|
| `GET` | `/api/` | Health-check, возвращает `200 OK` |
| `POST` | `/api/register` | Регистрация |
| `POST` | `/api/login` | Авторизация |

#### POST /api/register
```json
// Request
{ "username": "string (3-30)", "password": "string (6-100)" }
// Response: 201 Created (без тела)
// Ошибки: 400, 409 (дубликат username)
```

#### POST /api/login
```json
// Request
{ "username": "string", "password": "string" }
// Response 200:
{
  "message": "Вход выполнен успешно",
  "user": { "id": 1, "username": "...", "display_name": "...", "bio": "...", "avatar_url": "...", "is_verified": false, "is_online": false },
  "token": "eyJhbGci..."
}
```

---

### 3.2 Профиль (🔐 JWT)

| Метод | Путь | Описание |
|---|---|---|
| `GET` | `/api/users/{id}` | Профиль пользователя по ID |
| `PUT` | `/api/users/me` | Обновить свой профиль |
| `POST` | `/api/users/me/avatar` | Загрузить аватар (multipart, поле `avatar`) |
| `PUT` | `/api/users/me/fcm` | Обновить FCM-токен |
| `GET` | `/api/users/search?q=...` | Поиск пользователей по username/display_name |
| `GET` | `/api/users/contacts` | Список контактов (пользователи из бесед) |

#### PUT /api/users/me
```json
{ "display_name": "Имя (до 66 симв.)", "bio": "О себе (до 300 симв.)" }
// Response: 200 OK
```

#### POST /api/users/me/avatar
```
Content-Type: multipart/form-data
Field: avatar (файл, макс ~10МБ)
// Response 200:
{ "avatar_url": "/uploads/avatars/1.jpg" }
```

#### GET /api/users/search?q=term
```json
// Response 200:
[{ "id": 2, "username": "...", "display_name": "...", "bio": "...", "avatar_url": "...", "is_verified": false }]
```

---

### 3.3 Беседы (🔐 JWT)

| Метод | Путь | Описание |
|---|---|---|
| `GET` | `/api/conversations` | Мои беседы (с preview последнего сообщения) |
| `POST` | `/api/conversations` | Создать / найти 1-на-1 беседу |
| `GET` | `/api/conversations/{id}/messages` | Сообщения беседы (расшифрованные) |
| `DELETE` | `/api/conversations/{id}` | Покинуть беседу |
| `POST` | `/api/conversations/{id}/read` | Пометить прочитанным |

#### GET /api/conversations
```json
// Response 200:
[{
  "conversation_id": 1,
  "partner_id": 2,
  "partner_username": "bob",
  "partner_display_name": "Bob",
  "partner_avatar_url": "/uploads/avatars/2.jpg",
  "partner_is_verified": false,
  "last_message_text": "Привет!",
  "last_message_timestamp": 1716800000,
  "unread_count": 3
}]
```

#### POST /api/conversations
```json
// Request
{ "participant_id": 2 }
// Response 200:
{ "id": 1 }
```

#### GET /api/conversations/{id}/messages
```json
// Response 200:
[{
  "id": 10,
  "conversation_id": 1,
  "sender_id": 1,
  "text": "Расшифрованный текст",
  "voice_url": null,
  "is_deleted": false,
  "timestamp": 1716800000
}]
```

---

### 3.4 Сообщения (🔐 JWT)

| Метод | Путь | Описание |
|---|---|---|
| `PUT` | `/api/messages/{id}` | Редактировать сообщение (только автор) |
| `DELETE` | `/api/messages/{id}` | Удалить сообщение (мягко, только автор) |
| `POST` | `/api/conversations/{id}/voice` | Отправить голосовое (multipart, поле `voice`) |
| `POST` | `/api/conversations/{id}/photo` | Отправить фото (multipart, поле `photo`) |

#### PUT /api/messages/{id}
```json
{ "text": "Новый текст (1-2000 симв.)" }
// Response: 200 OK
```

#### POST /api/conversations/{id}/voice
```
Content-Type: multipart/form-data
Field: voice (аудиофайл, макс ~20МБ)
// Response 200:
{ "id": 15, "conversation_id": 1, "sender_id": 1, "voice_url": "/uploads/voice/...", "timestamp": 1716800000, "is_deleted": false }
```

#### POST /api/conversations/{id}/photo
```
Content-Type: multipart/form-data
Field: photo (jpg/jpeg/png/gif/webp, макс ~20МБ)
// Response 200:
{ "id": 16, "conversation_id": 1, "sender_id": 1, "image_url": "/uploads/photos/...", "timestamp": 1716800000, "is_deleted": false }
```

---

### 3.5 Друзья (🔐 JWT)

| Метод | Путь | Описание |
|---|---|---|
| `GET` | `/api/friends` | Список друзей |
| `DELETE` | `/api/friends` | Удалить друга |
| `POST` | `/api/friends/requests` | Отправить заявку в друзья |
| `GET` | `/api/friends/requests/incoming` | Входящие заявки |
| `GET` | `/api/friends/requests/outgoing` | Исходящие заявки |
| `POST` | `/api/friends/requests/respond` | Принять/отклонить заявку |

#### POST /api/friends/requests
```json
{ "to_user_id": 5, "message": "Привет!" }
// Response: 201 Created
```

#### POST /api/friends/requests/respond
```json
{ "request_id": 3, "action": "accept" }
// action: "accept" | "reject"
// Response: 200 OK
```

#### DELETE /api/friends
```json
{ "friend_id": 5 }
// Response: 200 OK
```

#### GET /api/friends
```json
[{ "id": 5, "username": "...", "display_name": "...", "is_online": true, "last_seen": "..." }]
```

---

### 3.6 Геолокация и приватность (🔐 JWT)

| Метод | Путь | Описание |
|---|---|---|
| `GET` | `/api/location/privacy` | Настройки приватности локации |
| `PATCH` | `/api/location/privacy` | Обновить настройки приватности |
| `PUT` | `/api/location/allow` | Заменить allow-list (для режима `selected`) |

#### PATCH /api/location/privacy
```json
{
  "mode": "friends",
  "precise": true,
  "delay_seconds": 0
}
// mode: "off" | "friends" | "selected" | "ghost"
// delay_seconds: 0..86400
```

#### PUT /api/location/allow
```json
{ "friend_ids": [5, 8, 12] }
```

---

### 3.7 Места / Geofences (🔐 JWT)

| Метод | Путь | Описание |
|---|---|---|
| `GET` | `/api/places` | Список моих мест |
| `POST` | `/api/places` | Создать место |
| `PATCH` | `/api/places/{id}` | Обновить место |
| `DELETE` | `/api/places/{id}` | Удалить место |

#### POST /api/places
```json
{ "title": "Дом", "lat": 51.128, "lon": 71.430, "radius_m": 100 }
// Response: { "id": 1 }
```

---

### 3.8 Статические файлы

| Путь | Описание |
|---|---|
| `/uploads/avatars/*` | Аватары пользователей |
| `/uploads/voice/*` | Голосовые сообщения |
| `/uploads/photos/*` | Фото-сообщения |

---

## 4. WebSocket — Чат

### Подключение

```
ws(s)://HOST/ws?token=JWT_TOKEN&conversation_id=CONV_ID
```

Сервер проверяет JWT и участие пользователя в беседе. При ошибке — HTTP 400/401/403.

### Heartbeat
- Сервер: Ping каждые 50 сек
- Клиент: должен отвечать Pong
- Read deadline: 60 сек (сбрасывается при Pong)

### Клиент → Сервер: Текстовое сообщение
```json
{
  "text": "Привет!"
}
```
Максимум 4096 символов. Сервер шифрует AES-256-GCM, сохраняет в БД, рассылает всем участникам.

### Сервер → Клиент: Broadcast сообщение
```json
{
  "id": 123,
  "conversation_id": 1,
  "sender_id": 2,
  "text": "Привет!",
  "image_url": null,
  "voice_url": null,
  "is_deleted": false,
  "timestamp": 1716800000,
  "sender_username": "bob"
}
```

### Клиент → Сервер: Вызов (call signaling через чат-WS)

#### call_request
```json
{
  "type": "call_request",
  "conversation_id": 1,
  "from_user_id": 1,
  "to_user_id": 2,
  "has_video": true
}
```

#### call_ready
```json
{
  "type": "call_ready",
  "conversation_id": 1,
  "from_user_id": 2,
  "to_user_id": 1
}
```

#### call_reject
```json
{
  "type": "call_reject",
  "conversation_id": 1,
  "from_user_id": 2,
  "to_user_id": 1,
  "reason": "busy"
}
```

Сервер маршрутизирует эти сигналы конкретному `to_user_id` в той же комнате.

---

## 5. WebSocket — Call Signaling

### Подключение

```
ws(s)://HOST/ws/call?token=JWT_TOKEN
```

Отдельный хаб (`CallHub`), один клиент на `user_id`. Не привязан к `conversation_id`.

### Heartbeat
- Ping: 50 сек
- Read deadline: 60 сек

### Поддерживаемые типы сообщений

| type | Направление | Описание |
|---|---|---|
| `call_request` | Клиент→Сервер→Клиент | Запрос звонка |
| `call_ready` | Клиент→Сервер→Клиент | Готовность к звонку |
| `call_reject` | Клиент→Сервер→Клиент | Отклонение звонка |
| `hangup` | Клиент→Сервер→Клиент | Завершение звонка |

Формат `call_request`, `call_ready`, `call_reject` — такой же как в разделе 4.

#### hangup
```json
{
  "type": "hangup",
  "conversation_id": 1,
  "from_user_id": 1,
  "to_user_id": 2
}
```

Сервер валидирует `from_user_id == claims.UserID`, пересылает `to_user_id`.

---

## 6. WebSocket — WebRTC Signaling

### Подключение

```
ws(s)://HOST/ws/webrtc?token=JWT_TOKEN
```

Отдельный хаб (`WebRTCHub`), для обмена SDP offer/answer и ICE candidates.

### Heartbeat
- Ping: 50 сек
- Read deadline: 180 сек

### Клиент → Сервер → Клиент

```json
{
  "type": "offer",
  "conversation_id": 1,
  "from_user_id": 1,
  "to_user_id": 2,
  "sdp": "v=0\r\n...",
  "candidate": "",
  "sdp_mid": "",
  "sdp_mline_index": 0
}
```

| type | Описание |
|---|---|
| `offer` | SDP offer (caller→callee) |
| `answer` | SDP answer (callee→caller) |
| `ice` | ICE candidate |
| `hangup` | Завершение звонка |

Поля `sdp`, `candidate`, `sdp_mid`, `sdp_mline_index` заполняются в зависимости от `type`.

---

## 7. Поток звонка (полная последовательность)

```
Caller                          Server                         Callee
  |                                |                              |
  |-- [/ws/call] call_request ---->|------- call_request -------->|
  |                                |                              |
  |<------ call_ready -------------|<----- call_ready ------------|
  |                                |                              |
  |== [/ws/webrtc] Подключение ====|====== Подключение ===========|
  |                                |                              |
  |-- offer (SDP) ---------------->|-------- offer (SDP) -------->|
  |                                |                              |
  |<--------- answer (SDP) --------|<------- answer (SDP) --------|
  |                                |                              |
  |-- ice candidate ------------->>|------>> ice candidate ------>|
  |<<------------- ice candidate --|<<------ ice candidate -------|
  |                                |                              |
  |====== P2P Media Stream (WebRTC) ==============================|
  |                                |                              |
  |-- hangup --------------------->|---------- hangup ----------->|
```

---

## 8. Схема базы данных (PostgreSQL)

### users
```sql
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  username TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  display_name TEXT,
  bio TEXT,
  avatar_url TEXT,
  fcm_token TEXT,
  is_verified BOOLEAN DEFAULT FALSE,
  verified_at TIMESTAMP,
  is_online BOOLEAN DEFAULT FALSE,
  last_seen TIMESTAMP,
  is_bot BOOLEAN DEFAULT FALSE,
  bot_token TEXT UNIQUE,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### conversations & participants
```sql
CREATE TABLE conversations (
  id BIGSERIAL PRIMARY KEY
);

CREATE TABLE conversation_participants (
  conversation_id BIGINT REFERENCES conversations(id) ON DELETE CASCADE,
  user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  joined_at TIMESTAMP DEFAULT NOW(),
  last_read_message_id BIGINT DEFAULT 0,
  PRIMARY KEY (conversation_id, user_id)
);
```

### messages
```sql
CREATE TABLE messages (
  id BIGSERIAL PRIMARY KEY,
  conversation_id BIGINT NOT NULL,
  sender_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  text TEXT,                    -- открытый текст (legacy)
  encrypted_text TEXT,          -- AES-256-GCM зашифрованный текст (base64)
  image_url TEXT,
  voice_url TEXT,
  is_deleted BOOLEAN DEFAULT FALSE,
  timestamp TIMESTAMP NOT NULL, -- хранится как TIMESTAMP, клиенту отдаётся как Unix epoch
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### message_statuses
```sql
CREATE TABLE message_statuses (
  message_id BIGINT REFERENCES messages(id) ON DELETE CASCADE,
  user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  status TEXT NOT NULL,  -- "delivered" | "read"
  updated_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (message_id, user_id)
);
```

### friend_requests
```sql
CREATE TABLE friend_requests (
  id BIGSERIAL PRIMARY KEY,
  from_user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  to_user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending',  -- pending/accepted/rejected/canceled
  message TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
-- Уникальность: одна pending заявка на пару
CREATE UNIQUE INDEX uq_friend_requests_pair_pending
ON friend_requests (LEAST(from_user_id, to_user_id), GREATEST(from_user_id, to_user_id))
WHERE status = 'pending';
```

### friendships
```sql
CREATE TABLE friendships (
  id BIGSERIAL PRIMARY KEY,
  user_a_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  user_b_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT now()
);
CREATE UNIQUE INDEX uq_friendships_pair
ON friendships (LEAST(user_a_id, user_b_id), GREATEST(user_a_id, user_b_id));
```

### friend_tracking_settings
```sql
CREATE TABLE friend_tracking_settings (
  user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  friend_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  notify_online BOOLEAN DEFAULT TRUE,
  notify_offline BOOLEAN DEFAULT FALSE,
  notify_location BOOLEAN DEFAULT TRUE,
  notify_places BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  PRIMARY KEY (user_id, friend_id)
);
```

### location_privacy
```sql
CREATE TABLE location_privacy (
  user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  mode TEXT NOT NULL DEFAULT 'friends',  -- off/friends/selected/ghost
  precise BOOLEAN NOT NULL DEFAULT TRUE,
  delay_seconds INT NOT NULL DEFAULT 0,  -- 0..86400
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

### location_share_allow
```sql
CREATE TABLE location_share_allow (
  user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  friend_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT now(),
  PRIMARY KEY (user_id, friend_id)
);
```

### user_locations (live)
```sql
CREATE TABLE user_locations (
  user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  lat DOUBLE PRECISION NOT NULL,
  lon DOUBLE PRECISION NOT NULL,
  accuracy_m REAL NOT NULL,
  speed_mps REAL,
  heading_deg REAL,
  altitude_m REAL,
  battery_pct INT,
  source TEXT NOT NULL DEFAULT 'gps',  -- gps/network
  point geography(Point, 4326),        -- PostGIS
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

### user_location_history
```sql
CREATE TABLE user_location_history (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  lat DOUBLE PRECISION NOT NULL,
  lon DOUBLE PRECISION NOT NULL,
  accuracy_m REAL NOT NULL,
  speed_mps REAL,
  heading_deg REAL,
  source TEXT NOT NULL DEFAULT 'gps',
  point geography(Point, 4326),
  recorded_at TIMESTAMPTZ DEFAULT now()
);
```

### places (geofences)
```sql
CREATE TABLE places (
  id BIGSERIAL PRIMARY KEY,
  owner_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  lat DOUBLE PRECISION NOT NULL,
  lon DOUBLE PRECISION NOT NULL,
  radius_m REAL NOT NULL,  -- 0..50000
  center geography(Point, 4326),
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

### place_events & user_place_state
```sql
CREATE TABLE place_events (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
  place_id BIGINT REFERENCES places(id) ON DELETE CASCADE,
  type TEXT NOT NULL,  -- arrive/leave
  at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE user_place_state (
  user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  place_id BIGINT REFERENCES places(id) ON DELETE SET NULL,
  entered_at TIMESTAMPTZ,
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

---

## 9. Шифрование сообщений

- **Алгоритм:** AES-256-GCM
- **Ключ:** 32 байта, передаётся через `MESSAGE_ENCRYPTION_KEY_B64` (base64)
- **Процесс:** `plaintext → AES-GCM Seal (nonce + ciphertext) → base64 → encrypted_text в БД`
- **Дешифровка:** `base64 → split nonce/ciphertext → AES-GCM Open → plaintext`
- Все текстовые сообщения шифруются при записи, дешифруются при чтении через API

---

## 10. Структура проекта

```
echzero/
├── cmd/main.go                          # Точка входа
├── internal/
│   ├── config/config.go                 # Загрузка .env
│   ├── server/server.go                 # HTTP-сервер + graceful shutdown
│   ├── logger/logger.go                 # Логгер
│   ├── middleware/
│   │   ├── jwt_middleware.go            # JWT авторизация (Header)
│   │   └── logging_middleware.go        # HTTP request logging
│   ├── models/
│   │   ├── models.go                    # Все модели данных
│   │   └── websocket_payloads.go        # (закомментировано, дубли)
│   ├── db/
│   │   ├── db.go                        # PostgreSQL подключение
│   │   ├── migrate/migrate.go           # Программные миграции
│   │   └── migrations/                  # SQL миграции
│   └── api/
│       ├── v1/handlers/
│       │   ├── common.go                # Env struct, helpers
│       │   ├── auth.go                  # Register, Login
│       │   ├── profile.go              # GetUserProfile, UpdateMyProfile
│       │   ├── conversations.go         # CRUD беседы и сообщения
│       │   ├── uploads.go               # Avatar, Voice, Photo upload
│       │   ├── search.go                # Поиск пользователей
│       │   ├── users.go                 # Контакты
│       │   ├── friends_location.go      # Friends + Location + Places
│       │   └── routes/routes.go         # Маршрутизация
│       └── ws/
│           ├── hub.go                   # Chat Hub + WebRTC serve
│           ├── client.go                # WS клиент (read/write pump)
│           ├── handlers.go              # ServeWs + Location update
│           ├── call_hub.go              # Call signaling hub
│           ├── call_ws.go               # Call WS endpoint
│           └── webrtc_hub.go            # WebRTC signaling hub
├── pkg/
│   ├── jwt/jwt.go                       # JWT генерация/парсинг
│   └── crypto/encryptor.go              # AES-256-GCM
├── uploads/                             # Статические файлы
├── build.sh                             # Build + deploy скрипт
└── .env                                 # Конфигурация
```

---

## 11. Запуск

```bash
# 1. PostgreSQL — создать БД и выполнить миграции из internal/db/migrations/

# 2. Настроить .env
JWT_SECRET="your-secret"
PORT=1515
DATABASE_URL=postgres://user:pass@localhost:5432/dbname?sslmode=disable
MESSAGE_ENCRYPTION_KEY_B64="base64-encoded-32-bytes"

# 3. Запуск
go run cmd/main.go

# 4. Сборка + деплой
bash build.sh
```

---

## 12. WebSocket payloads (Zenly-like, запланированные)

Определены в моделях, но пока не все подключены к WS хабу:

| Payload | type | Направление | Описание |
|---|---|---|---|
| `WsLocationUpdatePayload` | `loc_update` | Клиент→Сервер | Обновление геолокации |
| `WsFriendPresencePayload` | `friend_presence` | Сервер→Клиент | Онлайн/оффлайн друга |
| `WsFriendLocationPayload` | `friend_loc` | Сервер→Клиент | Координаты друга |
| `WsPlaceEventPayload` | `place_event` | Сервер→Клиент | Arrive/leave из геозоны |
| `WsFriendRequestPayload` | `friend_request` | Сервер→Клиент | Новая заявка в друзья |
| `WsFriendRequestUpdatePayload` | `friend_request_update` | Сервер→Клиент | Статус заявки изменён |

#### loc_update (клиент → сервер)
```json
{
  "type": "loc_update",
  "lat": 51.128,
  "lon": 71.430,
  "accuracy_m": 10.5,
  "speed_mps": 1.2,
  "heading_deg": 180.0,
  "altitude_m": 350.0,
  "battery_pct": 85,
  "source": "gps"
}
```
