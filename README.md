# 🎸 Guitar Learning Hub

A modern, interactive guitar learning website combining real-time tuning, AI-powered chord analysis, comprehensive chord library, gamified practice testing, and community features.

## Features

✨ **Core Features**
- **Real-Time Guitar Tuner** - Detect frequencies and tune your guitar with precision
- **AI Chord Analyzer** - Paste YouTube links to get automatic chord breakdowns
- **Chord Library** - 1000+ chords, scales, and progressions with fretboard visualization
- **Practice Tester** - AI listens to your playing and verifies chord accuracy
- **Gamification** - Earn XP, unlock levels, and earn achievements
- **Dark Theme** - Beautiful, minimalistic dark UI design
- **Dashboard** - Track progress, view achievements, and practice history

## Tech Stack

### Frontend
- **React 18** - Modern UI framework
- **Vite** - Fast build tool and dev server
- **React Router** - Client-side routing
- **Axios** - HTTP client for API requests
- **CSS3** - Custom styling with gradients and animations

### Backend
- **Node.js + Express** - REST API server
- **SQLite** - Lightweight database
- **Google Gemini API** - AI-powered chord analysis and tips
- **Web Audio API** - Real-time frequency detection

## Project Structure

```
Guitar website/
├── client/                 # React frontend
│   ├── src/
│   │   ├── components/    # React components
│   │   ├── pages/         # Page components
│   │   ├── styles/        # CSS stylesheets
│   │   ├── utils/         # Utility functions
│   │   ├── hooks/         # Custom React hooks
│   │   ├── App.jsx        # Main app component
│   │   └── main.jsx       # Entry point
│   ├── public/            # Static assets
│   ├── index.html         # HTML template
│   └── package.json
│
├── server/                # Node.js backend
│   ├── database/          # SQLite setup
│   ├── routes/            # API endpoints
│   │   ├── tuner.js
│   │   ├── chords.js
│   │   ├── practice.js
│   │   ├── user.js
│   │   └── analysis.js
│   ├── utils/             # Helper functions
│   ├── server.js          # Express app
│   └── package.json
│
└── README.md
```

## Getting Started

### Prerequisites
- Node.js 16+
- npm or yarn
- Google Gemini API key

### Installation

**1. Clone the repository**
```bash
cd "Guitar website"
```

**2. Install server dependencies**
```bash
cd server
npm install
```

**3. Configure server environment**
Create a `.env` file in the `server` directory:
```
PORT=5000
GOOGLE_API_KEY=your_google_gemini_api_key_here
NODE_ENV=development
```

**4. Install client dependencies**
```bash
cd ../client
npm install
```

### Development

**Terminal 1 - Start Backend Server**
```bash
cd server
npm run dev
```
Server runs on `http://localhost:5000`

**Terminal 2 - Start Frontend Dev Server**
```bash
cd client
npm run dev
```
Client runs on `http://localhost:3000`

## API Endpoints

### Tuner
- `GET /api/tuner/standard-tuning` - Get standard tuning frequencies
- `POST /api/tuner/analyze-frequency` - Analyze detected frequency

### Chords
- `GET /api/chords` - Get all chords
- `GET /api/chords/:name` - Get specific chord
- `GET /api/chords/type/:type` - Get chords by type
- `POST /api/chords` - Add new chord

### Practice
- `POST /api/practice/session` - Record practice session
- `GET /api/practice/history/:user_id` - Get practice history
- `POST /api/practice/achievement` - Award achievement
- `GET /api/practice/achievements/:user_id` - Get user achievements

### User
- `GET /api/user/profile/:user_id` - Get user profile
- `POST /api/user/register` - Create new user
- `POST /api/user/update-experience` - Update experience/level

### Analysis (AI-Powered)
- `POST /api/analysis/analyze-song` - Analyze YouTube song for chords
- `POST /api/analysis/chord-tips` - Get AI-generated tips for chord

## Database Schema

**Users**
- id, username, email, password, level, experience, total_practice_time, created_at

**User Progress**
- id, user_id, chord_name, accuracy_level, last_practiced, times_practiced

**Achievements**
- id, user_id, achievement_name, earned_at

**Chords**
- id, name, type, notes, intervals, fret_positions, description

## Features Implemented (MVP)

✅ Real-time guitar tuner with frequency detection
✅ Chord library with sample data and filtering
✅ Practice tester with accuracy tracking and XP system
✅ User profile and dashboard with stats
✅ Achievement system
✅ Dark theme UI with responsive design
✅ Navigation and routing

## Features in Roadmap

🔜 YouTube link integration for automatic chord extraction
🔜 Advanced pitch detection using autocorrelation
🔜 Fretboard interactive visualization
🔜 Lyrics display with chord markers
🔜 Community covers and tabs sharing
🔜 Advanced achievements and leaderboards
🔜 Mobile app (React Native)
🔜 Multiplayer practice sessions

## Configuration

### Environment Variables

**Server (.env)**
```
PORT=5000
GOOGLE_API_KEY=your_key_here
NODE_ENV=development
```

### API Keys Required
- **Google Gemini API** - For chord analysis and AI tips
  - Sign up at: https://ai.google.dev/
  - Get API key from: https://makersuite.google.com/app/apikey

## Build & Deployment

**Build Frontend**
```bash
cd client
npm run build
```
Creates optimized build in `client/dist/`

**Production Server**
```bash
cd server
NODE_ENV=production npm start
```

## Browser Support
- Chrome/Edge 90+
- Firefox 88+
- Safari 14+
- Mobile browsers (responsive design)

## Performance Notes
- Autocorrelation pitch detection (~4096 FFT)
- SQLite for fast local data persistence
- Vite for optimized client builds
- Lazy loading for route components

## Troubleshooting

**Microphone not working?**
- Check browser permissions for microphone access
- Ensure HTTPS on production (required for Web Audio API)

**API requests failing?**
- Verify backend is running on port 5000
- Check CORS settings in server.js

**Database errors?**
- Delete `server/guitar.db` to reset database
- Restart server to reinitialize

## Contributing
Contributions welcome! Feel free to open issues and submit PRs.

## License
MIT License

## Author
Guitar Learning Hub - Interactive Music Learning Platform

---

**Happy Learning! 🎵🎸**
