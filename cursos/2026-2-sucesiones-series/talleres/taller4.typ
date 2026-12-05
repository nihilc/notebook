#import "@preview/showybox:2.0.4": *

#let props = (
  title: "Taller 4",
  authors: (
    (name: "Christian Mauricio Cardenas Baron", id: "20251167009"),
    // (name: "Federico Martinez Hernandez", id: "20251167001"),
  ),
  professor: "Andres Alejandro Rubiano Suarez",
  class: "Series y Sucesiones",
  date: datetime(year: 2026, month: 11, day: 5),
)

// Custom Box
#let exercise(..args) = {
  // pagebreak()
  showybox(
    title-style: (weight: "bold"),
    breakable: true,
    frame: (
      radius: .5em,
      border-color: luma(80),
      title-color: luma(120),
      body-color: luma(245),
    ),
    ..args,
  )
}
#let qed = {
  h(1fr)
  sym.qed
}
#let frach(a,b) = math.frac(style: "horizontal", a,b)
#let limni = $lim_(n->infinity)$

// Custom enum for if and only if proofs
#let ifonlyif = enum.with(numbering: x => (
  ("1": $==>$, "2": $<==$).at(str(x)) + ":"
))

// Defaults
#set document(title: props.title, author: props.authors.map(a => a.name))
#set page(paper: "a4", numbering: "1/1")
#set page(margin: (y: 4em))
#set text(lang: "es", font: "STIX Two Text", size: 11pt)
#show math.equation: set text(font: (name: "STIX Two Math"))
#set enum(numbering: "(a)")

#set math.mat(align: right, column-gap: .75em, delim: math.bracket)
#show math.equation.where(block: false): set math.mat(column-gap: .5em)

// Content
#align(center, block(
  width: 100%,
  inset: (y: 1.5em),
  radius: .5em,
  stroke: 1pt,
  {
    title()
    v(1em)
    grid(
      align: left,
      row-gutter: 1em,
      column-gutter: 2em,
      columns: 2,
      [Estudiantes:], props.authors.map(a => [#a.name - #a.id]).join("\n"),
      [Profesor:], props.professor,
      [Clase:], props.class,
      [Fecha:], props.date.display(),
    )
  },
))

#quote[En los puntos 1-3 $n>=1$; En 4-5 $n>=0$]

= Problemas

#exercise(title: "Problema 1")[
  Calcule los siguientes limites e indique el resultado o la desigualdad que permite obtenerlos:
  #show math.equation: set align(left)
  #grid(columns: 3, inset: (x: 2em))[
    1. $ limni root(n,8n^3 + 3) $
  ][
    2. $ limni frac(2 dot 5^n + n^4, 5^n + 3^n) $
  ][
    3. $ limni frac((-1)^n n^3, 2^n) $
  ]
][
  _Solución:_
  #enum[
    Para $n>=1$ se cumple que $8n^3 <= 8n^3+3 <= 11n^3$, tomando las raíces:
    $ root(n, 8n^3) <= root(n, 8n^3+3) <= root(n, 11n^3) $
    Calculando el limite de los extremos
    $
      limni root(n,8n^3) = limni root(n,8) dot root(n,n)^3 = 1 dot 1 = 1 \
      limni root(n,11n^3) = limni root(n,11) dot root(n,n)^3 = 1 dot 1 = 1 \
    $
    Por Teorema del sándwich se tiene que $limni root(n,8n^3+3)=1$
  ][
    Como $frach(n^4,5^n) --> 0 quad$ y $quad (frach(3,5))^n --> 0$, luego
    $
      limni frac(2 dot 5^n + n^4, 5^n + 3^n) dot (5^n/5^n) 
      = limni frac(2 + frac(n^4,5^n), 1 + (frac(3,5))^n) 
      = (2+0)/(1+0) = 2
    $
  ][
    Tomando valor absoluto 
    $ abs(frac((-1)^n n^3,2^n)) = n^3/2^n --> 0 $
    Por tanto $limni frach((-1)^n n^3, 2^n) = 0$
  ]
]

