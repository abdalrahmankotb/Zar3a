# Flutter Project Architecture & AI Coding Guide

> **Purpose:** This file is the persistent project brief for any AI assistant working on this Flutter codebase. Read it before proposing or writing code. Treat the existing project files as the source of truth; extend the current implementation rather than inventing a different architecture.

## 1. Project architecture

The project follows a **Feature-First MVVM-style architecture**:

```text
Data Source → Model / DTO → Repository → Cubit (ViewModel) → View → UI Widgets
```

- **Data Source:** communicates with APIs, local storage, device services, or other external data providers.
- **Model:** represents and parses the data exchanged by the feature.
- **Repository:** abstracts data access and coordinates the relevant data sources.
- **Cubit (ViewModel):** manages screen/application state and invokes repository operations.
- **View:** renders the screen and connects UI interactions to Cubit methods.
- **Widgets:** small presentation components extracted from the View for readability and reuse.

Use `flutter_bloc` and **Cubit** for state management. Do not introduce another state-management framework unless the project owner explicitly requests it.

The flow is a guide, not a requirement to create meaningless layers. A static screen or a feature with no data operations should not receive unnecessary classes just to satisfy a diagram.

## 2. Feature-first folder organization

Follow the existing feature-first organization. The intended pattern for a feature is:

```text
lib/
├── core/
│   ├── router/
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   ├── injection_container/
│   │   └── injection_container.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   ├── widgets/
│   │   ├── app_button.dart
│   │   ├── brand_mark.dart
│   │   └── feature_scaffold.dart
│   ├── errors/
│   ├── services/
│   ├── utils/
│   └── constants/
├── features/
│   └── feature_name/
│       ├── data/
│       │   ├── data_source/
│       │   ├── model/
│       │   └── repository/
│       ├── view_model/
│       │   ├── feature_cubit.dart
│       │   └── feature_state.dart
│       └── view/
│           ├── feature_view.dart
│           └── widgets/
└── main.dart
```

This is the intended organization, not permission to move existing files unnecessarily. Check the actual project tree before creating folders or relocating code.

## 3. State management: Cubit

Use Cubit as the feature's ViewModel.

Responsibilities:
- Expose clear UI states such as initial, loading, success, and failure when applicable.
- Call repository methods.
- Coordinate feature presentation state and user actions.
- Keep widget-building code out of the Cubit.

Presentation rules:
- Use `BlocProvider` to provide Cubits.
- Use `BlocBuilder` to render state-dependent UI.
- Use `BlocListener` for one-time effects such as navigation, dialogs, and snackbars.
- Use `BlocConsumer` when both listening and rebuilding are required.
- Do not put API calls or repository logic in a View.
- Do not access a Data Source directly from a Cubit or View; go through the Repository.
- Do not use `setState` for state that belongs to the feature Cubit. Local ephemeral widget-only state may use an appropriate local mechanism when it genuinely does not belong in the Cubit.

Keep state classes and Cubits consistent with the style already used in the codebase. Do not add packages such as Equatable unless they are already present or explicitly approved.

## 4. Data layer

### Data Source
- Owns communication with a remote API, local persistence, device APIs, or mock/demo provider.
- Contains no UI code and does not access `BuildContext`.
- Keep source-specific implementation details inside this layer.

### Model
- Represents feature data.
- Add JSON serialization/deserialization only when required by the actual data contract.
- Keep models independent of Flutter UI.

### Repository
- Is the boundary between the presentation layer and data sources.
- Exposes feature-focused operations to Cubits.
- Keeps data-source details out of the ViewModel.
- Follow the existing return-type and error-handling conventions; do not invent a new result abstraction without checking the project first.

## 5. Dependency Injection: GetIt

The project owner specifies **GetIt** as the dependency injection solution.

Use one centralized registration/composition location, expected to be under:

```text
core/injection_container/injection_container.dart
```

