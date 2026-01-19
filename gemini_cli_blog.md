# How I Built a Modern PDF Chat App in Record Time with the Gemini CLI

![PDF Chat App Banner](https://i.imgur.com/your-banner-image.png)

As a developer, I'm always on the lookout for tools that can make my life easier. So, when I heard about the new Gemini CLI, I was intrigued. I decided to take it for a spin and see if it lived up to the hype. My project? To transform a basic Flutter app into a full-fledged, modern PDF chat app. In this blog post, I'll walk you through my journey and show you how the Gemini CLI became my secret weapon.

## The Challenge I Faced

I started with a simple Flutter app that could barely be called a "PDF chat app." It had a single screen where you could upload a PDF and ask questions about it. The UI was barebones, and it was missing a lot of features that users have come to expect from a modern app. I knew I had my work cut out for me. Here's what my to-do list looked like:

*   **Add a splash screen:** To give the app a more polished and professional feel.
*   **Implement user sessions:** So that users could pick up their conversations where they left off.
*   **Revamp the UI:** To make it more intuitive, user-friendly, and visually appealing.
*   **Integrate a PDF viewer:** So that users could see the PDF they were chatting about.
*   **Embrace Neobrutalism:** To give the app a unique and trendy look.

## How I Used Gemini CLI to Build My App

The Gemini CLI turned out to be an incredibly powerful and versatile tool. It helped me with every stage of the development process, from getting to know the codebase to building the UI and implementing the core logic. Here's how I did it:

### Getting to Know My Codebase

Before I could start making changes, I needed to understand the existing codebase. The Gemini CLI made this a breeze. I used the `read_file` command to quickly read through the different files in the project and get a sense of how everything was put together. It was like having a personal guide to the codebase, and it saved me a ton of time.

### Building the UI, My Way

With a solid understanding of the codebase, I was ready to start building the UI. This is where the Gemini CLI really shone. I used the `write_file` and `replace` commands to create the splash screen, the two-panel layout, and the Neobrutalist design.

When it came to the Neobrutalist design, the `replace` command was my best friend. I used it to update the `app_theme.dart` file with a new color scheme and a monospaced font. I also used it to give the chat bubbles and text fields a more blocky, hardcore look with sharp corners and solid colors.

### Implementing the Core Logic, with a Little Help from My Friend Gemini

The Gemini CLI was also instrumental in implementing the core logic of the app. I used it to tackle session persistence, PDF handling, and the chat functionality.

For session persistence, I used the `replace` command to add the `pdfPath` to the `ChatSession` class. I also used it to update the `_loadSession` and `_saveChat` methods in the `chat_screen.dart` file to handle the `pdfPath`.

And for PDF handling, I used the `run_shell_command` to add the `syncfusion_flutter_pdfviewer` package to the project. Then, I used the `replace` command to integrate the PDF viewer into the `chat_screen.dart` file.

## The Result: My Modern PDF Chat App

The result of my efforts is a sleek, modern PDF chat app with a unique Neobrutalist design. It has a splash screen, user sessions, a two-panel layout, and a PDF viewer. The chat bubbles are blocky and bold, and the text fields have a satisfyingly thick black border.

But it's not just about looks. The app is also incredibly user-friendly. The two-panel layout makes it easy to view the PDF and chat at the same time, and the session persistence means that users can always pick up where they left off.

## Why I Think Gemini CLI is a Game-Changer

I can honestly say that the Gemini CLI has changed the way I think about app development. It's a powerful tool that can help you build better apps, faster. Here are just a few of the things that I love about it:

*   **It's blazing fast:** I was able to build the PDF chat app in a fraction of the time it would have taken me to do it manually.
*   **It's incredibly easy to use:** The commands are simple and intuitive, and the documentation is top-notch.
*   **It's a powerhouse:** The Gemini CLI can do it all, from creating new files to modifying existing ones and running shell commands.

## Conclusion

I'm blown away by what I was able to accomplish with the Gemini CLI. It's a powerful and versatile tool that has earned a permanent place in my developer toolbox. If you're a developer who's looking to build better apps, faster, I can't recommend it enough.