#exercise(title: "Problema 2")[
  #{
    show math.equation: set align(left)
    $ "Sea" quad u_n=frac(4^n,n!) $
  }
  #enum[
    Calcule $frach(u_(n+1),u_n)$ y encuentre un indice $N_0$ a partir del cual $u_(n+1)<=1/2u_n$. Utilice esta desigualdad para demostrar que $u_n->0$
  ][
    Las sucesiones $v_n=frach(1,n)$ y $w_n=n$ tienen cocientes de términos consecutivos que tienden a $1$. Compare sus limites y explique porque el valor $1$ no permite concluir con este criterio.
  ]
][
  _Solución:_
  #enum[
    Calculando $frach(u_(n+1),u_n)$
    $
    u_(n+1)/u_n 
    = ( 4^(n+1) / (n+1)! ) / (4^n/n!)
    = 4^(n+1)/4^n dot n!/(n+1)!
    = 4 dot 1/(n+1)
    = 4/(n+1)
    $
    hallando un $N_0$ tal que para todo $n>=N_0$ se cumpla $u_(n+1)<=1/2u_n$, así
    $
    u_(n+1)<=1/2u_n --> u_(n+1)/u_n <= 1/2 --> 4/(n+1) <=1/2 --> 8<=n+1 --> 7<=n
    $
    Por escoja $N_0=7$, así para todo $n>=7$ se cumple que $u_(n+1)<=1/2u_n$
    #parbreak()
    Calculando $lim_(n->infinity) u_n$\
    Aplicando la desigualdad recursivamente a partir de $n=7$ 
    #list(spacing: 1.5em)[
      Para $n=7$, $ u_8<=1/2u_7 $
    ][
      Para $n=8$, $ u_9 <= 1/2 u_8s <= 1/4 u_7 = (1/2)^2 u_7 $
    ][
      En general para $k>=0$, se tiene que
      $ u_(7+k) <= (1/2)^k u_7 $
    ]
    Haciendo un cambio de variable $n=7+k$, así $k=n-7$
    $ u_n <= (1/2)^(n-7) u_7, quad forall n>=7 $
    Como $u_n>0$, acotando la desigualdad
    $ 0<u_n<=(1/2)^(n-7) u_7 $
    Tomando los limites de las cotas
    $ 
    &limni (1/2)^(n-7) u_7  = limni (1/2)^n dot 2^7 dot u_7 = 0  \
    &limni 0 = 0
    $
    Por teorema del sándwich entonces $u_n->0$
  ][
    Revisando los limites de los cocientes:
    $
    &limni v_(n+1)/v_n = limni (1/(n+1)) / (1/n) = limni n/(n+1) = 1 \
    &limni w_(n+1)/w_n = limni (n+1)/n = 1
    $
    Revisando los limites de las sucesiones
    $ limni 1/n = 0 quad "y" quad limni n = infinity $
    El criterio del cociente analiza si la relación $frach(u_(n+1),u_n)$ se estabiliza alrededor de una constante $L$
    - Si $L<1$ los términos decrecen a una velocidad geométricamente rápida, lo que garantiza que $u_n->0$
    - Si $L>1$ los termino crecen geométricamente, haciendo que $u_n->infinity$
    - Si $L=1$ los cocientes consecutivos se acercan a $1$, pero la tasa de variación es tan lenta que *el cociente no proporciona información suficiente* sobre el comportamiento global de la sucesión a largo plazo
      - En $v_n$, $frach(n,n+1)<1$, (los términos disminuyen lentamente y convergen a 0)
      - En $w_n$, $frach(n+1,n)>1$, (los términos aumentan lentamente y divergen a $infinity$)
    Como dos sucesiones con el mismo límite del cociente ($L = 1$) exhiben comportamientos opuestos (una converge a $0$ y la otra diverge a $infinity$), el caso $L = 1$ es inconcluyente
  ]
]

