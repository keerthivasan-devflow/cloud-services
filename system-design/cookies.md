## HTTP Cookies

- Cookies are small pieces of data stored in the user's browser by a website or web server. They can store information such as session IDs, user preferences, and other relevant data. When the user revisits the same website, the browser automatically sends applicable cookies along with HTTP requests.

- Cookies act as a small browser storage mechanism. User information is not necessarily stored directly. Instead, cookies may store a unique identifier (e.g., `userId=101`) that the server uses to identify the user and retrieve their associated information. Based on previously stored information, websites can provide a personalized experience, such as remembering preferences and maintaining login sessions.

## Example – Remembering Preferences or Maintaining Login Session

- When a user logs in to a social media platform like Facebook through a browser and browses for some time, the website may store a session identifier in a cookie.
- Even after closing the browser or shutting down the system, the user may return after a few days and be redirected directly to Facebook without logging in again.
- This is possible because the browser retains the cookie, allowing the server to recognize the user and restore the login session, provided the cookie and session are still valid.

## Logout Mechanism | Removing Cookie Data

- When a user logs out of a website, the server invalidates the session and JWT token and instructs the browser to remove the relevant authentication cookie. When the user logs in again, a new JWT token is generated and stored in a browser cookie.

## "Accept cookies" Pop-up testimonial

- The website is asking for permission to store user activity or non-essential cookie information in the browser.

## Browser Fingerprint

- The server may collect certain information about a user's device and browser, such as:
  - Device type (desktop, mobile, etc.)
  - Operating system
  - Browser name and version
  - Screen resolution

- This collection of device and browser characteristics is known as Browser Fingerprint. The website may store this fingerprint on its server. When the user visits again, the website generates a new fingerprint and compares it with the previously stored one. If significant differences are detected, the website may consider the login suspicious and request additional verification, such as two-factor authentication (2FA).

However, fingerprints are not guaranteed to uniquely identify a user or device.

## Local Storage (around 5 MB per origin)

- Local Storage is a browser storage mechanism that allows websites to store key-value pairs of data locally in the user's browser.
- Data is stored in the browser and remains available even after closing the browser or shutting down the system.
- Unlike cookies, Local Storage data is not automatically sent along with HTTP requests to the server.
- It is commonly used to store user preferences, theme settings, shopping cart data, and other client-side information.

- localStorage is a browser-provided Web API.
- JavaScript running on the same origin can access its stored data.
  - `localStorage.setItem(), localStorage.getItem(), localStorage.removeItem() and localStorage.clear()`
- Local Storage stores values as strings. Objects must be converted using JSON.stringify() and JSON.parse()
