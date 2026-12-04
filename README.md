# Intelligent Mobile Guide Based on Image Recognition Technology

## Author
- **Name:** Мақмұт Мейірлан
- **Group:** ВТиПОук-25-5
- **Educational program:** 6B06103 – Computer Engineering and Software

## 1. Project Description

The project aims to develop an intelligent mobile guide that uses image recognition technology to identify landmarks and provide users with useful information about them.

Users can take a photo of a landmark using their mobile device. The application analyzes the image, identifies the landmark, and displays information such as its name, description, and location.

## 2. Problem Statement

People visiting unfamiliar places often have difficulty identifying landmarks and finding reliable information about them.

The proposed mobile application solves this problem by providing an easy and interactive way to recognize landmarks using image recognition technology.

## 3. Actors

- **User:** Takes photos, recognizes landmarks, views information, saves favorites, and checks recognition history.
- **Administrator:** Manages landmark information in the application database.

## 4. Functional Requirements

1. The system shall allow users to register and log in.
2. The system shall allow users to take or upload photos of landmarks.
3. The system shall analyze images using image recognition technology.
4. The system shall identify landmarks.
5. The system shall display information about recognized landmarks.
6. The system shall allow users to save landmarks to favorites.
7. The system shall store recognition history.
8. The administrator shall be able to manage landmark information.

## 5. Non-Functional Requirements

- The application should have a user-friendly interface.
- Image recognition should provide accurate results.
- User data should be stored securely.
- The application should respond to user requests efficiently.

## 6. UML Diagrams

### 1. Use Case Diagram
![Use Case Diagram](diagrams/01-usecase.png)

### 2. Class Diagram
![Class Diagram](diagrams/02-class.png)

### 3. Activity Diagram
![Activity Diagram](diagrams/03-activity.png)

### 4. Sequence Diagram
![Sequence Diagram](diagrams/04-sequence.png)

```text
diploma-mobile-guide-/
├── README.md
├── db/
│   ├── schema.sql
│   ├── queries.sql
│   └── mobile_guide.db
├── diagrams/
│   ├── 01-usecase.drawio
│   ├── 01-usecase.png
│   ├── 02-class.drawio
│   ├── 02-class.png
│   ├── 03-activity.drawio
│   ├── 03-activity.png
│   ├── 04-sequence.drawio
│   ├── 04-sequence.png
│   ├── README.md
│   └── architecture/
│       ├── 05-er.drawio
│       ├── 05-er.png
│       ├── 05-c4-context.drawio
│       ├── 05-c4-context.png
│       ├── 05-c4-container.drawio
│       └── 05-c4-container.png
├── docs/
└── src/
```

## 7. Database and Architecture Diagrams

### ER Diagram
![ER Diagram](diagrams/architecture/05-er.png)

### C4 Context Diagram
![C4 Context Diagram](diagrams/architecture/05-c4-context.png)

### C4 Container Diagram
![C4 Container Diagram](diagrams/architecture/05-c4-container.png)

### SQL Files
- [Database schema](db/schema.sql)
- [SQL queries](db/queries.sql)

## 8. Technologies

- Image Recognition
- Mobile Application Development
- UML
- Git and GitHub