#exercise(title: "Problema 3")[
  #{
    show math.equation: set align(left)
    $ "Considere" quad a_n=(1+1/n)^n quad "y" quad S_m=sum_(k=0)^m 1/k! $
  }
  #enum[
    Usando $a_n->e$, determine
    $ limni (1+1/(2n))^(6n-1) $
    Escriba la expresión en términos de una subsucesión de $(a_n)$.
  ][
    Calcule $S_5$. Aplique la estimación de la guiá 
    $ S_m<e<=S_m+frac(1,m m!) $
    Para obtener un intervalo de extremos racionales que contenga a $e$ y una cota del error al aproximarlo por $S_5$.
  ]
][
  _Solución:_
  #enum[
    Reescribiendo la expresión
    $
      (1+1/(2n))^(6n-1) 
      = (1+1/(2n))^(3 dot 2n) dot (1+1/(2n))^(-1) 
      = [(1+1/(2n))^(2n)]^3 dot (1+1/(2n))^(-1)
    $
    Definiendo la subsucesión con $k_n=2n$
    $ a_(2n) = (1+1/(2n))^(2n) $
    Luego sustituyendo
    $ (1+1/(2n))^(6n-1) = (a_(2n))^3 dot (1+1/(2n))^(-1) $
    Calculando el limite, como $a_n->e$, cualquier subsucesión de $a_n$ tiene el mismo limite, así $a_(2n)->e$, luego
    $
      limni (1+1/(2n))^(6n-1) 
      = limni (a_(2n))^3 dot (1+1/(2n))^(-1) = e^3 dot (1+0)^(-1) = e^3
    $
  ][
    Calculando $S_5$
    $
      S_5 = sum_(k=0)^5 1/k! 
      &= 1/0! + 1/1! + 1/2! + 1/3! + 1/4! + 1/5! \
      &= 1/1 + 1/1 + 1/2 + 1/6 + 1/24 + 1/120 \ 
      &= (120 + 120 + 60 + 20 + 5 + 1)/120 \
      &= 326/120 = 163/60 approx 2.7166667
    $
    Aplicando la estimación de la guiá para $m=5$
    $
      S_5 < &e <= S_5 + 1/(5 dot 5!)  \
      163/60 < &e <= 163/60 + 1/600 = 1631/600 \
    $
    Por tanto el intervalo de extremos racionales que contiene a $e$ es
    $ e in (163/60, 1631/600] $
    Si aproximamos $e$ por $S_5$ el error absoluto satisface
    $ abs(e-S_5) = e-S_5 <= 1/(5 dot 5!) = 1/600 $
    La cota superior del error al aproximar $e$ mediante $S_5$ es $frach(1,600)$ 
  ]
]

#exercise(title: "Problema 4")[
  #{
    show math.equation: set align(left)
    $ "Sea" quad v_0=1, quad v_1=4, quad v_(n+2)=5v_(n+1)-6v_n, quad n>=0 $
  }
  #enum[
    Obtenga una fórmula explícita mediante la ecuación característica. Verifique que satisface la recurrencia y los dos datos iniciales.
  ][
    A partir de esa fórmula, calcule $limni v_(n+1)/v_n$ y justifique que el cociente está definido.
  ]
][
  _Solución:_
  #enum[
    Por la definición de sucesión para el termino $v_(n+2)$, se tiene que
    $ v_(n+2)-5v_(n+1)+6v_n=0 $
    Sustituyendo $v_n=r^n$
    $ 
    r^(n+2) - 5r^(n+1) + 6r^n &= 0 \
    r^(n)(r^2-5r+6) &= 0
    $
    Como $r^n!=0$, luego
    $
    r^2-5r+6&=0 \
    (r-2)(r-3)&=0 --> r=2 and r=3
    $
    Dado que $2^n$ y $3^n$ cumplen la recurrencia, una combinación lineal
    $ v_n = A 2^n + B 3^n $
    también debe cumplirla, Ahora
    $ 
    &v_0 = A 2^0 + B 3^0 = 1 \
    &v_1 = A 2 + B 3 = 4
    $
    Montando el sistema
    $
    cases(
      A+B&=1 --> B=1-A,
      2A+3B&=4 
    )
    $
    Remplazando $B=1-A$
    $
    2A+3(1-A) &= 4 \
    -A+3 &= 4 -->  A=-1
    $
    Luego el sistema tiene solución $A=-1, quad B=2$, \
    Así la sucesión esta dada por
    $ v_n = 2 dot 3^n -2^n $
    Verificando condiciones iniciales
    - Para $n=0$, $quad v_0 = 2 dot 3^0 - 2^0 = 2-1 = 1$
    - Para $n=1$, $quad v_1 = 2 dot 3 - 2 = 6-2 = 4$
    Verificando sucesión
    $
    5v_(n+1) - 6v_n 
    &= 5(2 dot 3^(n+1) - 2^(n+1)) - 6(2 dot 3^n - 2^n) \
    &= 10 dot 3^(n+1) - 5 dot 2^(n+1) - 12 dot 3^n + 6 dot 2^n \
    &= 10 dot 3^(n+1) - 5 dot 2^(n+1) - 4  dot 3^(n+1) + 3 dot 2^(n+1) \
    &= 6 dot 3^(n+1) -2 dot 2^(n+1) \
    &= 2 dot 3^(n+2) - 2^(n+2) \
    &= v_(n+2)
    $
    Por tanto la formula explicita de la sucesión es $v_n=2 dot 3^n - 2^n$
  ][
    Calculando el limite del cociente
    $
    limni v_(n+1)/v_n 
    = limni (2 dot 3^(n+1) - 2^(n+1)) / (2 dot 3^n - 2^n)
    = limni (6 dot 3^n - 2 dot 2^n) / (2 dot 3^n - 2^n)
    $
    Dividiendo los términos de la fracción entre $3^n$, ya que $3^n!=0$
    $
    limni (6 dot 3^n - 2 dot 2^n) / (2 dot 3^n - 2^n)
    = limni (6 - 2 dot (2/3)^n) / (2 - (2/3)^n )
    = (6 - 2 dot 0) / (2- 0)
    = 6/2 = 3
    $
  ]
]