Register and resolve data sources, repositories, services, and Cubits consistently. Choose the appropriate GetIt lifetime:
- `registerLazySingleton` for a shared dependency created on first access.
- `registerSingleton` for an already-created shared instance.
- `registerFactory` for instances that should be newly created on each request, commonly Cubits.

Do not manually construct dependency graphs throughout Views or route builders when the project has centralized GetIt registration.

**Important observation from the supplied file:** the current `injection_container.dart` defines an `AppDependencies` class and constructs repositories and their data sources directly. The supplied code does not show `GetIt.instance` or GetIt registration calls. Therefore:
1. Do not claim GetIt is already wired up.
2. When implementing or changing DI, inspect `main.dart`, app startup, and all current dependency usages first.
3. If the owner asks to migrate the current setup to GetIt, do it consistently and update all affected call sites.
4. Do not keep two competing dependency-injection/composition approaches unless there is an explicit reason.

The supplied current `AppDependencies` members are `auth`, `onboarding`, `location`, and `preferences`. Its constructor currently creates:
- `AuthRepository(AuthDemoSource())`
- `OnboardingRepository(OnboardingLocalSource())`
- `LocationRepository(DeviceLocationSource())`
- `PreferencesRepository(PreferencesLocalSource())`

Preserve these feature dependencies and their actual constructors when adapting the setup.

## 6. Navigation: GoRouter

Use **GoRouter** for application navigation. (The package/API is `go_router`; do not replace it with a different router.)

Existing supplied files:
- `app_router.dart`: defines `GoRouter appRouter(AppDependencies dependencies)`, sets `initialLocation` to `RouteNames.splash`, defines routes, and provides feature Cubits with `BlocProvider`.
- `route_names.dart`: centralizes route path constants.

The supplied route constants are:
- `/` — splash
- `/onboarding`
- `/location`
- `/preferences`
- `/ready`
- `/login`
- `/signup`
- `/recovery`
- `/verification`

Routing conventions:
- Add route paths/names to `RouteNames`; avoid scattering hardcoded route strings in widgets.
- Add route definitions centrally in `app_router.dart`.
- Provide the required Cubit at the route boundary using the project's DI approach.
- Pass route data through the supported GoRouter state mechanism (the current router uses `state.extra` for typed objects).
- Validate optional or missing route data safely.
- Use GoRouter APIs such as `context.go`, `context.push`, and `context.pop` according to the navigation requirement.
- Inspect the current router before changing its signature or dependency setup.

**Current supplied router detail:** `appRouter` currently accepts an `AppDependencies dependencies` argument and uses that object to construct the feature Cubits. If migrating to GetIt, update router construction and app startup together rather than changing only one file.

## 7. Theme and design system

Use the existing centralized theme files. Do not hardcode new colors or text styles in individual features when a shared token is appropriate.

### `AppColors` (supplied values)

| Token | Value |
|---|---|
| `primary` | `0xff4DA634` |
| `background` | `0xFFFFFCFF` |
| `secondary` | `0xFF2E641F` |
| `text` | `0xFF171717` |

Use the named tokens from `AppColors`. If a new semantic color is needed, add it centrally after checking the existing palette.

### `AppTextStyles` (supplied values)

- Font family: `Tajawal`
- `h1`: 32, bold
- `h2`: 24, bold
- `h3`: 20, bold
- `button`: 18, bold
- `bodyLargeBold`: 16, bold
- `bodyLarge`: 16, normal
- `bodyMediumBold`: 14, bold
- `bodyMedium`: 14, normal
- `bodySmallBold`: 12, bold
- `bodySmall`: 12, normal
- `captionBold`: 10, bold
- `caption`: 10, normal
- `overlineBold`: 8, bold
- `overline`: 8, normal

### `buildAppTheme()`

The supplied `app_theme.dart`:
- Uses Material 3 (`useMaterial3: true`).
- Sets the font family from `AppTextStyles.fontFamily`.
- Sets `scaffoldBackgroundColor` to `AppColors.background`.
- Maps the existing `AppTextStyles` into Flutter's `TextTheme`.

Use the existing theme and text tokens. Do not create per-feature themes or casually replace the font family, palette, or typography.

