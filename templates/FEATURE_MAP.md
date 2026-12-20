# Feature Map

> A map of features from the user's point of view, so AI coding agents and developers share the same vocabulary during *runtime verification*.
> For each feature fill in: **where** (route/screen), **how to try it** (steps), **expected result**, and a **marker** (`data-testid` / `Key` / selector) so the agent never has to guess.
> The example below is for a chat app. Replace it with your app's features.

## Running the App

- Command: `npm run dev` / `uvicorn app.main:app --reload` / `flutter run`
- URL / device: `http://localhost:3000`
- Test account: `test@example.com` (password in `.env.example`; never commit real credentials)

## Left Sidebar

| Feature | Location | How to try | Expected result | Marker |
|---|---|---|---|---|
| Conversation list | `/` sidebar | Open the home page | Chat history is shown, newest first | `data-testid="chat-list"` |
| New chat | `/` sidebar | Click **New Chat** | Main area is empty, URL changes to `/c/<id>` | `data-testid="new-chat"` |
| Search | `/` sidebar | Press `Cmd+K` / `Ctrl+K`, type a keyword | List is filtered by the keyword | `data-testid="search-input"` |

## Main Area

| Feature | Location | How to try | Expected result | Marker |
|---|---|---|---|---|
| Send message | `/c/<id>` | Type text, press `Enter` | Message appears, loading indicator shows then disappears | `data-testid="composer"` |
| New line | `/c/<id>` | `Shift+Enter` in the input | Cursor moves to a new line, message is not sent | `data-testid="composer"` |

## Critical Flows (must be checked when touched)

1. **Log in → send first message → reload the page → message is still there.**
2. _Add other flows that must never break._

## Error Signals to Check

- Browser console: no red errors.
- Server/terminal logs: no stack traces.
- Network tab: no unexpected 4xx/5xx requests.