#exercise(title: "Problema 5")[
  #{
    show math.equation: set align(left)
    $ "Sea" (F_n) "la sucesión de Fibonacci:" quad F_0=0, quad F_1=1, quad F_(n+2)=F_(n+1)+F_n $
  }
  #enum[
    Demuestre por inducción que 
    $ sum_(k=1)^n F_k^2 = F_n F_(n+1), quad forall n>=1 $
  ][
    Utilice la fórmula de Binet
    $ F_n=frac(phi^n - psi^n, sqrt(5)), quad phi=frac(1+sqrt(5),2), quad psi=frac(1-sqrt(5),2) $
    para calcular $limni frach(F_(n+2),F_n)$. Justifique qué término tiende a cero.
  ]
][
  _Solución_
  #enum[
    _Demostración:_
    Caso base $n=1$, así $F_1=1$ y $F_2=1$, luego 
    $ sum_(k=1)^1 F_k^2 = F_1^2 = 1 = 1 dot 1 = F_1 F_2 $
    Luego se cumple para $n=1$ \
    Suponga se cumple $sum_(k=1)^n F_k^2 = F_n F_(n+1)$ para algún $n>=1$, luego
    $
    sum_(k=1)^(n+1) F_k^2 
    = sum_(k=1)^n F_k^2 + F_(n+1)^2 
    = F_n F_(n+1) + F_(n+1)^2
    = F_(n+1) ( F_n + F_(n+1) )
    = F_(n+1) F_(n+2)
    $
    Por tanto queda demostrado por inducción para todo $n>=1$
    #qed
  ][
    Por definición
    $ limni F_(n+2)/F_n = limni (F_(n+1)+F_n)/F_n = limni F_(n+1)/F_n + 1 $
    Por Binet se tiene que
    $
    limni F_(n+1)/F_n +1
    = limni frac(frac(phi^(n+1)-psi^(n+1),sqrt(5)),frac(phi^n-psi^n,sqrt(5)))  + 1
    = limni frac(phi^(n+1)-psi^(n+1),phi^n-psi^n) + 1
    $
    Como $phi^n!=0$, dividiendo los términos de la fracción entre $phi^n$
    $
    limni frac(phi^(n+1)-psi^(n+1),phi^n-psi^n) + 1
    = limni frac(phi - psi(psi/phi)^n, 1- (psi/phi)^n) + 1
    $
    Aplicando el limite como $|psi|<1$ y $phi>1$, luego $abs(frach(psi,phi))<1$, por tanto $limni (frach(psi,phi))^n=0$
    $
    limni F_(n+2)/F_n = frac(phi-psi dot 0,1-0)+1= phi+1 = (1+sqrt(5))/2 + 1 = (3+sqrt(5))/2
    $
  ]
]