## 8. Existing shared widgets

Reuse these supplied Core widgets when appropriate. Inspect their source before changing their API.

### `AppButton`
Path: `core/widgets/app_button.dart`

- Shared full-width button.
- Required `text` and `onPressed`.
- Optional `color`, defaulting to `Color(0xFF4DA534)`.
- Height: 48.
- Uses `AppTextStyles.button`.

Prefer this shared button over creating a duplicate primary button. If its API needs to grow, preserve existing call sites.

### `BrandMark`
Path: `core/widgets/brand_mark.dart`

- Displays `assets/photos/logo.png`.
- Optional `showName` (default `true`).
- Optional `size` (default `280`).
- When enabled, displays the `ZAR3A` name.

Reuse it for the project brand rather than duplicating the logo implementation.

### `FeatureScaffold`
Path: `core/widgets/feature_scaffold.dart`

- Wraps content in RTL `Directionality`.
- Uses `Scaffold`, `SafeArea`, and `SingleChildScrollView`.
- Applies 22 pixels of padding around its child.

Use it when that exact screen structure is suitable. Do not nest another `Scaffold`, scroll view, or padding layer without a reason. For screens needing a different layout (for example, fixed bottom actions, lists with their own scrolling, or nested navigation), inspect the requirements and use an appropriate structure rather than forcing `FeatureScaffold`.

## 9. Arabic and RTL UI

The project uses Arabic RTL presentation where appropriate.

- Respect right-to-left reading and layout direction.
- Use the existing `Tajawal` font setup.
- Prefer directional layout/alignment APIs where appropriate.
- Ensure form fields, icons, navigation, and spacing make sense in RTL.
- Do not force RTL onto content or components that intentionally need another direction (for example, some numeric, code, or LTR identifiers).
- Keep user-facing copy consistent with the language requested for that feature.

## 10. Widget decomposition

A View should coordinate the screen, not contain every UI detail.

For example:

```text
login_view.dart
widgets/
├── login_header.dart
├── login_form.dart
├── login_text_field.dart
└── social_login_row.dart
```

- Extract complex or repeated UI into small, focused widgets.
- Keep feature-only widgets inside that feature's `view/widgets/`.
- Put genuinely app-wide reusable widgets in `core/widgets/`.
- Prefer `StatelessWidget` and `const` constructors when suitable.
- Do not create a separate file for every trivial one-line widget unless it improves clarity or reuse.



## 10. File and class naming conventions

Follow consistent, descriptive naming for Views and the smaller widgets extracted from them.

### Views
- Name each View file using the screen or feature name followed by `_view.dart`.
- Name the corresponding class using the same feature/screen name followed by `View` in PascalCase.
- Examples:
  - `login_view.dart` → `LoginView`
  - `profile_view.dart` → `ProfileView`
  - `home_view.dart` → `HomeView`

### Widgets inside a View
- Name each extracted widget file using its descriptive name followed by `_widget.dart`.
- Name the corresponding widget class using the same descriptive name followed by `Widget` in PascalCase.
- Examples:
  - `login_header_widget.dart` → `LoginHeaderWidget`
  - `login_form_widget.dart` → `LoginFormWidget`
  - `password_field_widget.dart` → `PasswordFieldWidget`

Keep these widgets inside the relevant feature's `view/widgets/` directory unless they are genuinely shared across multiple features. App-wide reusable widgets belong in `core/widgets/`.

Apply the same suffix convention consistently to new files. Before renaming existing files or classes, inspect their references and update all affected imports/usages safely; do not rename unrelated code.



## Responsive layout policy: Flutter Native first, ScreenUtil when useful

The goal is to make the UI work well across common phone sizes without creating an unnecessarily complicated responsive system.

**Default decision:** use Flutter's native layout and constraint tools to decide how the screen is arranged. Use `flutter_screenutil` only when it is useful for scaling visual measurements from the design reference (for example, Figma). ScreenUtil is optional; it is not the layout engine and does not replace responsive constraints.

