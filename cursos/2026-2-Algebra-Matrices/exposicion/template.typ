#let theme = (
  bg-main: rgb("#0F172A"), // Fondo principal
  bg-card: rgb("#1E293B"), // Tarjetas y bloques
  accent-primary: rgb("#38BDF8"), // Títulos y elementos clave
  accent-secondary: rgb("#818CF8"), // Subtítulos y bordes
  text-main: rgb("#F8FAFC"), // Texto principal
  text-muted: rgb("#94A3B8"), // Texto secundario/notas
)
#let slides(
  title: "Presentation Title",
  subtitle: "Subtitle",
  date: datetime.today(),
  author: "Author Name",
  lang: "en",
  scale: 1.25,
  theme: theme,
  fonts: (
    title: "Fira Sans",
    body: "Fira Sans",
    size: (
      xs: 0.6em,
      sm: 0.8em,
      body: 1em,
      lg: 1.2em,
      xl: 1.8em,
    ),
  ),
  content,
) = {
  // General
  set page(
    width: 16cm * scale,
    height: 9cm * scale,
    margin: (x: 2em, top: 3.5em, bottom: 1.5em),
  )
  set text(
    lang: lang,
    font: fonts.body,
    size: fonts.size.body,
  )

  // Title slide
  page(
    header: none,
    fill: theme.bg-main,
    margin: (x: 4em, y: 6em),
    align(left + horizon, {
      set text(fill: theme.text-main, font: fonts.title, weight: "bold")
      text(theme.accent-primary, fonts.size.lg, smallcaps(subtitle))
      block(below: 2em, text(fonts.size.xl, title))
      v(1fr)
      text(theme.text-muted, author.join("\n"))
      line(length: 20%, stroke: (paint: theme.accent-primary, cap: "round"))
    }),
  )
  set heading(numbering: "1")

  // Heading level 1
  show heading.where(level: 1): it => {
    page(
      header: none,
      align(horizon + center, {
        let sec = [Sección #counter(heading).display()]
        text(
          size: fonts.size.sm,
          font: fonts.title,
          fill: theme.accent-primary,
          tracking: 1pt,
          smallcaps(sec),
        )
        par(text(
          size: fonts.size.lg,
          it.body,
        ))
      }),
    )
  }

  // Heading level 2
  show heading.where(level: 2).or(heading.where(level: 3)): it => {
    set text(size: fonts.size.lg)
    block(below: 1em, it.body)
  }

  set page(header: context {
    let page = here().page()
    let headings = query(selector(heading.where(level: 1)))
    let heading = headings.rev().find(x => x.location().page() <= page)
    block(
      inset: (bottom: 0.5em),
      stroke: (bottom: (paint: theme.accent-primary,cap: "round")),
      text(
        size: fonts.size.sm,
        font: fonts.title,
        tracking: 1pt,
        fill: theme.accent-primary,
        weight: "bold",
        smallcaps(
          heading.body,
        ),
      ),
    )
  })

  content
}
