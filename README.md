<div align="center">

  <!-- App Logo Placeholder -->
  <img src="assets/logo.png" alt="Warshtak Logo" width="120" height="120" />

  <h1>WARSHTAK — ورشتك</h1>
  
  <p>
    <strong>Smart Vehicle Maintenance & Service History Tracker</strong><br />
    Published by <strong>Qudra</strong> &nbsp;•&nbsp; Live on Google Play & App Store
  </p>

  <!-- Tech & Platform Badges -->
  <p>
    <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
    <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
    <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-00BFA5?style=for-the-badge" alt="Clean Architecture" />
    <img src="https://img.shields.io/badge/State%20Management-Cubit-7B1FA2?style=for-the-badge" alt="Cubit" />
  </p>

  <p>
    <img src="https://img.shields.io/badge/iOS-15%2B%20(English)-000000?style=flat-square&logo=apple&logoColor=white" alt="iOS 15+" />
    <img src="https://img.shields.io/badge/Android-6%2B%20(Arabic)-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android 6+" />
    <img src="https://img.shields.io/badge/Status-Production%20(Live)-success?style=flat-square" alt="Production Live" />
  </p>

  <!-- Store Links (Replace # with actual store URLs) -->
  <p>
    <a href="https://apps.apple.com/">
      <img src="https://img.shields.io/badge/Download%20on-App%20Store-0D96F6?style=for-the-badge&logo=app-store&logoColor=white" alt="App Store" />
    </a>
    &nbsp;
    <a href="https://play.google.com/store">
      <img src="https://img.shields.io/badge/Get%20it%20on-Google%20Play-414141?style=for-the-badge&logo=google-play&logoColor=white" alt="Google Play" />
    </a>
  </p>

</div>

<br />

<hr />

<h2>📌 Overview</h2>

<p>
  <strong>Warshtak</strong> is a production vehicle maintenance app built for car owners who want to stop guessing about their car's condition. Live on both the <strong>App Store</strong> and <strong>Google Play</strong> (published by <strong>Qudra</strong>), it centralizes everything about a vehicle's servicing in one place: what was done, what is due next, what each job cost, and when the next service is scheduled.
</p>

<blockquote>
  <strong>The Problem It Solves:</strong> Car owners rarely have a single, reliable record of their vehicle's maintenance history. Service dates live in memory, paper receipts get lost, and owners often discover a service is due only after it is already overdue. Warshtak maintains that complete record and alerts owners <em>before</em> the due date, not after.
</blockquote>

<br />

<h2>✨ Key Features</h2>

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>🗓️ Service Schedule</h3>
      <p>Track current and upcoming maintenance dates with automatic reminders before each service is due.</p>
    </td>
    <td width="50%" valign="top">
      <h3>🚗 Multiple Vehicles</h3>
      <p>Manage several cars under a single account, with each vehicle keeping its own isolated maintenance log.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>📜 Service History Timeline</h3>
      <p>Every past service recorded with work type, cost, and date in a clean, readable chronological timeline.</p>
    </td>
    <td width="50%" valign="top">
      <h3>💰 Transparent Prices & Services</h3>
      <p>Clear visibility into the cost of each maintenance service before the owner commits.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>🤖 In-App AI Assistant</h3>
      <p>An intelligent chat assistant answering questions about engine oils, suitable maintenance schedules, and general car care.</p>
    </td>
    <td width="50%" valign="top">
      <h3>🔔 Smart Notifications</h3>
      <p>Timely oil change reminders, new service announcements, and updates tailored to the owner's car.</p>
    </td>
  </tr>
  <tr>
    <td colspan="2" valign="top">
      <h3>🔒 Account & Privacy First</h3>
      <p>Streamlined sign-in flow with strict data privacy—an owner's vehicle and personal data are never shared without permission.</p>
    </td>
  </tr>
</table>

<br />

<h2>📱 Screenshots</h2>

<p align="center">
  <!-- Replace image paths with your actual screenshot URLs or repo paths -->
  <table>
    <tr>
      <td align="center"><img src="screenshots/home.png" width="200" alt="Home Screen" /><br /><sub><b>Home & Schedule</b></sub></td>
      <td align="center"><img src="screenshots/history.png" width="200" alt="Service History" /><br /><sub><b>Service History</b></sub></td>
      <td align="center"><img src="screenshots/ai_assistant.png" width="200" alt="AI Assistant" /><br /><sub><b>AI Assistant</b></sub></td>
      <td align="center"><img src="screenshots/vehicles.png" width="200" alt="My Vehicles" /><br /><sub><b>Multi-Vehicle</b></sub></td>
    </tr>
  </table>
</p>

<br />

<h2>🛠️ Tech Stack & Architecture</h2>

<table>
  <thead>
    <tr>
      <th align="left">Layer / Category</th>
      <th align="left">Technology</th>
      <th align="left">Details</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Framework & Language</strong></td>
      <td>Flutter & Dart</td>
      <td>Single codebase targeting both iOS (15+) and Android (6+)</td>
    </tr>
    <tr>
      <td><strong>Architecture</strong></td>
      <td>Clean Architecture</td>
      <td>Strict separation into <code>data</code>, <code>domain</code>, and <code>presentation</code> layers</td>
    </tr>
    <tr>
      <td><strong>State Management</strong></td>
      <td>Cubit (flutter_bloc)</td>
      <td>Predictable, lightweight, and testable state transitions</td>
    </tr>
    <tr>
      <td><strong>Networking</strong></td>
      <td>REST APIs</td>
      <td>Full backend integration for auth, vehicles, history, pricing, and AI chat</td>
    </tr>
    <tr>
      <td><strong>Localization</strong></td>
      <td>Multi-language</td>
      <td>English experience on iOS &nbsp;|&nbsp; Arabic experience on Android</td>
    </tr>
    <tr>
      <td><strong>Deployment</strong></td>
      <td>App Store & Google Play</td>
      <td>End-to-end release management, store listings, and updates</td>
    </tr>
  </tbody>
</table>

<br />

<h2>👩💻 My Role & Contributions</h2>

<p>
  I engineered <strong>Warshtak</strong> end-to-end from concept to live production:
</p>

<ul>
  <li><strong>UI/UX Implementation:</strong> Built the full responsive interface for both iOS (English/LTR) and Android (Arabic/RTL).</li>
  <li><strong>Architecture & Data Layer:</strong> Designed the Clean Architecture structure (<code>data</code>, <code>domain</code>, <code>presentation</code>) and implemented Cubit-based state management.</li>
  <li><strong>API Integration:</strong> Connected all app flows—authentication, multi-vehicle logs, service history, pricing, notifications, and the AI assistant—to REST APIs.</li>
  <li><strong>Production Releases:</strong> Handled both App Store and Google Play builds, store listings, compliance, and ongoing production updates.</li>
</ul>

<br />

<h2>🎯 Target Audience</h2>

<p>
  Built for car owners who want clarity and peace of mind about their vehicle's upkeep. On the App Store, Warshtak is also positioned as an educational guide—helping drivers understand <em>why</em> a service matters, not just blindly follow a checklist.
</p>

<br />

<hr />

<div align="center">
  <p>
    <sub>Published by <strong>Qudra</strong> &nbsp;•&nbsp; Built with ❤️ using Flutter</sub>
  </p>
</div>
