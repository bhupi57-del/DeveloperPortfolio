# REST API Interaction Summary

## 1. What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a standardized web interface that allows software applications to communicate and exchange data over HTTP. Clients send HTTP requests to specific resource URLs, and the server responds with structured data, typically in JSON format.

## 2. HTTP Status Codes Observed
- **200 OK:** The HTTP request succeeded, and the server returned the requested JSON resource successfully.
- **404 Not Found:** The requested endpoint or resource does not exist on the server.

## 3. Explanation of Data Extraction
We queried the GitHub user profile and JSONPlaceholder posts using Python/curl, extracting key attributes such as user name, public repositories count, follower count, and account creation timestamp.
