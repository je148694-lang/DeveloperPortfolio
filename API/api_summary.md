# API Integration Summary

## 1. What is a REST API?

A REST API allows two applications to communicate with each other over the internet. It uses HTTP methods to request and exchange data, usually in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 3. GitHub API Response

The GitHub API was used to fetch public profile information.

The following fields were extracted using jq:

- **name:** Name of the GitHub user.
- **repos:** Total number of public repositories.
- **followers:** Number of followers.
- **joined:** Date the GitHub account was created.

## 4. JSONPlaceholder API

JSONPlaceholder was used to fetch sample posts.

A total of 100 sample posts were retrieved and saved in `sample_posts.json`.

## 5. Using jq

The jq command was used to extract selected fields from JSON data.

Example:

`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

This makes JSON responses easier to read and understand.
