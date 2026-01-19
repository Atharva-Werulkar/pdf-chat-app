# PDF Chat Buddy 🤖📄

A modern Flutter application that allows users to upload PDFs and have intelligent conversations about their content using Google's Gemini AI. Built with a sleek Neobrutalist design aesthetic and featuring persistent chat sessions.

## ✨ Features

### Core Functionality

- **PDF Upload & Parsing**: Upload any PDF file and extract its text content locally
- **AI-Powered Chat**: Ask questions about your PDF using Google's Gemini 2.5 Flash model
- **Split-Panel View**: View your PDF and chat simultaneously in a two-panel layout
- **Real-time PDF Viewer**: Integrated Syncfusion PDF viewer for seamless document viewing

### Session Management

- **Persistent Chat Sessions**: All conversations are automatically saved and can be resumed later
- **Chat History**: Browse and restore previous chat sessions from the history screen
- **Session Restoration**: Pick up exactly where you left off with full message history

### User Experience

- **Splash Screen**: Professional animated splash screen on app launch
- **User Profiles**: Customize your username in the profile settings
- **Typing Indicators**: Visual feedback when AI is generating responses
- **Error Handling**: Comprehensive error messages and timeout handling
- **Auto-scroll**: Messages automatically scroll into view

### Design

- **Neobrutalist UI**: Bold, modern design with thick borders and vibrant colors
- **Dark Mode Ready**: Clean color scheme optimized for readability
- **Responsive Layout**: Adapts beautifully to different screen sizes
- **Custom Theming**: Consistent design language throughout the app

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- A Google Gemini API key

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd pdf_chat_app
   ```

2. **Set up the Gemini API Key**

   Create a `.env` file in the root of the project:

   ```bash
   GEMINI_API_KEY=your_api_key_here
   ```

   Get your API key from [Google AI Studio](https://aistudio.google.com/app/apikey).

3. **Install dependencies**

   ```bash
   flutter pub get
   ```

4. **Run the app**

   ```bash
   flutter run
   ```

## 📖 How to Use

1. **Upload a PDF**
   - Launch the app and tap the "Upload PDF" button
   - Select a PDF file from your device
   - Wait for the PDF to be parsed (you'll see a success message)

2. **Start Chatting**
   - The app will display your PDF in the top panel
   - Type your questions in the text field at the bottom
   - Press send or hit enter to get AI-powered answers

3. **Manage Sessions**
   - Your conversations are automatically saved
   - Access previous chats via the drawer menu → "Chat History"
   - Tap any session to resume the conversation

4. **Customize Profile**
   - Open the drawer menu → "Profile"
   - Set your preferred username

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point with splash screen
├── splash_screen.dart        # Animated splash screen
├── chat_screen.dart          # Main chat interface with PDF viewer
├── chat_history_screen.dart  # Browse previous chat sessions
├── profile_screen.dart       # User profile settings
├── chat_service.dart         # Session persistence logic
├── chat_message.dart         # Message data model
├── chat_bubble.dart          # Chat message UI component
└── app_theme.dart            # Neobrutalist theme configuration
```

### Key Files

- **`chat_screen.dart`**: Core chat functionality, PDF handling, and two-panel layout
- **`chat_service.dart`**: Manages saving/loading chat sessions using SharedPreferences
- **`app_theme.dart`**: Defines the Neobrutalist color scheme and styling
- **`pubspec.yaml`**: Project dependencies and configuration
- **`.env`**: Environment variables (API keys)

## 📦 Dependencies

- **`file_picker`**: PDF file selection
- **`read_pdf_text`**: Local PDF text extraction
- **`http`**: Gemini API communication
- **`flutter_dotenv`**: Environment variable management
- **`syncfusion_flutter_pdfviewer`**: PDF rendering
- **`shared_preferences`**: Local data persistence
- **`uuid`**: Unique session ID generation
- **`google_fonts`**: Custom typography
- **`intl`**: Date/time formatting

## 🎨 Design Philosophy

This app embraces **Neobrutalism** - a design trend characterized by:

- Bold, thick borders (2-3px)
- High contrast colors
- Sharp corners (no border radius)
- Monospaced fonts
- Flat, solid colors
- Minimalist yet impactful aesthetics

## 🔒 Privacy & Security

- All PDF processing happens **locally** on your device
- Only your questions and PDF text are sent to Google's Gemini API
- Chat sessions are stored locally using SharedPreferences
- No data is uploaded to external servers (except Gemini API calls)

## 🛠️ Troubleshooting

**PDF won't upload?**

- Ensure the file is a valid PDF
- Check file permissions on your device

**API errors?**

- Verify your `.env` file contains a valid Gemini API key
- Check your internet connection
- Ensure you haven't exceeded API rate limits

**Chat history not loading?**

- The PDF file must still exist at its original location
- If you've moved/deleted the PDF, the session cannot be restored

## 📝 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

- Built with [Flutter](https://flutter.dev/)
- Powered by [Google Gemini AI](https://ai.google.dev/)
- PDF viewing by [Syncfusion](https://www.syncfusion.com/)

---

**Made with ❤️ using Flutter and Gemini AI**
