# Spiritus Pitch Deck

## Overview
This is a comprehensive pitch deck for **Spiritus** - A Digital Wellness Ecosystem. The presentation showcases all features, technology stack, business model, roadmap, and vision.

## Author
**Sudheesh P** - Founder & Lead Developer

## Structure

The pitch deck is organized into modular sections for easy maintenance and updates:

### Main File
- `main.tex` - Main presentation file that includes all sections

### Section Files
1. `01-introduction.tex` - Problem statement, market opportunity, and vision
2. `02-solution.tex` - Spiritus solution, how it works, and unique value proposition
3. `03-features.tex` - All core features including:
   - Educational platform and courses
   - AI-powered Neha companion
   - Healthcare integration
   - Community and social features
   - Cab booking and logistics
   - Admin and management features
4. `04-technology.tex` - Complete technology stack and architecture
5. `05-business.tex` - Business model, revenue streams, competitive analysis, financials
6. `06-roadmap.tex` - Development progress, product roadmap, and KPIs
7. `07-team.tex` - Team structure and advisory board
8. `08-conclusion.tex` - Impact, investment ask, and executive summary

## Features Covered

### Educational Platform
- Multi-level course structure
- Progress tracking
- Certificates and achievements
- Topics: Mindfulness, Meditation, Self-Discipline, Stress Management, Communication Skills

### AI Companion (Neha)
- Philosophical guidance from Kapil Gupta's teachings
- Google Gemini AI powered
- Context-aware conversations
- 24/7 availability

### Healthcare Integration
- Doctor appointments and directory
- Video consultations
- Prescription management
- Hospital partnerships
- Mental health professionals

### Community Features
- Discussion forums
- Testimonials and success stories
- Peer support groups
- Upvoting and bookmarking

### Logistics
- Cab booking for medical appointments
- Driver management
- Real-time tracking
- Trip history

### Technology Stack
- **Frontend:** React.js, Vite, Tailwind CSS
- **Backend:** Node.js, Express, MongoDB
- **AI:** Google Gemini AI
- **Cloud:** Cloudinary, Vercel
- **Payment:** Razorpay
- **Security:** JWT, bcrypt, HTTPS

### Business Model
- Subscription plans (Free, Premium Monthly/Annual, Family)
- Healthcare commissions
- Cab booking fees
- Corporate wellness programs

## Compilation

To compile the presentation, use XeLaTeX or LuaLaTeX (required for fontspec package):

```bash
xelatex main.tex
xelatex main.tex  # Run twice for proper references
```

Or use the build script if available:

```bash
latexmk -xelatex main.tex
```

## Theme

This presentation uses the **SimplePlusAIC** Beamer theme, which is included in the directory:
- `beamerthemeSimplePlusAIC.sty`
- `beamercolorthemeSimplePlusAIC.sty`
- `beamerfontthemeSimplePlusAIC.sty`
- `beamerinnerthemeSimplePlusAIC.sty`

## Customization

### Colors
- Custom blue: `rgb(0.2, 0.4, 0.8)`
- Custom green: `rgb(0, 0.5, 0)`

### Fonts
The theme uses custom fonts loaded via fontspec package.

### Adding New Sections
1. Create a new `.tex` file (e.g., `09-new-section.tex`)
2. Add content using the same structure as existing sections
3. Include it in `main.tex` with `\input{09-new-section.tex}`

### Modifying Sections
Simply edit the corresponding section file. Changes will be reflected when you recompile `main.tex`.

## Tips

- Use `\makesection{Title}` to create new section dividers
- Use `\begin{block}...\end{block}` for normal blocks
- Use `\begin{alertblock}...\end{alertblock}` for alert blocks
- Use `\begin{exampleblock}...\end{exampleblock}` for example blocks
- Add `\checkmark` for checkmark symbols
- Use `\vspace{0.5cm}` to adjust vertical spacing

## Version History

- **v1.0** - Initial comprehensive pitch deck with all Spiritus features
  - Author: Sudheesh P
  - Date: October 2024
  - Complete feature coverage
  - Professional layout and design
  - Modular structure for easy maintenance

## Contact

For questions or updates about Spiritus:
- Project: Spiritus Digital Wellness Ecosystem
- Tagline: Clean Your Mind and Spirit With Us
