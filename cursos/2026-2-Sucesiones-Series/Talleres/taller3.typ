#import "@preview/showybox:2.0.4": *

#let props = (
  title: "Taller 3",
  authors: (
    (name: "Christian Mauricio Cardenas Baron", id: "20251167009"),
    (name: "Federico Martinez Hernandez", id: "20251167001"),
  ),
  professor: "Andres Alejandro Rubiano Suarez",
  class: "Series y Sucesiones",
  date: datetime(year: 2026, month: 10, day: 15),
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

// Custom enum for if and only if proofs
#let ifonlyif = enum.with(numbering: x => (
  ("1": $==>$, "2": $<==$).at(str(x)) + ":"
))

// Defaults
#set document(title: props.title, author: props.authors.map(a => a.name))
#set page(paper: "a4", numbering: "1/1")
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
      [Profesora:], props.professor,
      [Clase:], props.class,
      [Fecha:], props.date.display(),
    )
  },
))

= Problemas

#exercise(title: "1. Teorema del Sandwich")[
  Determine los siguientes limites mediante el teorema del sándwich. En cada caso, escriba las cotas utilizadas y justifique que permiten aplicar el teorema.
  #enum(spacing: 1.5em)[
    $display(lim_(n->infinity) frac(3n+sin(n), 2n+1))$
  ][
    $display(lim_(n->infinity) sqrt(n^2+2+cos(n))-n)$
  ]
][
  _Solución:_
  #enum[
    Como $-1<=sin(n)<=1$ para todo $n in NN$, Así
    $
    -1 <= sin(n) <= 1 \
    3n-1 <= 3n+sin(n) <= 3n+1 \
    frac(3n-1,2n+1) <= frac(3n+sin(n), 2n+1) <= frac(3n+1, 2n+1) \
    lim_(n->infinity) frac(3n-1,2n+1) <= lim_(n->infinity)frac(3n+sin(n), 2n+1) <= lim_(n->infinity)frac(3n+1, 2n+1) \
    3/2 <= lim_(n->infinity)frac(3n+sin(n), 2n+1) <= 3/2
    $
    Luego por teorema del sándwich 
    $ lim_(n->infinity)frac(3n+sin(n),2n+1)= 3/2 $
  ][
    Como $-1<=cos(n)<=1$ para todo $n in NN$, Así
    $
    -1 <= cos(n) <= 1 \
    n^2+1 <= n^2+2+cos(n) <= n^2+3 \
    sqrt(n^2+1) <= sqrt(n^2+2+cos(n)) <= sqrt(n^2+3) \
    sqrt(n^2+1)-n <= sqrt(n^2+2+cos(n))-n <= sqrt(n^2+3)-n \
    lim_(n->infinity)sqrt(n^2+1)-n <= lim_(n->infinity)sqrt(n^2+2+cos(n))-n <= lim_(n->infinity)sqrt(n^2+3)-n \
    $
    Revisando el limite de cada cota
    $
      lim_(n->infinity) (sqrt(n^2+1)-n) 
      &= lim_(n->infinity) frac((sqrt(n^2+1)-n)(sqrt(n^2+1)+n),sqrt(n^2+1)+n) \
      &= lim_(n->infinity) frac((sqrt(n^2+1))^2-n^2,sqrt(n^2+1)+n)  \
      &= lim_(n->infinity) frac(1,sqrt(n^2+1)+n ) \
      &= 0
    $
    $
      lim_(n->infinity) (sqrt(n^2+3)-n) 
      &= lim_(n->infinity) frac((sqrt(n^2+3)-n)(sqrt(n^2+3)+n),sqrt(n^2+3)+n) \
      &= lim_(n->infinity) frac((sqrt(n^2+3))^2-n^2,sqrt(n^2+3)+n)  \
      &= lim_(n->infinity) frac(3,sqrt(n^2+3)+n ) \
      &= 0
    $
    Luego por teorema del sándwich 
    $ lim_(n->infinity) sqrt(n^2+2+cos(n))-n = 0 $
  ]
]