### Which tool should be used, and when?

| Need | Preferred tool | Why |
|---|---|---|
| Read the whole screen width or height; size something as a percentage of the screen | `MediaQuery` | Gives screen-level dimensions |
| Adapt a component to the width/height its parent actually gives it | `LayoutBuilder` | Reads the local available constraints |
| Share remaining space between children in a `Row` or `Column` | `Expanded` / `Flexible` | Lets children flex instead of overflowing |
| Make a grid adapt its column count/card width | `GridView` with `SliverGridDelegateWithMaxCrossAxisExtent`, or `LayoutBuilder` for explicit breakpoints | Adapts to available width |
| Display a scrolling collection | `ListView` / `ListView.builder` | Native scrolling list; use flexible sizing around it when needed |
| Make a child occupy a fraction of its parent's available size | `FractionallySizedBox` | Uses a fraction of parent constraints |
| Scale design measurements such as padding, dimensions, font sizes, and radii relative to a Figma reference | `flutter_screenutil` (optional) | Helps keep visual measurements consistent with the design scale |

### 1. MediaQuery: whole-screen measurements

Use `MediaQuery.sizeOf(context)` when the requirement is explicitly relative to the whole screen.

Example: a panel should be about 75% of the screen height.

```dart
final screenHeight = MediaQuery.sizeOf(context).height;

SizedBox(
  height: screenHeight * 0.75,
  child: YourWidget(),
)
```

Do not use screen dimensions for every nested component. A nested widget may have less space than the full screen.

### 2. LayoutBuilder: local available space and adaptive layouts

Use `LayoutBuilder` when a widget should respond to the constraints provided by its parent. This is usually the better choice for reusable components and grids inside cards, columns, dialogs, or split layouts.

Example: choose a grid column count based on the available width.

```dart
LayoutBuilder(
  builder: (context, constraints) {
    final columns = constraints.maxWidth < 400 ? 2 : 3;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ItemCard(item: items[index]);
      },
    );
  },
)
```

For a grid where a maximum card width is enough and no exact breakpoint is needed, prefer:

```dart
GridView.builder(
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 180,
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
    childAspectRatio: 0.85,
  ),
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ItemCard(item: items[index]);
  },
)
```

### 3. Expanded and Flexible: distribute available space

Use these inside `Row` and `Column` when children should share remaining space or be allowed to shrink.

```dart
Row(
  children: [
    Expanded(child: FirstWidget()),
    const SizedBox(width: 12),
    Expanded(child: SecondWidget()),
  ],
)
```

Do not use fixed widths for side-by-side elements when flexible sizing is more appropriate.

### 4. FractionallySizedBox: a fraction of the parent

Use `FractionallySizedBox` when the child should occupy a fraction of the space offered by its parent.

```dart
FractionallySizedBox(
  widthFactor: 0.75,
  child: YourWidget(),
)
```

Remember: this is a fraction of the **parent's available space**, not automatically 75% of the entire screen. Use `MediaQuery` for a whole-screen percentage.

### 5. ListView and scrolling

Use `ListView` / `ListView.builder` for scrolling collections. Avoid placing a scrollable list inside another scrollable without a clear reason. When combining a list with other screen content, choose a deliberate structure (for example, `CustomScrollView` with slivers, or a bounded `Expanded` list) to avoid unbounded-height errors.

### 6. ScreenUtil: visual measurement scaling only

`flutter_screenutil` may be used if it provides value for the project's Figma-based visual measurements. It can help scale:
- Widths and heights used as design measurements (`.w`, `.h`).
- Font sizes (`.sp`).
- Radius and spacing values (`.r`).

Example:

```dart
Container(
  padding: EdgeInsets.all(16.r),
  child: Text(
    'Welcome',
    style: TextStyle(fontSize: 18.sp),
  ),
)
```

