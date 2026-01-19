# PDF Chat App

This is a Flutter project that lets a user upload a PDF, extract its text locally, and chat with the uploaded PDF content using the direct Gemini REST API.

## Getting Started

To get started with this project, you need to have Flutter installed on your machine. If you don't have it, you can download it from the [official Flutter website](https://flutter.dev/docs/get-started/install).

### 1. Clone the repository

```bash
git clone <repository-url>
cd pdf_chat_app
```

### 2. Set up the Gemini API Key

1.  Create a `.env` file in the root of the project.
2.  Add your Gemini API key to the `.env` file as follows:

    ```
    GEMINI_API_KEY=YOUR_API_KEY
    ```

    You can get your API key from the [Google AI Studio](https://aistudio.google.com/app/apikey).

### 3. Install the dependencies

Run the following command to install the dependencies:

```bash
flutter pub get
```

### 4. Run the app

Run the following command to run the app:

```bash
flutter run
```

## How to use the app

1.  Click on the "Upload PDF" button to upload a PDF file.
2.  Once the PDF is uploaded, you can ask questions about the PDF content in the text field.
3.  Click on the "Send" button to get the answer from the AI.
4.  The chat will be displayed on the screen.

## Project Structure

-   `lib/main.dart`: The main entry point of the app.
-   `lib/chat_screen.dart`: The main screen of the app where the chat UI is built.
-   `pubspec.yaml`: The file that contains the dependencies of the project.
-   `.env`: The file that contains the Gemini API key.
-   `.env.example`: An example file for the `.env` file.