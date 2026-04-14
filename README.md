# FRONTENDLIB — AI AGENT REFERENCE INDEX

> **Total Libraries: 80** (70 original + 10 added via web research)

## PURPOSE

This directory (`FrontendLib`) is a local collection of 70 cloned frontend libraries.
This README is written exclusively for AI agents and coding assistants.
When an AI receives a project task, it should read this file to determine which library/libraries
to pull from, reference, or suggest installing — without needing to search the web.

**Rule for AI**: Match the task requirement to the library category → read the entry → use `install_cmd` to install it.

---

## HOW TO USE THIS FILE (AI INSTRUCTIONS)

1. Identify what the project needs (animation, UI components, icons, forms, 3D, etc.)
2. Find the matching `CATEGORY` section below.
3. Pick the correct `FOLDER` — that exact folder is cloned and available locally.
4. Use `install_cmd` to install it in the target project.
5. Use `key_exports` to know what to import.
6. Use `use_when` to validate your choice is correct.
7. Use `do_not_use_when` to avoid wrong picks.

---

## CATEGORY INDEX

- [1. UI COMPONENT LIBRARIES](#1-ui-component-libraries)
- [2. ANIMATION LIBRARIES](#2-animation-libraries)
- [3. SCROLL & PAGE TRANSITION](#3-scroll--page-transition)
- [4. MICRO-INTERACTION & EFFECTS](#4-micro-interaction--effects)
- [5. CAROUSEL & SLIDER](#5-carousel--slider)
- [6. ICONS](#6-icons)
- [7. 3D & WEBGL](#7-3d--webgl)
- [8. DATA VISUALIZATION & CHARTS](#8-data-visualization--charts)
- [9. FORMS & VALIDATION](#9-forms--validation)
- [10. DRAG AND DROP](#10-drag-and-drop)
- [11. TOAST & NOTIFICATIONS](#11-toast--notifications)
- [12. COMMAND PALETTE & OVERLAYS](#12-command-palette--overlays)
- [13. TABLE & VIRTUALIZATION](#13-table--virtualization)
- [14. PARTICLES & VISUAL EFFECTS](#14-particles--visual-effects)
- [15. DIAGRAMMING & FLOW](#15-diagramming--flow)
- [16. STYLING FOUNDATIONS](#16-styling-foundations)
- [17. SHOWCASE / ANIMATED COMPONENT SETS](#17-showcase--animated-component-sets)
- [18. UTILITY / DX TOOLS](#18-utility--dx-tools)
- [19. STATE MANAGEMENT](#19-state-management)
- [20. SCHEMA VALIDATION](#20-schema-validation)

---

## 1. UI COMPONENT LIBRARIES

These provide pre-built, styled React components (buttons, modals, inputs, cards, etc.).
Use these as the primary UI layer of any React project.

---

### FOLDER: `ui` (shadcn/ui)
```
github: https://github.com/shadcn-ui/ui
install_cmd: npx shadcn@latest init
type: copy-paste component system (NOT an npm package)
framework: React + Tailwind CSS + Radix UI
```
**use_when:**
- Building a modern React app with Tailwind CSS
- Need accessible, unstyled-then-styled components
- Want full ownership of component code (they live in your `/components/ui` folder)
- Project uses Next.js App Router

**do_not_use_when:**
- Not using Tailwind CSS
- Need a Vue/Svelte solution

**key_exports:** Button, Card, Dialog, Sheet, Dropdown, Input, Select, Checkbox, Switch, Tabs, Toast, Avatar, Badge, Skeleton, Accordion, AlertDialog, Calendar, Command, Popover, Tooltip

**notes:** Components are COPIED into your project via CLI, not imported from npm. Each component is a file you own and can edit freely.

---

### FOLDER: `ant-design`
```
github: https://github.com/ant-design/ant-design
install_cmd: npm install antd
import: import { Button } from 'antd'
type: npm package
framework: React
```
**use_when:**
- Building enterprise/admin dashboards
- Need a comprehensive set of 60+ production-ready components
- Large-scale internal tools, data-heavy apps

**do_not_use_when:**
- Building consumer apps where custom design is critical (Ant Design has a strong visual identity hard to override)
- Using Vue (use ant-design-vue instead)

**key_exports:** Button, Table, Form, Modal, Select, DatePicker, Tree, Transfer, Upload, Steps, Menu, Layout, Pagination, Drawer, Notification, Message, Spin, Tag, Badge, Carousel, Tabs, Timeline

---

### FOLDER: `material-ui`
```
github: https://github.com/mui/material-ui
install_cmd: npm install @mui/material @emotion/react @emotion/styled
import: import { Button } from '@mui/material'
type: npm package
framework: React
```
**use_when:**
- Following Google Material Design spec
- Enterprise apps or Google-style product design
- Need the most mature React UI ecosystem

**do_not_use_when:**
- Want a unique non-Material aesthetic without heavy theming work
- Bundle size is a critical constraint

**key_exports:** Button, TextField, Select, Checkbox, Radio, Switch, Dialog, Drawer, AppBar, Toolbar, Grid, Card, Menu, Tabs, Accordion, Avatar, Badge, Chip, CircularProgress, LinearProgress, Snackbar, Tooltip

---

### FOLDER: `chakra-ui`
```
github: https://github.com/chakra-ui/chakra-ui
install_cmd: npm install @chakra-ui/react @emotion/react @emotion/styled framer-motion
import: import { Box, Button } from '@chakra-ui/react'
type: npm package
framework: React
```
**use_when:**
- Need highly accessible components
- Want component-level style props (no class names, just props like `bg="blue.500"`)
- Building design-system-aware apps with theming tokens

**do_not_use_when:**
- Not using React
- Need drag-and-drop or complex table components natively

**key_exports:** Box, Stack, HStack, VStack, Button, Input, Modal, Drawer, Tooltip, Menu, Tabs, Accordion, Flex, Grid, Text, Heading, Image, Spinner, Badge, Tag, Checkbox, Switch

---

### FOLDER: `mantine`
```
github: https://github.com/mantinedev/mantine
install_cmd: npm install @mantine/core @mantine/hooks @mantine/form
import: import { Button } from '@mantine/core'
type: npm package
framework: React
```
**use_when:**
- Need 100+ components + 50+ hooks in one library
- Want beautiful defaults without heavy theming setup
- Need built-in Notifications, RichTextEditor, SpotlightSearch, DatePicker

**do_not_use_when:**
- Not using React

**key_exports:** Button, TextInput, Select, MultiSelect, DatePicker, Modal, Drawer, Notification, RichTextEditor, Spotlight (command palette), Stepper, Timeline, Code, Prism, Carousel, FileInput, PasswordInput, Loader, Overlay, Portal

**bonus hooks:** useForm, useDisclosure, useMediaQuery, useLocalStorage, useClipboard, useHotkeys, useIdle, useIntersection, useDebouncedValue

---

### FOLDER: `primitives` (Radix UI Primitives)
```
github: https://github.com/radix-ui/primitives
install_cmd: npm install @radix-ui/react-dialog @radix-ui/react-dropdown-menu (install per-component)
import: import * as Dialog from '@radix-ui/react-dialog'
type: npm package (per primitive)
framework: React
```
**use_when:**
- Building your own design system from scratch
- Need fully accessible, unstyled base components
- shadcn/ui uses this internally — reference it when customizing shadcn primitives

**do_not_use_when:**
- Need pre-styled components (use shadcn/ui or Mantine instead)

**key_exports (primitives):** Dialog, AlertDialog, DropdownMenu, ContextMenu, Select, Popover, Tooltip, Accordion, Tabs, RadioGroup, Checkbox, Switch, Slider, Toggle, HoverCard, NavigationMenu, Separator, ScrollArea, Avatar

---

### FOLDER: `headlessui`
```
github: https://github.com/tailwindlabs/headlessui
install_cmd: npm install @headlessui/react
import: import { Dialog, Transition } from '@headlessui/react'
type: npm package
framework: React + Vue
```
**use_when:**
- Using Tailwind CSS and need accessible headless components
- Official Tailwind Labs companion library

**key_exports:** Combobox, Listbox, Dialog, Disclosure, Menu, Popover, RadioGroup, Switch, Tab, Transition

---

### FOLDER: `nextui`
```
github: https://github.com/nextui-org/nextui
install_cmd: npm install @nextui-org/react framer-motion
import: import { Button } from '@nextui-org/react'
type: npm package
framework: React (Next.js optimized)
```
**use_when:**
- Building Next.js apps
- Want beautiful default styles without heavy configuration
- Need glassmorphism/modern aesthetic out of the box

**key_exports:** Button, Card, Input, Navbar, Modal, Dropdown, Checkbox, Switch, Table, Spinner, Tooltip, Avatar, Badge, Chip, Skeleton, Progress, Slider, Tabs, Pagination, Image

---

### FOLDER: `react-spectrum` (Adobe React Aria)
```
github: https://github.com/adobe/react-spectrum
install_cmd: npm install react-aria-components
import: import { Button, TextField, Select } from 'react-aria-components'
type: npm package
framework: React
```
**use_when:**
- Accessibility is a TOP priority (WCAG 2.1 compliance required)
- Need components that work perfectly with screen readers and keyboard-only navigation
- Building apps for government, healthcare, or enterprise requiring ADA compliance
- Need internationalization (30+ languages, RTL, date/number formatting)

**do_not_use_when:**
- Need pre-styled components out of the box (these are completely unstyled)
- Speed of initial setup is critical

**key_exports:** Button, TextField, Select, ComboBox, DatePicker, DateRangePicker, Dialog, Menu, ListBox, Table, Tabs, NumberField, SearchField, Slider, Switch, Checkbox, RadioGroup, ToggleButton

**notes:** React Aria Components is the high-level API. React Aria hooks (lower level) are also available for maximum customization.

---

### FOLDER: `themes` (Radix Themes)
```
github: https://github.com/radix-ui/themes
install_cmd: npm install @radix-ui/themes
import: import { Button, Card } from '@radix-ui/themes'
type: npm package
framework: React
```
**use_when:**
- Want Radix primitives with a beautiful default theme applied
- Building SaaS dashboards or internal tools with clean aesthetics

**key_exports:** Button, Card, TextField, Select, Checkbox, Dialog, Table, Badge, Avatar, Callout, Code, Heading, Text, Flex, Grid, Box, Separator

---

### FOLDER: `daisyui`
```
github: https://github.com/saadeghi/daisyui
install_cmd: npm install daisyui (add to tailwind.config.js plugins)
import: CSS class-based — no JS imports needed
type: Tailwind CSS plugin
framework: Any (framework-agnostic CSS classes)
```
**use_when:**
- Using Tailwind CSS and want pre-built component class utilities
- Building multi-theme apps (30+ built-in themes including dark)
- Need fast prototyping with zero JS overhead

**key_exports (CSS classes):** btn, card, modal, dropdown, menu, navbar, badge, alert, toast, tooltip, input, select, checkbox, toggle, range, progress, loading, avatar, badge, table, steps, hero, stat, carousel

---

## 2. ANIMATION LIBRARIES

Use these to add motion, transitions, and animation to UI elements.

---

### FOLDER: `motion` (Framer Motion / Motion)
```
github: https://github.com/motiondivision/motion
install_cmd: npm install motion
import: import { motion, AnimatePresence } from 'motion/react'
type: npm package
framework: React (also vanilla JS via motion/mini)
```
**use_when:**
- React app needs any kind of animation
- Layout animations (elements moving position when state changes)
- Gesture-based animations (drag, hover, tap)
- Page transitions
- Scroll-linked animations
- This is the DEFAULT choice for React animation

**do_not_use_when:**
- Need timeline-based complex sequencing (use GSAP instead)
- Vanilla JS project without React (use motionone instead)

**key_exports:** motion (component wrapper), AnimatePresence, useAnimation, useMotionValue, useScroll, useTransform, useSpring, useInView, animate, scroll, stagger

---

### FOLDER: `GSAP`
```
github: https://github.com/greensock/GSAP
install_cmd: npm install gsap
import: import gsap from 'gsap'
type: npm package
framework: Framework-agnostic (works with React, Vue, vanilla JS)
```
**use_when:**
- Complex, sequenced, timeline-based animations
- ScrollTrigger-powered scroll animations
- SVG animations
- Game-like UI or cinematic web experiences
- Need frame-perfect animation control
- Performance is critical (GSAP is the fastest JS animation engine)

**key_exports:** gsap.to(), gsap.from(), gsap.fromTo(), gsap.timeline(), gsap.set(), ScrollTrigger (plugin), Draggable (plugin), TextPlugin, MorphSVGPlugin

---

### FOLDER: `anime`
```
github: https://github.com/juliangarnier/anime
install_cmd: npm install animejs
import: import anime from 'animejs'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Lightweight alternative to GSAP
- Animating CSS properties, SVG, DOM attributes
- Need simple sequencing without GSAP's complexity
- Vanilla JS projects

**key_exports:** anime({ targets, duration, easing, keyframes }), anime.timeline(), anime.stagger()

---

### FOLDER: `react-spring`
```
github: https://github.com/pmndrs/react-spring
install_cmd: npm install @react-spring/web
import: import { useSpring, animated } from '@react-spring/web'
type: npm package
framework: React
```
**use_when:**
- Need physics-based (spring/mass/tension) animations in React
- Natural, fluid motion that responds to interruption
- Prefer data-driven animation over CSS keyframes

**key_exports:** useSpring, useSprings, useTrail, useTransition, useChain, animated (component factory)

---

### FOLDER: `animxyz`
```
github: https://github.com/ingram-projects/animxyz
install_cmd: npm install @animxyz/core
            // React: npm install @animxyz/react
import: import '@animxyz/core'
       // React: import { XyzTransition } from '@animxyz/react'
type: npm package
framework: React, Vue, vanilla HTML/CSS
```
**use_when:**
- Need composable CSS variable-based animations with zero JS overhead
- Declarative animation via HTML attributes: `xyz="fade up duration-10"`
- Want staggered list animations without writing keyframes
- Framework-agnostic CSS-first approach

**key_exports:** XyzTransition (React), XyzTransitionGroup, xyz attribute (HTML), CSS variables (--xyz-*)

**key_utilities (xyz attribute values):** fade, up, down, left, right, flip-up, flip-left, rotate-right, small, big, ease-in, ease-out, duration-1 thru duration-10, delay-1 thru delay-10, stagger, iterate-infinite

---

### FOLDER: `motion-primitives`
```
github: https://github.com/ibelick/motion-primitives
website: https://motion-primitives.com
type: copy-paste animated components
framework: React + Framer Motion (motion library)
```
**use_when:**
- Need lower-level, composable animation primitives built on Framer Motion
- Want more flexible/customizable building blocks than Magic UI or Aceternity
- Text animations, transition effects, cursor effects, in-view animations

**key_components:** InView, AnimatedGroup, TextEffect, AnimatedNumber, Cursor, Dock, Disclosure, BlurFade, TransitionPanel, Accordion, SpinnerAnimation, ProgressBar, AnimatedBackground

---

### FOLDER: `motionone`
```
github: https://github.com/motiondivision/motionone
install_cmd: npm install motion
import: import { animate, scroll, inView } from 'motion'
type: npm package
framework: Vanilla JS (no React dependency)
```
**use_when:**
- Vanilla JS project needs animation
- Need tiny bundle size (~18KB)
- Web Components or non-React framework

**key_exports:** animate(), scroll(), inView(), timeline(), stagger()

---

### FOLDER: `tween.js`
```
github: https://github.com/tweenjs/tween.js
install_cmd: npm install @tweenjs/tween.js
import: import * as TWEEN from '@tweenjs/tween.js'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Need simple property tweening in vanilla JS
- Three.js scenes needing smooth value transitions
- Game loops where you control the update tick

**key_exports:** new TWEEN.Tween(object), tween.to(), tween.start(), tween.update(), TWEEN.Easing

---

### FOLDER: `popmotion`
```
github: https://github.com/popmotion/popmotion
install_cmd: npm install popmotion
import: import { animate, spring, decay } from 'popmotion'
type: npm package
framework: Framework-agnostic (powers Framer Motion internally)
```
**use_when:**
- Need low-level animation primitives
- Custom physics simulations
- Building your own animation library on top

**key_exports:** animate(), spring(), decay(), inertia(), keyframes()

---

### FOLDER: `lottie-web`
```
github: https://github.com/airbnb/lottie-web
install_cmd: npm install lottie-web
import: import lottie from 'lottie-web'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Designer provides an After Effects animation exported as JSON (`.json` Lottie file)
- Need to play complex vector animations without coding them manually
- Loading spinners, onboarding illustrations, success/error states

**key_exports:** lottie.loadAnimation({ container, animationData, renderer: 'svg' })

---

### FOLDER: `rive-react`
```
github: https://github.com/rive-app/rive-react
install_cmd: npm install @rive-app/react-canvas
import: import { useRive } from '@rive-app/react-canvas'
type: npm package
framework: React
```
**use_when:**
- Designer provides a `.riv` file from Rive editor
- Need interactive, state-machine-driven animations (hover = different animation state)
- More powerful than Lottie (supports interactivity)

**key_exports:** useRive(), RiveComponent, useStateMachineInput()

---

### FOLDER: `motion-canvas`
```
github: https://github.com/motion-canvas/motion-canvas
install_cmd: npm create motion-canvas@latest
type: standalone animation tool (not imported into projects)
framework: TypeScript
```
**use_when:**
- Creating programmatic video animations (like 3Blue1Brown / Manim style)
- NOT for web UI animation — this renders MP4/WebM video files

**notes:** This is a video production tool, not a UI animation library.

---

### FOLDER: `theatre`
```
github: https://github.com/theatre-js/theatre
install_cmd: npm install @theatre/core @theatre/studio
import: import studio from '@theatre/studio'
type: npm package
framework: Framework-agnostic (React + Three.js integrations available)
```
**use_when:**
- Need a visual animation editor/timeline in the browser
- Complex cinematic web sequences with precise timing control
- Works well with Three.js scenes

**key_exports:** studio.initialize(), getProject(), sheet.object(), sheet.sequence

---

### FOLDER: `auto-animate`
```
github: https://github.com/formkit/auto-animate
install_cmd: npm install @formkit/auto-animate
import: import autoAnimate from '@formkit/auto-animate'
      // React: import { useAutoAnimate } from '@formkit/auto-animate/react'
type: npm package
framework: React, Vue, Solid, Angular, vanilla JS
```
**use_when:**
- Need zero-config add/remove/reorder animations on a list or container
- One-line solution: attach to a parent element and children animate automatically

**key_exports:** autoAnimate(el), useAutoAnimate() (React hook)

---

## 3. SCROLL & PAGE TRANSITION

Use these to control scroll behavior, smooth scrolling, and scroll-triggered reveals.

---

### FOLDER: `lenis`
```
github: https://github.com/darkroomengineering/lenis
install_cmd: npm install lenis
import: import Lenis from 'lenis'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Need buttery smooth scroll behavior (replaces native scroll momentum)
- Creative/portfolio sites where scroll feel matters
- Combine with GSAP ScrollTrigger for scroll-linked animations

**key_exports:** new Lenis({ lerp, duration, easing }), lenis.on('scroll', cb), lenis.raf(time)

---

### FOLDER: `locomotive-scroll`
```
github: https://github.com/locomotivemtl/locomotive-scroll
install_cmd: npm install locomotive-scroll
import: import LocomotiveScroll from 'locomotive-scroll'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Need smooth scroll + parallax effects
- Creative agency / portfolio sites
- data-scroll attributes on elements for automatic parallax

**notes:** Lenis is lighter and more actively maintained. Use Lenis for new projects.

---

### FOLDER: `scrollreveal`
```
github: https://github.com/scrollreveal/scrollreveal
install_cmd: npm install scrollreveal
import: import ScrollReveal from 'scrollreveal'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Quick scroll-triggered reveal animations without complex setup
- Vanilla JS / non-React projects

**key_exports:** ScrollReveal().reveal('.selector', { delay, distance, duration, origin })

---

### FOLDER: `aos`
```
github: https://github.com/michalsnik/aos
install_cmd: npm install aos
import: import AOS from 'aos'; import 'aos/dist/aos.css'
type: npm package
framework: Framework-agnostic (CSS class-based)
```
**use_when:**
- Simplest possible scroll animation: add `data-aos="fade-up"` to any HTML element
- No JS animation logic needed — fully declarative via HTML attributes

**key_exports (data attributes):** data-aos="fade-up|fade-down|flip-left|zoom-in|slide-right", data-aos-delay, data-aos-duration, data-aos-offset

---

## 4. MICRO-INTERACTION & EFFECTS

---

### FOLDER: `tippyjs`
```
github: https://github.com/atomiks/tippyjs
install_cmd: npm install tippy.js
import: import tippy from 'tippy.js'; import 'tippy.js/dist/tippy.css'
       // React: npm install @tippyjs/react
type: npm package
framework: Framework-agnostic (React wrapper available)
```
**use_when:**
- Need tooltips, popovers, or dropdowns with precise positioning
- More control than native browser tooltips

**key_exports:** tippy(element, { content, placement, trigger, animation })

---

### FOLDER: `Sortable` (SortableJS)
```
github: https://github.com/SortableJS/Sortable
install_cmd: npm install sortablejs
import: import Sortable from 'sortablejs'
type: npm package
framework: Framework-agnostic (React wrappers: react-sortablejs)
```
**use_when:**
- Need drag-and-drop list reordering without a full DnD framework
- Simpler than dnd-kit for basic list reorder tasks

**key_exports:** new Sortable(el, { animation, group, onEnd })

---

### FOLDER: `typed.js`
```
github: https://github.com/mattboldt/typed.js
install_cmd: npm install typed.js
import: import Typed from 'typed.js'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Hero sections needing typewriter/typing animation effect
- Cycling through multiple strings with typing/deleting effect

**key_exports:** new Typed('#el', { strings: ['Hello', 'World'], typeSpeed: 50, loop: true })

---

### FOLDER: `countUp.js`
```
github: https://github.com/inorganik/countUp.js
install_cmd: npm install countup.js
import: import { CountUp } from 'countup.js'
type: npm package
framework: Framework-agnostic (React hook available)
```
**use_when:**
- Animating numbers (statistics, metrics, dashboard KPIs)
- On-scroll count-up effect for "100k users", "$2M revenue" style sections

**key_exports:** new CountUp(element, endValue, options), countUp.start()

---

### FOLDER: `nprogress`
```
github: https://github.com/rstacruz/nprogress
install_cmd: npm install nprogress
import: import NProgress from 'nprogress'; import 'nprogress/nprogress.css'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Slim progress bar at top of page during navigation/loading
- Used in Next.js for route change indicators

**key_exports:** NProgress.start(), NProgress.done(), NProgress.configure({ showSpinner })

---

### FOLDER: `react-loading-skeleton`
```
github: https://github.com/dvtng/react-loading-skeleton
install_cmd: npm install react-loading-skeleton
import: import Skeleton from 'react-loading-skeleton'; import 'react-loading-skeleton/dist/skeleton.css'
type: npm package
framework: React
```
**use_when:**
- Show skeleton loading placeholders while data is fetching
- Any card, list, or text content that loads asynchronously

**key_exports:** <Skeleton width={200} height={20} count={3} />

---

### FOLDER: `atropos`
```
github: https://github.com/nolimits4web/atropos
install_cmd: npm install atropos
import: import Atropos from 'atropos/react'
type: npm package
framework: React, Vue, vanilla JS
```
**use_when:**
- 3D parallax tilt/hover card effects
- Hero sections, product cards, portfolio cards with depth effect

**key_exports:** <Atropos className="card"> (wrap content, children get depth layers via data-atropos-offset)

---

### FOLDER: `Hover` (Hover.css)
```
github: https://github.com/IanLunn/Hover
install_cmd: npm install hover.css
import: import 'hover.css'
type: CSS-only (class names)
framework: Framework-agnostic
```
**use_when:**
- Quick CSS hover effects (grow, shrink, sweep, bounce, rotate, etc.)
- No JS needed — just add class names like `hvr-grow`, `hvr-sweep-to-right`

**key_exports (CSS classes):** hvr-grow, hvr-shrink, hvr-pulse, hvr-bounce-in, hvr-rotate, hvr-sweep-to-right, hvr-underline-from-left, hvr-float, hvr-shadow

---

### FOLDER: `floating-ui`
```
github: https://github.com/floating-ui/floating-ui
install_cmd: npm install @floating-ui/react
import: import { useFloating, offset, flip, shift } from '@floating-ui/react'
type: npm package
framework: React, Vue, DOM (framework-specific packages)
```
**use_when:**
- Need precise tooltip/popover/dropdown positioning logic
- Powering custom floated UI elements (custom tooltips, date pickers, menus)
- Used internally by shadcn/ui, Radix, and Mantine

**key_exports:** useFloating(), offset(), flip(), shift(), autoPlacement(), arrow()

---

## 5. CAROUSEL & SLIDER

---

### FOLDER: `swiper`
```
github: https://github.com/nolimits4web/swiper
install_cmd: npm install swiper
import: import { Swiper, SwiperSlide } from 'swiper/react'; import 'swiper/css'
type: npm package
framework: React, Vue, Angular, vanilla JS
```
**use_when:**
- Full-featured touch slider/carousel
- Mobile-first swiping
- Need autoplay, pagination, navigation arrows, lazy loading

**key_exports:** <Swiper>, <SwiperSlide>, modules: [Autoplay, Pagination, Navigation, EffectFade, EffectCoverflow]

---

### FOLDER: `embla-carousel`
```
github: https://github.com/davidjerleke/embla-carousel
install_cmd: npm install embla-carousel-react
import: import useEmblaCarousel from 'embla-carousel-react'
type: npm package
framework: React, Vue, Solid, vanilla JS
```
**use_when:**
- Lightweight, performant carousel (used by shadcn/ui carousel component)
- Need precise low-level carousel control
- Prefer headless (full style control)

**key_exports:** useEmblaCarousel([options]), emblaApi.scrollNext(), emblaApi.scrollPrev(), emblaApi.selectedScrollSnap()

---

### FOLDER: `splide`
```
github: https://github.com/Splidejs/splide
install_cmd: npm install @splidejs/react-splide
import: import { Splide, SplideSlide } from '@splidejs/react-splide'; import '@splidejs/react-splide/css'
type: npm package
framework: React, Vue, vanilla JS
```
**use_when:**
- Accessible slider/carousel
- Need thumbnail navigation, sync between sliders, video slides

**key_exports:** <Splide options={{type: 'loop', perPage: 3}}>, <SplideSlide>

---

## 6. ICONS

---

### FOLDER: `lucide`
```
github: https://github.com/lucide-icons/lucide
install_cmd: npm install lucide-react
import: import { Camera, Home, Settings } from 'lucide-react'
type: npm package
framework: React (also Vue, Solid, Svelte, Angular)
```
**use_when:**
- DEFAULT icon choice for React projects
- Used by shadcn/ui — matches its aesthetic
- Need clean, consistent, 24x24 stroke icons

**available icons:** 1500+ icons — covers all common UI needs

---

### FOLDER: `heroicons`
```
github: https://github.com/tailwindlabs/heroicons
install_cmd: npm install @heroicons/react
import: import { BeakerIcon } from '@heroicons/react/24/solid'
type: npm package
framework: React, Vue
```
**use_when:**
- Using Tailwind CSS (official Tailwind team icons)
- Need outline and solid variants
- 300 hand-crafted SVG icons

---

### FOLDER: `phosphor-icons`
```
github: https://github.com/phosphor-icons/phosphor-icons
install_cmd: npm install @phosphor-icons/react
import: import { Horse, Heart } from '@phosphor-icons/react'
type: npm package
framework: React (also Vue, Elm, Svelte)
```
**use_when:**
- Need 6 different weight variants per icon (thin, light, regular, bold, fill, duotone)
- 1400+ icons with maximum design flexibility

---

### FOLDER: `tabler-icons`
```
github: https://github.com/tabler/tabler-icons
install_cmd: npm install @tabler/icons-react
import: import { IconHome, IconUser } from '@tabler/icons-react'
type: npm package
framework: React, Vue, Svelte, Angular
```
**use_when:**
- Need the largest icon set (5000+ icons)
- Building dashboards or admin panels
- Matching Tabler dashboard aesthetic

---

## 7. 3D & WEBGL

---

### FOLDER: `three.js`
```
github: https://github.com/mrdoob/three.js
install_cmd: npm install three
import: import * as THREE from 'three'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Any 3D rendering on the web
- 3D models, scenes, lighting, shadows, particle systems
- WebGL-powered interactive experiences

**key_exports:** Scene, Camera (PerspectiveCamera), Renderer (WebGLRenderer), Geometry, Material, Mesh, Light (AmbientLight, DirectionalLight), Loader (GLTFLoader, TextureLoader), Clock, Raycaster

---

### FOLDER: `react-three-fiber`
```
github: https://github.com/pmndrs/react-three-fiber
install_cmd: npm install @react-three/fiber three
import: import { Canvas, useFrame } from '@react-three/fiber'
type: npm package
framework: React
```
**use_when:**
- Building 3D scenes IN a React app declaratively
- Wrap Three.js objects as JSX components
- State/hooks drive 3D scene updates

**key_exports:** <Canvas>, useFrame(), useThree(), useLoader(), extend()

---

### FOLDER: `drei`
```
github: https://github.com/pmndrs/drei
install_cmd: npm install @react-three/drei
import: import { OrbitControls, Stars, Text, Box } from '@react-three/drei'
type: npm package
framework: React (React Three Fiber only)
```
**use_when:**
- Using React Three Fiber and need helpers
- Adds 80+ useful abstractions: controls, shaders, physics helpers, loaders, text, environment maps

**key_exports:** OrbitControls, Stars, Float, Text, Html, Image, Box, Sphere, Plane, Cylinder, Environment, Sky, Cloud, Sparkles, useGLTF, useTexture, useProgress, ScrollControls

---

### FOLDER: `leva`
```
github: https://github.com/pmndrs/leva
install_cmd: npm install leva
import: import { useControls } from 'leva'
type: npm package
framework: React
```
**use_when:**
- Need a GUI control panel to tweak 3D scene values in real-time
- Development tool for React Three Fiber scenes

**key_exports:** useControls({ color: '#fff', speed: { value: 1, min: 0, max: 10 } })

---

### FOLDER: `ogl`
```
github: https://github.com/oframe/ogl
install_cmd: npm install ogl
import: import { Renderer, Camera, Geometry, Program, Mesh } from 'ogl'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Need a minimal WebGL library (lighter than Three.js)
- Custom WebGL shaders with minimal abstraction
- Performance-critical visual effects

---

## 8. DATA VISUALIZATION & CHARTS

---

### FOLDER: `d3`
```
github: https://github.com/d3/d3
install_cmd: npm install d3
import: import * as d3 from 'd3'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Building fully custom, bespoke data visualizations
- Need total control over SVG rendering
- Complex charts not available in Chart.js or Recharts

**key_exports:** d3.select(), d3.scaleLinear(), d3.axisBottom(), d3.line(), d3.pie(), d3.arc(), d3.forceSimulation(), d3.geoPath(), d3.zoom()

---

### FOLDER: `Chart.js`
```
github: https://github.com/chartjs/Chart.js
install_cmd: npm install chart.js
import: import { Chart } from 'chart.js'
       // React: npm install react-chartjs-2
type: npm package
framework: Framework-agnostic (React wrapper: react-chartjs-2)
```
**use_when:**
- Standard charts quickly: bar, line, pie, doughnut, radar, scatter, bubble
- Canvas-based rendering (better performance for large datasets vs SVG)

**key_exports (chart types):** Bar, Line, Pie, Doughnut, Radar, Scatter, Bubble, PolarArea

---

### FOLDER: `recharts`
```
github: https://github.com/recharts/recharts
install_cmd: npm install recharts
import: import { LineChart, Line, XAxis, YAxis } from 'recharts'
type: npm package
framework: React only
```
**use_when:**
- React project needs charts with declarative JSX API
- SVG-based, composable chart components
- Used by shadcn/ui chart components

**key_exports:** LineChart, BarChart, PieChart, AreaChart, RadarChart, ScatterChart, ComposedChart, ResponsiveContainer, XAxis, YAxis, CartesianGrid, Tooltip, Legend, Line, Bar, Area

---

### FOLDER: `mermaid`
```
github: https://github.com/mermaid-js/mermaid
install_cmd: npm install mermaid
import: import mermaid from 'mermaid'
type: npm package
framework: Framework-agnostic
```
**use_when:**
- Rendering diagrams from text syntax (flowchart, sequence diagram, ER diagram, Gantt chart)
- Documentation sites, README renderers, dev tools

**key_exports:** mermaid.initialize(), mermaid.render(id, graphDefinition)

---

## 9. FORMS & VALIDATION

---

### FOLDER: `react-hook-form`
```
github: https://github.com/react-hook-form/react-hook-form
install_cmd: npm install react-hook-form
import: import { useForm } from 'react-hook-form'
type: npm package
framework: React
```
**use_when:**
- Any form in a React app
- Best-in-class performance (uncontrolled inputs, minimal re-renders)
- Works with Zod/Yup for schema validation
- Integrates with shadcn/ui Form components

**key_exports:** useForm(), register(), handleSubmit(), formState.errors, Controller, useFieldArray(), watch(), setValue(), reset()

---

### FOLDER: `vaul`
```
github: https://github.com/emilkowalski/vaul
install_cmd: npm install vaul
import: import { Drawer } from 'vaul'
type: npm package
framework: React
```
**use_when:**
- Need a bottom sheet / drawer component for mobile-friendly UX
- Used by shadcn/ui Drawer component internally
- Swipe-to-dismiss, snap points, nested drawers

**key_exports:** Drawer.Root, Drawer.Trigger, Drawer.Portal, Drawer.Overlay, Drawer.Content, Drawer.Title, Drawer.Description, Drawer.Close

---

### FOLDER: `input-otp`
```
github: https://github.com/guilhermerodz/input-otp
install_cmd: npm install input-otp
import: import { OTPInput, SlotProps } from 'input-otp'
type: npm package
framework: React
```
**use_when:**
- Need OTP/PIN/verification code input fields
- Used by shadcn/ui InputOTP component
- Handles paste, keyboard navigation, accessibility for digit inputs

**key_exports:** OTPInput (main component), OTPInputContext, REGEXP_ONLY_DIGITS, REGEXP_ONLY_CHARS

---

### FOLDER: `react-day-picker`
```
github: https://github.com/gpbl/react-day-picker
install_cmd: npm install react-day-picker
import: import { DayPicker } from 'react-day-picker'; import 'react-day-picker/dist/style.css'
type: npm package
framework: React
```
**use_when:**
- Need a date picker / calendar component
- Used by shadcn/ui Calendar component
- Need date range selection, disabled dates, month navigation

**key_exports:** <DayPicker mode="single|range|multiple" selected={date} onSelect={setDate} />

---

## 10. DRAG AND DROP

---

### FOLDER: `dnd-kit`
```
github: https://github.com/clauderic/dnd-kit
install_cmd: npm install @dnd-kit/core @dnd-kit/sortable @dnd-kit/utilities
import: import { DndContext, useSortable } from '@dnd-kit/sortable'
type: npm package
framework: React
```
**use_when:**
- Drag-and-drop in React (the modern standard)
- Kanban boards, sortable lists, file uploaders
- Keyboard-accessible drag and drop
- More powerful and React-native than SortableJS

**key_exports:** DndContext, useDraggable, useDroppable, useSortable, SortableContext, DragOverlay, arrayMove, verticalListSortingStrategy

---

## 11. TOAST & NOTIFICATIONS

---

### FOLDER: `sonner`
```
github: https://github.com/emilkowalski/sonner
install_cmd: npm install sonner
import: import { Toaster, toast } from 'sonner'
type: npm package
framework: React
```
**use_when:**
- Modern, animated toast notifications in React
- Used by shadcn/ui (Sonner is the recommended toast)
- Beautiful stacked toast UI with promise support

**key_exports:** <Toaster />, toast('message'), toast.success(), toast.error(), toast.promise(), toast.loading()

---

### FOLDER: `react-hot-toast`
```
github: https://github.com/timolins/react-hot-toast
install_cmd: npm install react-hot-toast
import: import toast, { Toaster } from 'react-hot-toast'
type: npm package
framework: React
```
**use_when:**
- Quick, lightweight React toast notifications
- Alternative to Sonner

**key_exports:** <Toaster />, toast(), toast.success(), toast.error(), toast.custom()

---

## 12. COMMAND PALETTE & OVERLAYS

---

### FOLDER: `cmdk`
```
github: https://github.com/pacocoursey/cmdk
install_cmd: npm install cmdk
import: import { Command } from 'cmdk'
type: npm package
framework: React
```
**use_when:**
- Building a command palette (Cmd+K / Ctrl+K search)
- Used by shadcn/ui Command component
- Spotlight-style search within your app

**key_exports:** <Command>, <Command.Input>, <Command.List>, <Command.Item>, <Command.Group>, <Command.Empty>

---

## 13. TABLE & VIRTUALIZATION

---

### FOLDER: `table` (TanStack Table)
```
github: https://github.com/TanStack/table
install_cmd: npm install @tanstack/react-table
import: import { useReactTable, getCoreRowModel } from '@tanstack/react-table'
type: npm package
framework: React, Vue, Solid, Svelte (headless)
```
**use_when:**
- Building complex data tables (sorting, filtering, pagination, column resizing, row selection)
- Used by shadcn/ui DataTable
- Need full control over table HTML (headless)

**key_exports:** useReactTable(), getCoreRowModel(), getSortedRowModel(), getFilteredRowModel(), getPaginationRowModel(), flexRender(), ColumnDef

---

### FOLDER: `virtual` (TanStack Virtual)
```
github: https://github.com/TanStack/virtual
install_cmd: npm install @tanstack/react-virtual
import: import { useVirtualizer } from '@tanstack/react-virtual'
type: npm package
framework: React, Vue, Solid (headless)
```
**use_when:**
- Rendering huge lists (10k+ items) without performance loss
- Virtualized table rows, infinite scroll, large dropdowns

**key_exports:** useVirtualizer({ count, estimateSize, getScrollElement })

---

## 14. PARTICLES & VISUAL EFFECTS

---

### FOLDER: `tsparticles`
```
github: https://github.com/tsparticles/tsparticles
install_cmd: npm install @tsparticles/react @tsparticles/slim
import: import Particles, { initParticlesEngine } from '@tsparticles/react'
type: npm package
framework: React, Vue, Angular, vanilla JS
```
**use_when:**
- Particle backgrounds (snow, confetti, stars, floating dots, network nodes)
- Hero section visual effects
- Interactive particle systems that respond to mouse

**key_exports:** <Particles id="particles" options={config} />, initParticlesEngine()

---

## 15. DIAGRAMMING & FLOW

---

### FOLDER: `xyflow`
```
github: https://github.com/xyflow/xyflow
install_cmd: npm install @xyflow/react
import: import { ReactFlow, addEdge, useNodesState } from '@xyflow/react'
type: npm package
framework: React (also Svelte: @xyflow/svelte)
```
**use_when:**
- Node-based editors (workflow builders, logic flow, mind maps, org charts)
- Interactive graph/network diagrams
- Drag + connect + customize node UIs

**key_exports:** <ReactFlow nodes edges onNodesChange onEdgesChange onConnect />, Background, Controls, MiniMap, Handle, addEdge, useNodesState, useEdgesState

---

## 16. STYLING FOUNDATIONS

---

### FOLDER: `tailwindcss`
```
github: https://github.com/tailwindlabs/tailwindcss
install_cmd: npm install tailwindcss @tailwindcss/vite (v4) OR npm install -D tailwindcss postcss autoprefixer (v3)
type: CSS framework (PostCSS plugin)
framework: Framework-agnostic
```
**use_when:**
- Utility-first CSS for any project
- REQUIRED by shadcn/ui, daisyui, headlessui, tailwind-variants
- Building design systems

**key concepts:** Utility classes (flex, p-4, text-xl, bg-blue-500), responsive prefixes (sm:, md:, lg:), dark: prefix, arbitrary values (w-[300px])

---

### FOLDER: `tailwind-variants`
```
github: https://github.com/nextui-org/tailwind-variants
install_cmd: npm install tailwind-variants
import: import { tv } from 'tailwind-variants'
type: npm package
framework: Framework-agnostic (Tailwind CSS required)
```
**use_when:**
- Creating type-safe variant-based component styles with Tailwind
- Alternative to CVA (class-variance-authority) used by shadcn/ui

**key_exports:** tv({ base, variants, compoundVariants, defaultVariants })

---

## 17. SHOWCASE / ANIMATED COMPONENT SETS

These are copy-paste animated component collections (not traditional npm packages).

---

### FOLDER: `magicui`
```
github: https://github.com/magicuidesign/magicui
website: https://magicui.design
install: npx magicui-cli@latest add [component-name]
type: copy-paste (similar to shadcn/ui)
framework: React + Tailwind CSS + Framer Motion
```
**use_when:**
- Need animated components beyond shadcn/ui's range
- Beam effects, animated borders, particle text, orbiting circles, shiny buttons, bento grid, number ticker, typing animation

**key_components:** AnimatedBeam, BorderBeam, AnimatedGridPattern, Particles, Ripple, Confetti, Marquee, TypingAnimation, NumberTicker, BentoGrid, MagicCard, ShinyButton, OrbitingCircles, Meteors, DotPattern

---

### FOLDER: `react-bits`
```
github: https://github.com/DavidHDev/react-bits
website: https://reactbits.dev
type: copy-paste animated components
framework: React + Tailwind CSS or CSS Modules
```
**use_when:**
- Need creative text animations, background effects, and UI interactions
- Animated backgrounds, blur text, split text, scroll velocity, noise effect

**key_components:** AnimatedText, BlurText, SplitText, ScrollVelocity, GlitchText, CountingNumbers, RotatingText, CircularText, TiltCard, MagnetLines, NoisyCard, ThreeDScene backgrounds

---

### FOLDER: `aceternity-ui` (local alias for aceternity/ui)
```
github: https://github.com/aceternity/ui
website: https://ui.aceternity.com
type: copy-paste animated components
framework: React + Tailwind CSS + Framer Motion
```
**use_when:**
- Need high-impact animated sections for landing pages
- Spotlight effect, 3D card, lamp effect, wavy text, background beams, tracing beam, meteor shower

**key_components:** Spotlight, CardHoverEffect, LampContainer, WavyBackground, BackgroundBeams, TracingBeam, TextGenerateEffect, AnimatedTooltip, InfiniteMovingCards, MovingBorderButton, StickyScrollReveal

---

### FOLDER: `animata`
```
github: https://github.com/codse/animata
website: https://animata.design
type: copy-paste animated components
framework: React + Tailwind CSS + Framer Motion
```
**use_when:**
- Need hand-crafted, unique animation snippets not found in Magic UI or Aceternity
- Bento grid layouts, fancy border effects, loader animations, card effects
- More experimental/creative than Magic UI

**key_components:** Bento grid, AnimatedBorder, GradientCard, LetterSwap, StackedCards, WaterDropEffect, TextCycle, FlipWords, Particles, AnimatedList, ShimmerButton, GlowBorder

---

### FOLDER: `eldoraui`
```
github: https://github.com/karthikmudunuri/eldoraui
website: https://eldoraui.site
type: copy-paste animated components
framework: React + Tailwind CSS + Framer Motion
```
**use_when:**
- Need additional animated components beyond Magic UI and Aceternity UI
- Hero sections, feature grids, pricing tables with animations
- Newer library with fresh component designs

**key_components:** HeroSection, FeatureGrid, PricingTable, AnimatedCard, GlowButton, GradientText, FloatingNav, BackgroundGradient, SpotlightCard

---

### FOLDER: `syntax-ui` (local clone)
```
github: https://github.com/syntax-ui/syntax-ui
website: https://syntaxui.com
type: copy-paste animated Tailwind components
framework: React + Tailwind CSS
```
**use_when:**
- Quick animated UI components for modern sites
- Minimal, clean animated interactions

---

### FOLDER: `cult-ui` (local clone)
```
website: https://www.cult-ui.com
type: copy-paste animated components
framework: React + Tailwind CSS + Framer Motion
```
**use_when:**
- Unique, expressive animated UI components with distinct style

---

## 19. STATE MANAGEMENT

Use these to manage global/shared state across React components without prop drilling.

---

### FOLDER: `zustand`
```
github: https://github.com/pmndrs/zustand
install_cmd: npm install zustand
import: import { create } from 'zustand'
type: npm package
framework: React (also works with Vanilla JS)
```
**use_when:**
- Any React app needing shared global state
- Lightweight alternative to Redux (no boilerplate)
- State that multiple components need to read/write
- Preferred state solution for React Three Fiber apps

**do_not_use_when:**
- Server state (API fetching/caching) — use TanStack Query instead
- Form state — use react-hook-form instead

**key_exports:** create(), useStore(), subscribeWithSelector (middleware), persist (middleware for localStorage), devtools (middleware)

**pattern:**
```js
const useStore = create((set) => ({
  count: 0,
  increment: () => set((state) => ({ count: state.count + 1 }))
}))
```

---

### FOLDER: `valtio`
```
github: https://github.com/pmndrs/valtio
install_cmd: npm install valtio
import: import { proxy, useSnapshot } from 'valtio'
type: npm package
framework: React (also vanilla JS)
```
**use_when:**
- Want mutable proxy-based state (feels like plain JS objects)
- State that needs to integrate with Three.js/WebGL (mutable refs work better)
- Simpler mental model than Zustand for some use cases

**key_exports:** proxy(), useSnapshot(), subscribe(), snapshot(), derive()

**pattern:**
```js
const state = proxy({ count: 0 })
// In component:
const snap = useSnapshot(state)
state.count++ // mutate directly
```

---

## 20. SCHEMA VALIDATION

---

### FOLDER: `zod`
```
github: https://github.com/colinhacks/zod
install_cmd: npm install zod
import: import { z } from 'zod'
type: npm package
framework: Framework-agnostic (TypeScript/JavaScript)
```
**use_when:**
- Validating form inputs (pairs with react-hook-form via @hookform/resolvers)
- Validating API response shapes at runtime
- Defining TypeScript types from schemas (type inference)
- Environment variable validation

**key_exports:** z.string(), z.number(), z.boolean(), z.object(), z.array(), z.union(), z.enum(), z.optional(), z.nullable(), z.infer<typeof Schema>, safeParse(), parse()

**pattern with react-hook-form:**
```js
const schema = z.object({ email: z.string().email(), age: z.number().min(18) })
const { register } = useForm({ resolver: zodResolver(schema) })
```

---

## 18. UTILITY / DX TOOLS

---

### FOLDER: `storybook`
```
github: https://github.com/storybookjs/storybook
install_cmd: npx storybook@latest init
type: development tool (not imported into app code)
framework: React, Vue, Angular, Svelte, etc.
```
**use_when:**
- Building/documenting a component library
- Need isolated component development environment
- Visual regression testing

---

## QUICK DECISION TREE FOR AI

```
TASK: "I need UI components"
  → Is it React + Tailwind? → USE: shadcn/ui (copy-paste via CLI)
  → Is it React, enterprise app? → USE: ant-design OR material-ui
  → Is it React, needs full featured? → USE: mantine
  → Is it React, Next.js focused? → USE: nextui
  → Is it any framework, CSS only? → USE: daisyui

TASK: "I need animations"
  → Is it React? → USE: motion (framer-motion)
  → Is it complex timeline/scroll? → USE: GSAP
  → Is it physics-based React? → USE: react-spring
  → Is it designer-provided JSON? → USE: lottie-web
  → Is it designer-provided .riv? → USE: rive-react
  → Is it zero-config list animation? → USE: auto-animate
  → Is it vanilla JS? → USE: motionone OR anime

TASK: "I need scroll effects"
  → Smooth scroll feel → USE: lenis
  → Scroll-triggered reveals (easy) → USE: aos
  → Scroll-triggered reveals (complex) → USE: GSAP ScrollTrigger

TASK: "I need icons"
  → React + shadcn/ui project → USE: lucide-react (DEFAULT)
  → Tailwind project → USE: heroicons
  → Need 6 weight variants → USE: phosphor-icons
  → Need 5000+ options → USE: tabler-icons

TASK: "I need 3D"
  → React app → USE: react-three-fiber + drei
  → Vanilla JS → USE: three.js
  → Lightweight WebGL → USE: ogl

TASK: "I need charts"
  → React, standard charts → USE: recharts
  → Any framework, canvas → USE: Chart.js
  → Custom/complex visualization → USE: d3

TASK: "I need state management"
  → React, simple global state → USE: zustand
  → React + Three.js / mutable style → USE: valtio

TASK: "I need schema validation"
  → Any project → USE: zod (especially with react-hook-form)

TASK: "I need a bottom sheet / drawer"
  → React → USE: vaul

TASK: "I need OTP / PIN input"
  → React → USE: input-otp

TASK: "I need accessibility-first components"
  → React, max a11y → USE: react-spectrum (react-aria-components)

TASK: "I need CSS-only animations without JS"
  → Utility class based → USE: animxyz OR animate.css

TASK: "I need wow-factor animated components"
  → USE: magicui OR aceternity-ui OR animata OR eldoraui (check each for specific component availability)

TASK: "I need forms"
  → React → USE: react-hook-form (+ zod for validation)

TASK: "I need drag-and-drop"
  → React, complex → USE: dnd-kit
  → Simple list reorder, any framework → USE: SortableJS

TASK: "I need toasts"
  → React + shadcn/ui → USE: sonner
  → React, simple → USE: react-hot-toast

TASK: "I need a table"
  → React, complex/sortable/paginated → USE: @tanstack/react-table

TASK: "I need wow-factor animated components"
  → USE: magicui OR aceternity-ui (both are copy-paste, pick by component availability)

TASK: "I need a carousel"
  → React + shadcn/ui → USE: embla-carousel
  → Full-featured with touch → USE: swiper

TASK: "I need a command palette"
  → React → USE: cmdk

TASK: "I need particles background"
  → USE: tsparticles

TASK: "I need a node/flow diagram"
  → USE: xyflow (@xyflow/react)

TASK: "I need a date picker"
  → React → USE: react-day-picker

TASK: "I need skeleton loading"
  → React → USE: react-loading-skeleton

TASK: "I need a progress bar"
  → USE: nprogress

TASK: "I need tooltip/popover positioning"
  → USE: floating-ui OR tippyjs
```

---

## COMPATIBILITY MATRIX

| Library | React | Vue | Vanilla JS | TypeScript |
|---|---|---|---|---|
| shadcn/ui | ✅ | ❌ | ❌ | ✅ |
| ant-design | ✅ | ant-design-vue | ❌ | ✅ |
| material-ui | ✅ | ❌ | ❌ | ✅ |
| motion | ✅ | ❌ | ✅ (motionone) | ✅ |
| GSAP | ✅ | ✅ | ✅ | ✅ |
| react-three-fiber | ✅ | ❌ | ❌ | ✅ |
| three.js | ✅ | ✅ | ✅ | ✅ |
| daisyui | ✅ | ✅ | ✅ | ✅ |
| tailwindcss | ✅ | ✅ | ✅ | ✅ |
| d3 | ✅ | ✅ | ✅ | ✅ |
| recharts | ✅ | ❌ | ❌ | ✅ |
| dnd-kit | ✅ | ❌ | ❌ | ✅ |
| react-hook-form | ✅ | ❌ | ❌ | ✅ |
| swiper | ✅ | ✅ | ✅ | ✅ |
| lenis | ✅ | ✅ | ✅ | ✅ |
| GSAP | ✅ | ✅ | ✅ | ✅ |
| zustand | ✅ | ❌ | ✅ | ✅ |
| valtio | ✅ | ❌ | ✅ | ✅ |
| zod | ✅ | ✅ | ✅ | ✅ |
| animxyz | ✅ | ✅ | ✅ | ✅ |
| react-spectrum | ✅ | ❌ | ❌ | ✅ |
| vaul | ✅ | ❌ | ❌ | ✅ |
| input-otp | ✅ | ❌ | ❌ | ✅ |

---

*This file is maintained for AI agent consumption. Last updated: added 10 libraries (animata, animxyz, react-spectrum, vaul, input-otp, eldoraui, motion-primitives, zod, zustand, valtio) via web research.*

* All libraries are locally cloned with --depth=1 (latest snapshot, no full git history). To use any library, navigate to its folder for source reference, or install via the provided `install_cmd`.*