Rules:
- ScreenUtil is optional, not mandatory for every screen.
- Use it for visual measurement scaling, not to decide grid columns or whether a layout should become a `Row`, `Column`, or different structure.
- Prefer `MediaQuery`, `LayoutBuilder`, `Expanded`, `Flexible`, and adaptive grid delegates for actual layout behavior.
- Do not scale a value with ScreenUtil and then scale it again with another responsive calculation.
- Do not add ScreenUtil to the project unless it is approved or there is a concrete benefit. If it is already installed and configured, use it consistently where appropriate.
- If ScreenUtil is adopted, configure it once at the app root using the agreed design reference size; inspect the actual app entry point before changing setup.

### 7. Practical responsive checklist

For each screen:
1. Use native constraints to decide layout and collection behavior.
2. Use whole-screen percentages only when the design requirement is truly screen-relative.
3. Check grids and horizontal rows on narrow, typical, and larger phones.
4. Avoid unnecessary fixed widths/heights; use constraints and flexible widgets.
5. Use ScreenUtil only for visual scaling when useful.
6. Check for overflow, clipped text, and nested-scroll problems.
7. Preserve the intended design without adding device-specific complexity without a reason.

### Reusable responsive utilities

Small helpers may live in `core/utils/` when the same calculation is genuinely reused across multiple features. Examples include a shared compact/medium/wide width classification or a grid-column calculation. Keep helpers lightweight, base local layout decisions on constraints where possible, and do not build a large responsive framework for one-off needs.


## 11. Error, loading, and side-effect handling

- Represent loading, success, and failure in Cubit state when the operation affects the feature UI.
- Keep user-visible error messages appropriate and understandable.
- Use listeners for one-time effects; do not trigger navigation or dialogs repeatedly during widget rebuilds.
- Follow existing error/result conventions after inspecting the codebase.
- Avoid swallowing exceptions silently.
- Do not expose raw technical exception details to end users unless explicitly appropriate.
- Do not add a global error-handling framework without first checking whether one already exists.

## 12. Required workflow for every AI coding task

Before coding:
1. Inspect the relevant files and the existing folder structure.
2. Read the existing implementation of related Models, Data Sources, Repositories, Cubits, Views, and widgets.
3. Inspect `app_router.dart`, `route_names.dart`, and the DI setup if the task touches navigation or dependencies.
4. Inspect `AppColors`, `AppTextStyles`, `app_theme.dart`, and shared widgets if the task touches UI.
5. Identify existing conventions and dependencies before proposing changes.

While coding:
1. Follow this Feature-First MVVM-style organization.
2. Use Cubit (`flutter_bloc`) for feature state.
3. Use the Repository boundary between Cubit and Data Sources.
4. Use GetIt for DI, while respecting the actual current setup and migrating it consistently when requested.
5. Use GoRouter for navigation.
6. Reuse shared widgets and theme tokens.
7. Keep widgets focused and Views readable.
8. Make the smallest coherent change; do not refactor unrelated features.
9. Do not add packages or architectural patterns without a clear need.

When delivering:
1. List files created or modified.
2. Provide complete implementations for changed files, not disconnected fragments, when code output is requested.
3. Include necessary imports and explain any required package/configuration changes.
4. Explain how the new code connects to the existing architecture.
5. State assumptions and any missing project information.
6. Check for consistency, null-safety, formatting, and likely compile issues. Do not claim the code was run or tested unless it actually was.

## 13. Non-negotiable AI rules

- Treat the actual repository files as the source of truth.
- Do not invent classes, methods, packages, or folder paths; inspect first.
- Do not replace MVVM-style layering, Cubit, GoRouter, or GetIt with alternatives.
- Do not access a Data Source directly from the View or Cubit.
- Do not put networking/business logic in widgets.
- Do not duplicate shared widgets, colors, or text styles.
- Do not make unrelated changes.
- Do not force unnecessary layers onto simple/static UI.
- If the existing implementation conflicts with this guide, explain the conflict and propose the smallest safe reconciliation before making broad changes.
- If the project owner explicitly changes a convention, follow the new instruction and update this guide when asked.

**Use this document as the standing architecture brief for this project in every new AI coding session.**
