# GitHub Copilot Usage Guide

This document contains useful prompts and tips for using GitHub Copilot with this project.

## 🤖 Copilot Prompts for Flutter

### Creating New Widgets

```
Create a Flutter card widget for displaying event details with image, title, description, and a register button
```

```
Create a Flutter bottom sheet widget for filtering events by category and date
```

```
Create a responsive Flutter grid layout that shows 3 columns on desktop and 1 column on mobile
```

### State Management

```
Create a Flutter Provider class for managing user authentication state with login, logout, and token storage
```

```
Create a ChangeNotifier for managing a list of events with add, update, delete, and filter functionality
```

### API Integration

```
Create a Flutter service method to fetch paginated events from the API with error handling
```

```
Create a method to upload an image file to Cloudinary and return the URL
```

### UI Improvements

```
Add smooth page transitions between screens using PageRouteBuilder
```

```
Create a custom loading widget with circular progress indicator and overlay
```

```
Add pull-to-refresh functionality to the events list
```

## 🐍 Copilot Prompts for FastAPI

### Creating Endpoints

```
Create a FastAPI endpoint to search events by title and date range with pagination
```

```
Create a FastAPI endpoint to upload images to Cloudinary and store URLs in database
```

```
Create a FastAPI endpoint for user profile update with validation
```

### Database Operations

```
Create SQLAlchemy query to get top 10 most liked models with user info
```

```
Create a database migration script to add a 'featured' column to events table
```

### Authentication & Authorization

```
Create a custom FastAPI dependency to check if user is admin
```

```
Add rate limiting to the login endpoint to prevent brute force attacks
```

### Testing

```
Create pytest test cases for the events API endpoints
```

```
Create mock data generators for testing the models API
```

## 🎨 Common Feature Additions

### Adding Search Functionality

**Flutter Prompt:**
```
Add search functionality to the events screen with debouncing and highlight matching text
```

**FastAPI Prompt:**
```
Add full-text search capability to events using PostgreSQL LIKE or tsvector
```

### Adding Image Upload

**Flutter Prompt:**
```
Create an image picker widget that allows users to select and preview images before upload
```

**FastAPI Prompt:**
```
Create an endpoint to handle multipart form data for image uploads and integrate with Cloudinary
```

### Adding Notifications

**Flutter Prompt:**
```
Implement local notifications in Flutter to notify users about upcoming events
```

**FastAPI Prompt:**
```
Create a background task to send email notifications for new announcements using FastAPI BackgroundTasks
```

### Adding Comments/Reviews

**Flutter Prompt:**
```
Create a comments section widget with nested replies and like functionality
```

**FastAPI Prompt:**
```
Create CRUD endpoints for event comments with nested replies support
```

## 💡 Advanced Features

### Real-time Updates

```
Implement WebSocket connection in Flutter to receive real-time event updates from FastAPI
```

### Analytics Dashboard

```
Create a Flutter dashboard with charts showing event attendance trends using fl_chart package
```

```
Create FastAPI endpoints to aggregate analytics data for the admin dashboard
```

### Payment Integration

```
Integrate Stripe payment gateway for event registration fees in Flutter
```

```
Create FastAPI webhook handler for Stripe payment confirmations
```

### Social Features

```
Add social sharing capability to share events on Facebook, Twitter, and WhatsApp from Flutter
```

```
Create API endpoints for user following/followers functionality
```

## 🔧 Debugging with Copilot

### Flutter Debugging

```
// When you see an error, select the error message and ask:
Explain this Flutter error and suggest a fix
```

### API Debugging

```
# When testing API, ask:
Debug this FastAPI endpoint - it returns 422 validation error
```

## 📱 Platform-Specific Code

### Android

```
Create platform channel in Flutter to access Android camera with custom overlay
```

### iOS

```
Add iOS-specific configuration for push notifications in Flutter
```

### Web

```
Create browser-specific code to handle file downloads in Flutter web
```

## 🎯 Code Improvement Prompts

```
Refactor this Flutter widget to improve performance and reduce rebuilds
```

```
Optimize this database query to reduce the number of joins
```

```
Add error handling to this API call with retry logic
```

```
Convert this stateful widget to a stateless widget using hooks
```

```
Add proper TypeScript-style type hints to these Python functions
```

## 🧪 Testing Prompts

```
Generate unit tests for this Flutter widget
```

```
Create integration tests for the login flow
```

```
Write API endpoint tests using pytest with fixtures
```

## 📝 Documentation Prompts

```
Generate JSDoc-style documentation for this Flutter service class
```

```
Create API documentation in OpenAPI format for these endpoints
```

```
Write a comprehensive README section for this feature
```

## 🚀 Quick Tips

1. **Be Specific**: The more context you provide, the better suggestions you'll get
2. **Use Comments**: Write descriptive comments and Copilot will generate relevant code
3. **Examples Help**: Provide an example of what you want in a comment
4. **Iterate**: If the first suggestion isn't perfect, press Tab and try again
5. **Learn Patterns**: Notice the patterns Copilot uses and apply them

## 🎓 Learning Resources

When Copilot suggests something you don't understand:
- Select the code and ask: "Explain this code"
- Ask: "What are the best practices for [feature]?"
- Request: "Show me an alternative way to implement this"

---

**Remember**: GitHub Copilot is a tool to help you code faster, but always review and understand the code it generates!
