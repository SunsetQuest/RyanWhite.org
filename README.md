# RyanWhite.org

Source for [ryanwhite.org](https://ryanwhite.org): Ryan Scott White's projects in AI, GPU computing, math and systems programming.

The site is a .NET 10 Blazor WebAssembly app using [MudBlazor](https://mudblazor.com/). It is fully static, so it is hosted free on GitHub Pages. Every push to `main` rebuilds and redeploys it through `.github/workflows/deploy.yml`.

## Run it locally

```bash
dotnet run --project RyanWhiteOrg.Client
```

Or open `RyanWhiteOrg.sln` in Visual Studio and press F5.

## Layout

| Path | What it is |
| --- | --- |
| `RyanWhiteOrg.Client/Pages/` | One `.razor` file per page (Home, CudaPAD, AssemblerForAmdGcn, NewtonPlusFastSquareRoot, OutlookDuplicateEmail, Contact, Places, Privacy-Terms) |
| `RyanWhiteOrg.Client/Layout/` | App bar, logo, navigation drawer and theme |
| `RyanWhiteOrg.Client/wwwroot/` | `index.html`, favicon and images |
| `build/prepare-pages.sh` | Post-publish step for GitHub Pages: `.nojekyll`, `404.html` fallback, and one HTML copy per route so deep links like `/CudaPAD` load directly |

## Adding a page

1. Add `RyanWhiteOrg.Client/Pages/MyPage.razor` beginning with `@page "/MyPage"`.
2. Add a link to it in `Layout/NavMenu.razor`.
3. Push to `main`. The deploy workflow picks up the new route automatically.

## History

Restored in December 2026 from a backup of the original ASP.NET Core "Blazor Web App" (server + WebAssembly, .NET 9) after the hosting server's drive failed. The pages, layout and images are unchanged. The server host project was dropped because GitHub Pages only serves static files.
