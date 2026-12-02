# Lab 3 – Responsive Portfolio Website

## Description
An enhanced version of my Lab 2 portfolio, rebuilt with modern CSS:
- **Flexbox** for the navbar, hero section (text left, image right) and contact form
- **CSS Grid** for the Skills and Projects sections
- **Animation**: colour-changing "Full Stack Developer" text in the hero
- **Hover effects & transitions** on nav links, buttons, skill cards and project cards
- **Relative units** (`rem`, `%`, `vw`, `clamp()`, `min()`) for smooth scaling
- Consistent colour theme using CSS variables, Poppins font hierarchy and equal spacing

## Files
| File | Purpose |
| --- | --- |
| `index.html` | Page structure (Header, Hero, About, Skills, Projects, Contact, Footer) |
| `style.css` | All styling, animations and media queries |
| `avatar.svg` | Profile picture |

## How to view responsive behavior
1. Open `index.html` in Chrome / Edge / Firefox.
2. Press **F12** → click the **Toggle Device Toolbar** icon (or `Ctrl+Shift+M`).
3. Resize the viewport or pick a device preset.

**Breakpoints tested**

| Width | Behaviour |
| --- | --- |
| Desktop (> 900px) | Hero text left / image right, skills in 3 columns, projects in 2 columns |
| Tablet (≤ 900px) | Skills grid becomes 2 columns |
| Mobile (≤ 600px) | Navbar stacks, hero text sits above the image, all grids become 1 column |

## Submission
Push `index.html`, `style.css`, `avatar.svg` and this README to a GitHub repository and share the link with your faculty.
