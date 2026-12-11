# REST API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a web service architecture that allows software applications to communicate over HTTP. It uses standard HTTP methods such as GET, POST, PUT, and DELETE to retrieve or manipulate structured resources, typically formatted in JSON.

## HTTP Status Codes
* **200 OK:** Indicates that the HTTP request succeeded and the server returned the requested resource data properly.
* **404 Not Found:** Indicates that the server could not find the requested endpoint or resource at the specified URL.

## Breakdown of the `jq` Filter
The filter `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}` constructs a new JSON object from the raw GitHub API response:
* `name:.name` extracts the user's display name under the key `name`.
* `repos:.public_repos` extracts the number of public repositories and renames the key to `repos`.
* `followers:.followers` extracts the total follower count under the key `followers`.
* `joined:.created_at` extracts the account creation timestamp and renames the key to `joined`.
