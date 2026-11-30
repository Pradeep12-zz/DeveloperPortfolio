# REST API Summary

## What is a REST API?
A REST API is a web interface that uses standard HTTP methods such as GET to request or send resources over uniform endpoints. Clients send requests to a server and receive structured data, typically in JSON format, without requiring the server to store client session state between calls.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and the server returned the requested resource or data payload.
- **404 (Not Found):** The server could not locate any resource at the requested endpoint or URL.

## jq Filter Breakdown
Filter used:
`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ ... }` constructs a new JSON object for each input object.
- `name:.name` reads the `.name` field from the input JSON and maps it to output key `name`.
- `repos:.public_repos` reads `.public_repos` and outputs it under `repos`.
- `followers:.followers` reads `.followers` and outputs it under `followers`.
- `joined:.created_at` reads `.created_at` and outputs it under `joined`.
