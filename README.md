# Sudalai Ganesh M — Flutter Developer Portfolio

Production-ready, responsive Flutter Web portfolio built with Flutter 3.x, Dart 3, Material 3, and Riverpod.

## Project Structure

```text
lib/
  core/
    constants/    # AppConstants, AppSpacing (8px grid), AppRadii, AppDurations
    responsive/   # Breakpoints, ResponsiveBuilder, ResponsiveLayout, ResponsiveTypography
    theme/        # AppColors, PortfolioThemeTokens, AppTheme, themeModeProvider
    utils/        # UrlHelper, ResumeHelper (web/stub), Validators
    widgets/      # SectionWrapper, SectionHeader, ScrollReveal, HoverScaleCard, GlassCard, CustomButton, SocialIconButton
  data/
    models/       # OwnerProfile, SkillCategory, Experience, Project, Education, Certification
    portfolio_data.dart
  features/
    about/        # AboutSection & stat cards
    contact/      # ContactSection, ContactForm, pluggable ContactService (Mailto / Formspree)
    education/    # EducationSection & Certification card
    experience/   # ExperienceSection (centered desktop timeline, left-aligned mobile timeline)
    footer/       # FooterSection & BackToTopFloatingButton
    hero/         # HeroSection, HeroAvatar, HeroTypewriterText
    home/         # HomeScreen, PortfolioNavbar, MobileNavDrawer, navigation providers
    not_found/    # NotFoundScreen (404 fallback)
    projects/     # ProjectsSection, ProjectCard, ProjectDetailModal, filter providers
    skills/       # SkillsSection & animated progress bars
  main.dart
```

## Assets

- `assets/images/profile_cutout.png` — Transparent studio cutout of Sudalai Ganesh M displayed in the Hero section.
- `assets/projects/*.jpg` — Dedicated 16:9 showcase banners for all 17 projects (optimized 1280px JPEGs).
- `assets/resume/Sudalai_Ganesh_M_Resume.pdf` — Replace with the latest exported resume PDF.

## Run & Build Commands

```bash
# Install packages
flutter pub get

# Run locally in Chrome
flutter run -d chrome

# Analyze & run tests
flutter analyze
flutter test

# Build optimized production web bundle
flutter build web --release
```

## Deployment

### GitHub Pages
1. Build with your repository base path:
   ```bash
   flutter build web --release --base-href /<repo-name>/
   ```
2. Push `build/web/` to your `gh-pages` branch (or configure GitHub Actions using `peaceiris/actions-gh-pages`).
3. Enable GitHub Pages from **Settings → Pages → gh-pages branch**.

### Firebase Hosting
1. Install Firebase CLI and sign in:
   ```bash
   npm install -g firebase-tools
   firebase login
   ```
2. Initialize hosting in the project root:
   ```bash
   firebase init hosting
   ```
   - Public directory: `build/web`
   - Single-page app rewrite (`index.html`): **Yes**
3. Build and deploy:
   ```bash
   flutter build web --release
   firebase deploy --only hosting
   ```

## How to Customize

- **Content, Links & Projects**: Edit `lib/data/portfolio_data.dart` (`PortfolioData.owner`, `skillCategories`, `experiences`, `projects`, `educations`, `certifications`).
- **Colors & Gradients**: Update `lib/core/theme/app_colors.dart` (`AppColors.primary`, `secondary`, `indigo`, and dark/light surfaces).
- **Contact Backend (Direct Email)**: By default, `ContactForm` uses `FormSubmitContactService` (`https://formsubmit.co/ajax/sudalaiganesh05@gmail.com`), which sends form submissions directly to your Gmail inbox without opening Outlook. On your **first test submission** from `http://localhost` or your deployed URL, open the activation email in `sudalaiganesh05@gmail.com` and click **Activate Form** once. You can also swap it in `lib/features/contact/contact_form.dart` for `Web3FormsContactService`, `FormspreeContactService`, or `EmailJsContactService`.
- **SEO & Splash**: Edit `web/index.html` meta tags, `<title>`, and `#splash-loader` styles.