#exercise(title: "2. Completitud y convergencia monótona")[
  Sea $(a_n)$ una sucesión real creciente y acotada superiormente, y sea $S={a_n:n in NN}$
  + Justifique, usando la completitud de $RR$, que existe $L=sup S in RR$
  + Sea $epsilon>0$. Pruebe que existe $N in NN$ tal que $L-epsilon < a_N <= L$ y utilice la monotonía para demostrar, mediante la definición, que $a_n->L$. No cite el teorema de convergencia monótona: aquí se pide demostrarlo.
][
  _Solución:_
  #enum[ Como $S$ es no vació ya que es una sucesión real y ademas por hipótesis $S$ esta acotado superiormente. Por completitud de $RR$, todo subconjunto de $RR$ acotado superiormente tiene supremo, entonces existe
    $ L=sup S $
  ][
    _Demostración:_
    Sea $epsilon>0$.
    Como que $L=sup S$, $L$ es la menor de las cotas superiores de $S$. \
    Así $L-epsilon$ no puede ser cota superior de $S$. Por tanto debe existir $a_N in S$ para algún $N in NN$, tal que
    $ L-epsilon<a_N $
    Ademas como $L$ es cota superior de $S$, se tiene que $a_n<=L$ para todo $n in NN$, en particular para $n=N$, luego
    $ L-epsilon < a_N <= L $
    En cambio si $n>=N$, como la sucesión $(a_n)$ es creciente, se cumple que $a_N<= a_n$, así
    $ L-epsilon < a_N <= a_n <= L $
    En particular para todo $n>=N$
    $
      L-epsilon < a_n < L+epsilon  \
      -epsilon < a_n - L < epsilon \ 
      abs(a_n - L) < epsilon
    $
    Por tanto, para todo $epsilon>0$, existe $N in NN$ tal que si $n>=N$, entonces $abs(a_n -L)<epsilon$, que es la definición de convergencia, entonces $a_n -> L$
    #qed
  ]
]

#exercise(title: "3. Convergencia de una sucesión recursiva")[
  Considere $ x_1=1, quad x_(n+1)=sqrt(6+x_n) quad (n>=1) $
  + Demuestre por inducción que $1<=x_n<3$ para todo $n in NN$
  + Demuestre que $(x_n)$ es estrictamente creciente.
  + Justifique que la sucesión converge y determine su límite. Distinga la prueba de existencia del limite de su cálculo.
][
  _Solución:_
  #enum[
    _Demostración:_
    Caso base: $n=1$, así $x_1=1$, luego $1<=x_1<3$. \
    Suponga $1<=x_n<3$, entonces
    $
    1 <= x_n < 3 \
    sqrt(7) <= sqrt(6+x_n) < sqrt(9) \
    sqrt(7) <= x_(n+1) < 3
    $
    Por tanto se ha probado por inducción que $1<=x_n<3$
    #qed
  ][
    _Demostración:_ Caso base $n=1$, así $x_1=1, quad x_2=sqrt(6+1)=sqrt(7)$, por tanto $x_1<x_2$ \
    Suponga $x_n<x_(n+1)$, luego
    $
    x_n+6<x_(n+1)+6 \
    sqrt(x_n+6)<sqrt(x_(n+1)+6) \
    x_(n+1) < x_(n+2)
    $
    Por tanto se ha demostrado por inducción que la sucesión es estrictamente creciente.
    #qed
  ][
    La sucesión $(x_n)$ es monótona estrictamente creciente, ademas esta acotada superiormente, luego por el teorema de convergencia monótona $x_n->L$ \
    Calculando su limite usando punto fijo:
    $
    lim_(n->infinity) x_(n+1) &= lim_(n->infinity) sqrt(6+x_n) \
    L &= sqrt(6+L) \
    L^2-L-6&=0 \
    (L-3)(L+2) &= 0 & --> L=3 or L=-2
    $
    Como $1<=L<3$, luego $L!=-2$, necesariamente $L=3$.\
    Por tanto $x_n->3$
    #qed
  ]
]

#exercise(title: "4. Verificación directa de la condición de Cauchy")[
  Para cada $n in NN$, defina $ s_n = sum_(k=1)^n sin(k)/2^k $
  + Si $m>n$, demuestre que $abs(s_m-s_n)<2^(-n)$. Puede utilizar la identidad de suma finita $ sum_(k=n+1)^m 1/2^k = 1/2^n (1- 1/2^(m-n) ) $
  + Pruebe, directamente con la definición, que $(s_n)$ es de Cauchy. Indique una elección de $N$ en función de $epsilon$ y verifique la condición para _todos_ $m,n>=N$. Concluya que converge en $RR$, sin calcular su limite.
][
  #let sumk(i,n) = $sum_(k=#i)^(#n)$
  _Solución:_
  #enum[
    _Demostración:_
    $
    abs(s_m-s_n) 
    = abs( sumk(1,m) sin(k)/2^k - sumk(1,n) sin(k)/2^k) 
    = abs( sumk(n+1,m) sin(k)/2^k )
    $
    Como $abs(sin(k))<=1$, usando la desigualdad triangular
    $ abs(s_m-s_n) <= sumk(n+1,m) abs(sin(k))/2^k <= sumk(n+1,m) 1/2^k $
    Por hipótesis  $m>n$ entonces 
    $ m-n > 0 &--> 2^(m-n) > 1 > 0  \
              &--> 1 > 1/2^(m-n) > 0  \
              &--> -1 < -1/2^(m-n) < 0 \
              &--> 0 < 1-1/2^(m-n) < 1
              $
    Por tanto
    $ sumk(n+1,m) 1/2^k =  1/2^n (1-1/2^(m-n))<1/2^n $
    Entonces
    $ abs(s_m-s_n) <= sumk(n+1,m) 1/2^k < 1/2^n $
    Por tanto se ha demostrado que $abs(s_m-s_n)<2^(-n)$
    #qed
  ][
    _Demostración:_
    Dado $epsilon > 0$, escoja $N in NN$ tal que 
    $ N > log_2(1/epsilon) --> 2^N > 1/epsilon --> 1/2^N < epsilon $
    Sean $m, n >= N$ con $m>n$, por el punto anterior anterior, tenemos que 
    $ abs(s_m - s_n) < 1/2^n $
    Como $n >= N$, se cumple que $1/2^n <= 1/2^N$. Por lo tanto:
    $ abs(s_m - s_n) < 1/2^n <= 1/2^N < epsilon $
    Se satisface que $abs(s_m - s_n) < epsilon$ para todo $m, n >= N$. entonces $(s_n)$ es Cauchy. \
    Como $(s_n)$ es de Cauchy, entonces converge $(s_n)->L in RR$
    #qed
  ]
]

