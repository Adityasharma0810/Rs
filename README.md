# RaahSetu · Shared freight for senders and drivers

A grower has 100 kg of flowers to send to market. A driver heading that way has 100 kg of spare capacity. RaahSetu checks whether the flowers fit alongside the existing load and whether both deliveries can arrive on time. The grower can share the trip cost, and the driver can earn from space that would otherwise go unused.

**Experimental 1** runs on Android and Flutter Web. The interface supports English, Hindi and Kannada. Voice Saathi lets people describe a shipment in their own words, review the details and follow the delivery without typing every field.

[Five-minute walkthrough](docs/RaahSetu_5_Minute_Hackathon_Demo.md) · [Try the app](#try-the-app) · [Voice Saathi](#voice-saathi) · [Route optimization](#route-optimization) · [Local setup](#local-setup) · [Deployment](#deployment) · [Tests](#tests) · [Troubleshooting](#troubleshooting)

## Try the app

| Role | What you can do |
| --- | --- |
| **Sender** | Post a shipment, set a pickup window and deadline, choose whether to share space, review the estimate, edit eligible requests, track progress and share a receipt. |
| **Driver** | Register a vehicle, claim eligible loads, compare route proposals, check return cargo, share driver details and confirm pickup and delivery. |

### Sign in or create an account

1. Choose a language and select **I need to move goods** or **I drive a goods vehicle**.
2. Enter your email, password and an Indian mobile number. Use ten digits or include the `+91` prefix.
3. Tap **Get OTP**. Check the last four digits of the number, enter the six digits displayed on screen and select **Sign in** or **Sign up**.
4. Confirm your email if prompted. Complete your profile the first time you sign in.

The six-digit code is generated and checked on the device. Supabase authenticates the email and password. The mobile field is local to this step and does not establish phone ownership. Production phone verification would require a separate verification service.

### Follow one shipment

Use two test accounts to see both sides of the same booking. Start with a registered vehicle and compatible pickup and delivery windows.

| Step | Screen | What to check |
| --- | --- | --- |
| 1. Post | Sender → **Post a Freight Request** | Enter the cargo, weight, locations and timing. Choose **Share truck space** for a pooled load. Review the estimate and send the request. |
| 2. Match | Driver → **Plan a journey** → **Save route and find loads** | Check stop order, vehicle capacity and the cost assigned to each shipment. Accept a suitable proposal. |
| 3. Plan the return | Driver → **Trips** → **Your return journey** | Look for compatible homeward cargo before starting the outbound trip. Availability depends on eligible shipments and the detour. |
| 4. Coordinate | Driver → **Share driver details** | Review the name, contact and vehicle information. Select the recipient and send the draft from WhatsApp or Messages. |
| 5. Hand over | Driver → **Start trip** → **Complete trip** | Enter the pickup code at collection and the separate delivery code at drop-off. Each transition affects all shipments attached to the trip. |
| 6. Share | Sender → **Requests** → delivered request → **View receipt** | Check the goods, weight and route. Choose **Share on WhatsApp** or **Copy details**. |

The four-digit trip codes are fixed for this build and masked during entry. These local checks are independent of account sign-in. The backend records the trip state. GPS movement and road incidents are simulated, earnings are illustrative, and a delivery receipt does not establish payment.

## Voice Saathi

Open **Ask Saathi**, select a language, allow microphone access and wait for **Listening…**. With an empty message field, try one of these requests.

| Sender | Driver |
| --- | --- |
| “Help me send 100 kilos of flowers from Tumakuru to Hoskote tomorrow.” | “Show me my trips.” |
| “Show me my requests.” | “Help me register a vehicle.” |

Pause when you finish speaking. Saathi sends a completed transcript once. If the recognizer only supplies partial text, Saathi waits for a correction before using the last words it received. Silence alone sends nothing. A pre-existing typed draft or an uncertain spoken confirmation stays available for review.

Use the speaker button to hear replies. Check names, weights and dates before confirming changes. **Undo** can reverse supported form edits. Availability of speech recognition and playback depends on the device, language support and connection.

## Route optimization

The [FastAPI optimization service](backend/app/optimization/service.py) uses [quantum-inspired simulated annealing](backend/app/optimization/simulated_annealing.py) on conventional CPUs. It explores alternative shipment groupings and stop sequences, checks capacity and time windows, and keeps each pickup ahead of its delivery. The driver reviews the proposed route before accepting it.

The [default configuration](backend/app/optimization/configuration.py) explores four candidate plans with a ceiling of 20,000 iterations and a 30-second time limit. The [cost allocator](backend/app/optimization/cost_allocator.py) divides estimated trip cost by each shipment’s weight multiplied by the distance it travels on board. It reconciles rounding so the shares add up to the trip total.

**What we measured.** Across three seeds in the [synthetic medium benchmark](backend/benchmarks/results/benchmark_results_20261206T182413Z.csv) with 25 shipments and five vehicles, the optimizer averaged 645 empty-return kilometres against 749 for the greedy baseline. That is about 14% fewer empty-return kilometres. Total route distance was higher and results varied across runs. These figures measure one simulation, and real-world cost savings still need field testing.

| API operation | Result |
| --- | --- |
| `POST /api/optimization/preview` | Evaluate selected shipments and vehicles without saving proposals. |
| `POST /api/optimization/runs` | Create proposals for review. |
| `GET /api/optimization/proposals/{trip_id}` | Inspect stops and estimated cost allocations. |
| `POST /api/optimization/reoptimize` | Reconsider affected plans. |

See the [Flutter integration guide](backend/docs/optimization/PHASE11_FLUTTER_INTEGRATION.md) for request and response details.

## Architecture

| Component | Responsibility |
| --- | --- |
| Flutter, Riverpod and GoRouter | Android and web screens, role-specific navigation, form state, speech input and playback. |
| Supabase Auth | Email and password authentication and user sessions. |
| FastAPI and SQLAlchemy | Validate tokens, enforce account permissions, manage freight operations and run the optimizer. |
| PostgreSQL | Store profiles, vehicles, shipments, bookings, trips, proposals and assistant records. |
| Lyzr agents and SuperFlow | Interpret sender and driver requests and prepare supported actions for confirmation. |

The device speech service may process audio online. The Flutter client sends the transcript to the assistant API. FastAPI validates the proposed action against the signed-in user’s role. The native app calls the configured backend origin, while the Vercel web build uses same-origin `/api/*` routes.

## Local setup

The Android workflow uses **Flutter 3.50.2** and **JDK 17**. The project requires Dart **3.14 or later in the 3.x series**. Install the Android SDK and platform tools and connect an emulator or USB debugging device. The backend setup below uses Python **3.12** and a Supabase project with a reachable PostgreSQL database.

~~~bash
flutter doctor -v
flutter doctor --android-licenses
~~~

### 1. Configure the backend

From the repository root, create a virtual environment and install the dependencies in [backend/requirements.txt](backend/requirements.txt). The root `requirements.txt` documents Flutter tooling. Keep your existing `.env` on subsequent runs.

**Windows PowerShell**

~~~powershell
Set-Location backend
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
~~~

**macOS or Linux**

~~~bash
cd backend
python3.12 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
test -f .env || cp .env.example .env
~~~

Set the following values in `backend/.env`.

| Setting | Value |
| --- | --- |
| `DATABASE_URL` | Your PostgreSQL connection string. Use the `postgresql+psycopg://` scheme with the host, port, and username shown by Supabase Connect. |
| `SUPABASE_URL` | The Supabase project URL. Use the same project in the Flutter configuration. |
| `AUTH_DEV_MODE` | Keep `false` for normal app sign-in. |

See the [backend environment template](backend/.env.example) for optional JWT, CORS, and assistant settings. Keep database credentials and signing secrets in the backend environment.

### 2. Initialize the schema and start the API

Run these commands from `backend/`. Run `manage_db.py` when setting up a fresh database or installing the SuperFlow callbacks. For a database with existing data, review the script and back up the database before updating its schema.

**Windows PowerShell**

~~~powershell
.\.venv\Scripts\python.exe manage_db.py
.\.venv\Scripts\python.exe -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
~~~

**macOS or Linux**

~~~bash
.venv/bin/python manage_db.py
.venv/bin/python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
~~~

| Local endpoint | Purpose |
| --- | --- |
| [/health](http://localhost:8000/health) | Checks that the API is responding. |
| [/health/db](http://localhost:8000/health/db) | Checks that the backend can connect to PostgreSQL. Look for `"database":"connected"`. |
| [/docs](http://localhost:8000/docs) | Opens the interactive OpenAPI documentation. |

### 3. Configure and launch Flutter

In a second terminal at the repository root, copy [`env.example.json`](env.example.json) to `env.json` using `Copy-Item env.example.json env.json` on PowerShell or `cp env.example.json env.json` on macOS or Linux.

| Key | Value |
| --- | --- |
| `SUPABASE_URL` | The same Supabase project URL as `backend/.env`. |
| `SUPABASE_ANON_KEY` | The project’s publishable or legacy anon key. |
| `API_BASE_URL` | The backend address the device can reach. See the options below. |

| Android setup | `API_BASE_URL` | Connection |
| --- | --- | --- |
| Emulator or USB phone with ADB forwarding | `http://localhost:8000` | Run `adb reverse tcp:8000 tcp:8000`. If multiple devices are connected, add `-s DEVICE_SERIAL` after `adb`. |
| Android Studio emulator using the host alias | `http://10.0.2.2:8000` | The emulator sends requests to the host’s loopback interface. |
| Phone on the same Wi-Fi network | `http://YOUR_COMPUTER_LAN_IP:8000` | Start Uvicorn with `--host 0.0.0.0` and allow port 8000 on your development network. |

The build embeds these values in the app. Use the publishable or anon key in `env.json` and keep service-role keys, database credentials, JWT secrets, and Lyzr credentials in `backend/.env`. Rebuild after changing `env.json`.

| Task | PowerShell | macOS or Linux |
| --- | --- | --- |
| Run the app | `.\start.ps1` | `bash ./start.sh` |
| Build a debug APK | `.\start.ps1 apk` | `bash ./start.sh apk` |
| Run Flutter tests | `.\start.ps1 test` | `bash ./start.sh test` |

Windows Command Prompt users can run `start.bat` with the same arguments. The launchers run `flutter pub get` and pass `--dart-define-from-file=env.json` when building or running the app. You can also run Flutter directly.

~~~bash
flutter pub get
flutter run --dart-define-from-file=env.json
~~~

The debug APK is written to `build/app/outputs/flutter-apk/app-debug.apk`. Install it on the connected device with `adb install -r build/app/outputs/flutter-apk/app-debug.apk`.

## Configure Saathi

The assistant is optional. Enable it on the backend when the Lyzr workspace is ready. The sender and driver feature flags are `ASSISTANT_REQUESTER_ENABLED` and `ASSISTANT_PORTER_ENABLED`.

The `voice-tool-call` SuperFlow routes requests by account role.

| Role | Supported actions |
| --- | --- |
| Sender | Create and cancel shipments. |
| Driver | Register vehicles, claim loads, run route optimization, and start or complete trips. |

Named HTTP Request nodes send action arguments to role-scoped Supabase callbacks with a short-lived ticket. The backend checks the callback and account permissions before showing a confirmation. The user can confirm in the app or say the confirmation word in the selected language.

For a deployment that uses the saved SuperFlow, configure the following settings in `backend/.env`.

~~~dotenv
ASSISTANT_ENABLED=true
ASSISTANT_WRITES_ENABLED=true
LYZR_API_KEY=<workspace-api-key>
LYZR_REQUESTER_AGENT_ID=<sender-agent-id>
LYZR_PORTER_AGENT_ID=<driver-agent-id>
LYZR_SUPERFLOW_ID=<deployed-workflow-id>
LYZR_SUPERFLOW_TOOLS_ENABLED=true
~~~

Run `manage_db.py` against the Supabase database used by the workflow, then restart the API. The app shows Saathi when the signed-in `GET /api/assistant/health` reports `enabled: true`. Set `ASSISTANT_WRITES_ENABLED=false` for read-only assistance.

See the [Saathi setup guide](docs/lyzr/README.md) for the workflow, callbacks, and direct-agent configuration.

## Deployment

### Android

Build from the repository root with a device-reachable HTTPS origin in `env.json`.

~~~bash
flutter pub get --enforce-lockfile
flutter build apk --release --no-pub --dart-define-from-file=env.json
adb install -r build/app/outputs/flutter-apk/app-release.apk
~~~

The [GitHub Actions workflow](.github/workflows/android.yml) reads three repository variables, `API_BASE_URL`, `SUPABASE_URL` and `SUPABASE_ANON_KEY`. Supply the HTTPS origin without an `/api` suffix. To build this branch, open **Actions → Build Android APK → Run workflow**, choose `codex/trip-otp-sharing-voice` and download **RaahSetu-Experimental-1** from the completed run. Automatic push builds are configured for selected paths on `main`.

The [Android build](android/app/build.gradle.kts) currently uses the debug signing key for release builds. To update an installed copy in place, sign with the same key. Configure a stable release key before wider distribution.

### FastAPI on Render

Create a **Web Service** with `backend` as the root directory. Use `pip install -r requirements.txt` to build and `uvicorn app.main:app --host 0.0.0.0 --port $PORT` to start. Configure the backend environment, initialize the database once and check `/health` and `/health/db` before building the Android client.

### Flutter Web and FastAPI on Vercel

Import the repository root `./` as a **Services** project. The [project configuration](vercel.json) sends `/api/*` to FastAPI in `backend/` and all other requests to the Flutter web app. The [web build script](scripts/build-web.sh) uses `SUPABASE_URL` and `SUPABASE_ANON_KEY` and writes `build/web`. Configure the backend variables in the deployment environment and redeploy after changes.

The browser calls the public API directly, so the project uses zero service bindings. The rewrites leave `/health`, `/health/db`, `/docs` and `/internal/agent/tools/*` outside public backend routing. Check the callback path in the [Saathi setup guide](docs/lyzr/README.md) before enabling tools.

## Project layout

| Path | Contents |
| --- | --- |
| [`lib/`](lib/) | Flutter screens, Riverpod providers, API repositories, localization, and the Saathi interface. |
| [`backend/app/api/routes/`](backend/app/api/routes/) | FastAPI routes for profiles, shipments, vehicles, bookings, trips, optimization, and the assistant. |
| [`backend/app/optimization/`](backend/app/optimization/) | Assignment, route planning, constraints, cost allocation, and return-load logic. |
| [`backend/app/assistant/`](backend/app/assistant/) and [`backend/migrations/`](backend/migrations/) | Lyzr integration, action validation, and the Supabase callback migration. |
| [`test/`](test/) and [`backend/tests/`](backend/tests/) | Flutter and Python tests. |
| [`docs/lyzr/`](docs/lyzr/) and [`backend/docs/optimization/`](backend/docs/optimization/) | Assistant and optimization references. |

## Tests

Run these checks from the repository root.

~~~bash
flutter pub get
flutter analyze
flutter test
~~~

Golden-image comparison is opt-in with `flutter test --dart-define=GOLDEN_COMPARE=true`.

For a quick check of the hackathon flow, run the following tests.

~~~bash
flutter test test/demo_mobile_otp_test.dart test/trip_handoff_test.dart test/post_request_flow_test.dart
~~~

These cover account code validation, masked pickup and delivery codes, sharing drafts, speech completion and form edits. For a device rehearsal, run `flutter run -t test/fixtures/handoff_demo.dart`. This test entry point keeps trip data in memory and echoes the recognized message. Use the normal `lib/main.dart` entry point for a connected build.

From `backend/`, run `.\.venv\Scripts\python.exe -m pytest -q` on Windows or `.venv/bin/python -m pytest -q` on macOS or Linux. The backend route tests mock database sessions. A syntactically valid `DATABASE_URL` is required at import time.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| **Get OTP** does not open | Check the email, password and mobile number. Use a ten-digit Indian number beginning with 6, 7, 8 or 9. Enter the code from the current dialog. |
| Saathi cannot hear the emulator | In the emulator, open **Extended controls → Microphone → Enable Host Microphone Access**. Allow microphone use in the host OS and Android app permissions. Wait for **Listening…** before speaking. |
| A spoken message stays in the input field | Check for an existing draft or an uncertain confirmation. Review it and tap **Send**. If another app occupies the microphone, stop its audio capture and retry. |
| Android rejects an APK update | Compare signing certificates. GitHub runners and local builds can use different debug keys. Use an update signed with the original key. |
| The app reports **Connection refused** | Open `/health` on the host, check the device’s `API_BASE_URL`, and verify ADB forwarding with `adb reverse --list` if the app uses `localhost`. |
| `/health/db` returns 503 | Check the connection string, credentials, and network access to the configured PostgreSQL endpoint. |
| Sign-in works but the app reports **No profile created** | Complete sender or driver onboarding. If saving the profile fails, check the backend and database health and inspect the response to `POST /api/profiles`. |
| The API returns 401 after sign-in | Check that both configurations point to the same Supabase project, then sign in again to refresh the token. |
| The app reports **Supabase not configured** | Fill in `env.json`, rebuild with `--dart-define-from-file=env.json`, and reinstall if using an APK. |
| Sign-in and sign-up cannot reach Supabase in the Android emulator | Check whether the emulator resolves the hostname from `SUPABASE_URL` with `adb shell ping -c 1 <hostname>`. If name resolution works on the host and fails in the emulator, stop the AVD and cold boot it with `emulator -avd <AVD_NAME> -no-snapshot-load -dns-server 8.8.8.8,8.8.4.4` from the Android SDK's `emulator` directory. Replace the DNS addresses if your network requires its own resolvers. |
| Kotlin reports **Could not close incremental caches** on Windows | Stop the Gradle daemons from `android/` with `.\gradlew.bat --stop`, then run `flutter clean` and `flutter pub get` from the repository root before rebuilding. The project disables Kotlin incremental compilation for cross-drive plugin paths. |
| Saathi is missing or cannot prepare an action | Check the signed-in assistant health endpoint, the agent IDs, the live workflow version, and whether the callback migration is installed. |