#exercise(title: "5. Hipótesis y contraejemplos")[
  #enum[
    Demuestre que $b_n=(-1)^n$ es una sucesión acotada que no es de Cauchy. Use la negación de la definición con $epsilon_0=1$.
  ][
    Sea $(q_n)$ una sucesión de números racionales que satisface
    $ 0 <= sqrt(2)-q_n < 10^(-n) quad (n in NN) $
    Demuestre que es de Cauchy y que converge en $RR$, pero no tiene límite en $QQ$. Explique qué muestra este ejemplo sobre el papel de la completitud en el criterio de Cauchy. Puede usar que $sqrt(2) in.not QQ$
  ]
][
  _Solución:_
  #enum[
    Negando la definición. Una sucesión $(a_n)$ no es de Cauchy, si
    $
    (exists epsilon in RR)(forall N in NN)(exists n,m in NN) (epsilon>0 and n>m>N and abs(a_n-a_m)>=epsilon) \
    $
    _Demostración:_ Sea $epsilon_0=1$, dado cualquier $N in NN$ elija $m=2N$ y $n=2N+1$. \
    De modo que se cumple que $n>m>N$, luego 
    $ abs(b_n-b_m) = abs((-1)^(2N) - (-1)^(2N+1)) = abs(1-(-1)) = abs(2) = 2 $
    Como $2>epsilon_0$, entonces $(b_n)$ no es de Cauchy
    #qed
  ][
    _Demostración (La sucesión es de Cauchy):_ \
    Sea $epsilon>0$, por la propiedad arquimedeana existe $N in NN$ tal que 
    $ 2dot 10^(-N)<epsilon $
    Para cualquier $n>m>=N$, por desigualdad triangular
    $ abs(q_n-q_m) <= abs(q_n-sqrt(2)) + abs(sqrt(2)-q_m) $
    Por hipotesís $0<=sqrt(2)-q_k<10^(-k)$ para todo $k in NN$, luego
    $ abs(sqrt(2)-q_n)+abs(sqrt(2)-q_m) < 10^(-n)+10^(-m) $
    Como $n>m>=N$
    $ 10^(-n)+10^(-m)  <= 2 dot 10^(-N) < epsilon $
    Entonces $abs(q_n-q_m)<epsilon$, por tanto $(q_n)$ es de Cauchy \
    Al $(q_n)$ ser de Cauchy es convergente, calculando su limite
    $ 
    0 <= sqrt(2)-q_n < 10^(-n) \
    -sqrt(2) <= q_n < 10^(-n)-sqrt(2) \
    sqrt(2) >= q_n > sqrt(2)-10^(-n) \
    $
    Calculando el limite de las cotas
    - $lim_(n->infinity) sqrt(2) = sqrt(2)$
    - $lim_(n->infinity) sqrt(2)-10^(-n) = sqrt(2)$
    Por teorema del sándwich $q_n -> sqrt(2)$ \
    Como $sqrt(2) in.not QQ$, entonces la sucesión es de Cauchy y converge en $RR$ 
    #qed
    #par[
      A pesar de que $(q_n)$ es una sucesión de Cauchy racional, su limite $sqrt(2)$ cae en un "hueco" que no pertenece a los racionales. La completitud de $RR$ tapa esos huecos, garantizando que toda sucesión de Cauchy en $RR$ tenga un limite que pertenezca a $RR$.
    ]
  ]
]