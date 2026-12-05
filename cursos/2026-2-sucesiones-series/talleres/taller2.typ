
#import "@preview/showybox:2.0.4": *

#let props = (
  title: "Taller 2",
  authors: (
    (name: "Christian Mauricio Cardenas Baron", id: "20251167009"),
    (name: "Federico Martinez Hernandez", id: "20251167001"),
  ),
  professor: "Andres Alejandro Rubiano Suarez",
  class: "Series y Sucesiones",
  date: datetime(year: 2026, month: 09, day: 10),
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

#set heading(numbering: "A.")

= Subsucesiones

#exercise(title: "Problema 1")[
  Sea $ a_n = cos((n pi)/2) $
  Determine fórmulas para tres subsucesiones constantes cuyos valores sean $1,0$ y $-1$. En cada caso, demuestre que la sucesión de indices utilizada es estrictamente creciente.
][
  Tomemos algunos valores de la sucesión
  $ (a_n)=(0,-1,0,1,0,-1,0,1,dots) $
  Note que alterna entre $0,-1,0,1$ con una periodicidad de $4$, luego tomando las subsucesiones
  $
  a_(2k-1) &= cos(frac((2k-1) pi, 2)) = 0 \
  a_(4k) &= cos(frac((4k)pi,2)) = cos(2k pi) = 1 \
  a_(4k-2) &= cos(frac((4k-2)pi,2)) = cos((2k-1) pi) = -1 \
  $
]

#exercise(title: "Problema 2")[
  Sea $(a_n)$ una sucesión decreciente y $(a_n_k)$ una subsucesión. Demuestre directamente, a partir de las definiciones, que $(a_n_k)$ es decreciente.
][
  _Demostración:_ Sea $(a_n)$ una sucesión decreciente, luego 
  $ a_(n+1) <= a_n, quad forall n in NN $
  Sea $(a_n_k)$ una subsucesión determinada por los indices estrictamente crecientes
  $ n_1 < n_2 < n_3 < dots $
  Como $n_k$ es estrictamente creciente tenemos que 
  $ n_k < n_(k+1) $
  Ademas como $(a_n)$ es decreciente tenemos que $forall n,m in NN$
  $ n<m ==> a_m <= a_n $
  Aplicando a $n=n_k$ y $m=n_(k+1)$ como 
  $ n_k <= n_(k+1)  ==> a_n_(k+1) <= a_n_k $
  Por tanto $(a_n_k)$ es decreciente. 
  #qed
]

#exercise(title: "Problema 3")[
  Construya una sucesión que no sea acotada y que posea dos subsucesiones acotadas con limites distintos. Escriba la sucesión mediante una fórmula por casos, indique las dos subsucesiones y justifique todas sus afirmaciones.
][
  Sea 
  $ 
  a_n = cases(
    n\, quad "si" n "es impar",
    2\, quad "si" n=4k\,    &quad& forall k in NN,
    3\, quad "si" n=4k+2\,  &    & forall k in NN
  ) 
  $
  La sucesión $a_n$ no es acotada ya que
  $ lim_(n->infinity) a_n = infinity $
  #list[
    La subsucesión dada por $a_(4k)=0$ con $k in NN$
    $ (a_(4k)) = (2,2,2,dots) $
    Luego 
    $ lim_(k->infinity) a_(4k) = 2 $
  ][
    La subsucesión dada por $a_(4k+2) = 3$ con $k in NN$
    $ (a_(4k+2)) = (3,3,3,dots) $
    Luego 
    $ lim_(k->infinity) a_(4k+2) = 3 $
  ]
]

= Sucesiones recurrentes

#exercise(title: "Problema 4")[
  Considere
  $ u_1=0, quad u_(n+1)=(u_n+6)/4 $
  + Calcule $u_2,u_3,u_4$
  + Pruebe por inducción que $0<=u_n<2$ para todo $n$
  + Demuestre que $(u_n)$ es estrictamente creciente.
  + Determine el único candidato posible a limite mediante la ecuación de punto fijo.
][
  #enum[
    $
    u_2 &= 6/4 = 3/2  \
    u_3 &= frac(3/2+6,4) = 15/8 \
    u_4 &= frac(15/8+6,4) = frac(15+48,8)/4 = 63/32
    $
  ][
    _Demostración:_
    Caso base $n=1$, como $u_1=0$, luego 
    $ 0<=u_1<2 $
    Suponga 
    $
    0<=u_n<2, quad forall n in NN 
    $
    Luego
    $ 
    0 <= u_n  < 2 \
    6 <= u_n + 6 < 8 \
    6/4 <= (u_n + 6)/4 < 8/4 \
    3/2 <= u_(n+1) < 2
    $
    Por tanto $0<=u_(n+1)<2$
    #qed
  ][
    _Demostración:_
    Caso base $n=1$, 
    $ u_1=3/2=12/8, quad u_(2) = 15/8 $
    Entonces $u_2>u_1$ \
    Suponga que
    $ u_(n+1)>u_(n), quad forall n in NN $
    Luego
    $
    u_(n+1)>u_(n) \
    u_(n+1)+6>u_(n)+6 \
    frac(u_(n+1)+6,4)>frac(u_(n)+6,4) \
    u_(n+2)>u_(n+1) \
    $
    Por tanto $(u_n)$ es creciente
    #qed
  ][
    Supongamos que la sucesión converge y que 
    $ lim_(n->infinity) u_n = L $
    Luego como $u_(n+1)$ también converge a $L$, usando la función de punto fijo
    $
    L = (L+6)/4 -> L=2
    $
  ]
]

#pagebreak()
#exercise(title: "Problema 5")[
  Sea 
  $ v_1=2, quad v_(n+1)=(v_n+3)/2 $
  Demuestre por inducción que 
  $ v_n=3-1/(2^(n-1)) $
  para todo $n>=1$. A partir de la fórmula, determine si la sucesión es creciente o decreciente y encuentre su limite.
][
  #list[
    _Demostración:_
    Caso base $n=1$, por definición de la sucesión 
    $ v_1=2 = 3-1 = 3-1/2^0 = 3-1/2^(1-1) $
    Suponga que
    $ v_n = 3-1/2^(n-1), quad forall n in NN $
    Luego
    $
    v_(n+1) = (v_n + 3)/2  
    &= 1/2(3-1/2^(n-1)+3)\
    &= 6/2 - 1/2(frac(1, 2^(n-1)))  \
    &= 3 - 1/2^n  \
    &= 3-1/2^((n+1)-1)
    $
    #qed
  ][
    Verificar si $v_n$ es creciente o decreciente por criterio de la resta
    $
    v_(n+1) - v_(n) &= 3-1/2^(n) -3 + 1/2^(n-1) \
    & = - 1/2(1/2^(n-1)) + 1/2^(n-1) \
    & = 1/2^(n-1) (-1/2+1) \
    & = 1/2^(n-1) (1/2) \
    & = 1/2^(n) > 0
    $
    Luego $v_n$ es creciente
  ][
    Supongamos que la sucesión converge, luego
    $ lim_(n->infinity) v_n = lim_(n->infinity) 3-1/2^(n-1) = 3 $
  ]
]

#exercise(title: "Problema 6")[
  Para la sucesión de Fibonacci, demuestre por inducción que
  $ sum_(k=1)^n F_(2k-1) = F_(2n) $
  para todo $n>=1$
][
  _Demostración:_
  Tome unos valores de Fibonacci
  $ F_n = {0,1,1,2,3,5,8,dots} $
  Caso Base $n=1$
  $ sum_(k=1)^1 F_(2k-1) = F_(1) = 1 = F_(2) $
  Suponga 
  $ sum_(k=1)^n F_(2k-1) = F_(2n), quad forall n in NN $
  Luego
  $
  sum_(k=1)^(m+1) F_(2k-1) 
  & = sum_(k=1)^m F_(2k-1) + F_(2(m+1)-1) \
  & = F_(2m) + F_(2m+1) \
  & = F_(2m+2)  \
  & = F_(2(m+1)) \
  $
  #qed
]

= Convergencia y Divergencia


  
#exercise(title: "Problema 7")[
  Utilice directamente la definición $epsilon - N$ para demostrar que 
  $ (2n-1)/(n+4) --> 2 $
][
  Sea $ a_n = frac(2n-1,n+4) $
  Luego $a_n --> 2$ si para todo $epsilon>0$ existe $N in NN$ tal que para todo $n>=N$
  $
  abs( frac(2n-1,n+4) - 2 ) < epsilon \
  $
  Simplificando
  $
  abs( frac(2n-1,n+4) - 2 ) =
  abs( frac(2n-1-2(n+4),n+4) ) =
  abs( frac(2n-1-2n-8,n+4) ) =
  abs( frac(-9,n+4) ) =
  frac(9,n+4)
  $
  Sea $n>=N$, con $N>9\/epsilon$ ,  luego
  $
  n > 9/epsilon ==> n+4 > 9/epsilon ==> epsilon> 9/(n+4) ==> 
  abs( frac(2n-1,n+4) -2 )= 9/(n+4)  < epsilon
  $
  Por tanto $a_n --> 2$
]

#exercise(title: "Problema 8")[
  Utilice directamente la definición $epsilon - N$ para demostrar que 
  $ 1/sqrt(n) --> 0 $
][
  Sea $ a_n = 1/sqrt(n) $
  Luego $a_n --> 0$ si para todo $epsilon>0$ existe $N in NN$ tal que para todo $n>=N$
  $ abs( 1/sqrt(n)- 0 ) < epsilon $
  Sea  $n>=N$  , con $display(N>1/epsilon^2)$  luego
  $ n>1/epsilon^2 ==> sqrt(n) > 1/epsilon ==> epsilon>1/sqrt(n) ==> abs(1/sqrt(n)-0)<epsilon  $
  Por tanto $a_n --> 0$
]

#exercise(title: "Problema 9")[
  Demuestre que la sucesión
  $ a_n=sin((n pi)/2) $
  es divergente. Su argumento debe identificar dos subsucesiones convergentes con limites distintos.
][
   Podemos tomar las dos subsucesiones, correspondientes a $n_k=2k$ y $m_k=4n-1$. 
    Así: $ a_(2k)=sin((2k pi)/2)=sin(k pi)=0  $
    Por lo tanto L=0 para esta subsucesión. Sin embargo:
    $ a_(4k-1)=sin(((4k-1) pi)/2)=-1  $
    Así, L=-1 para esta subsucesión. Por lo tanto, como se tienen dos valores diferentes para L en dos subsucesiones diferentes que convergen, entonces la sucesión es divergente. 
  ]
  

#exercise(title: "Problema 10")[
  Sean $(a_n)$ y $(b_n)$ sucesiones tales que existe $N_0 in NN$ con $a_n=b_n$ para todo $n>=N_0$.\
  Demuestre que, si $a_n->L$, entonces $b_n->L$. Redacte la prueba completa con cuantificadores.
][
  Como hipótesis, se tiene que $a_n->L$. Esto significa que:
  $ forall (epsilon>0)  quad  exists N in NN quad forall n>=N $ tal que:
   $ abs(a_n-L)< epsilon $ Sin embargo, también tenemos como hipótesis que existe $N_0 in NN$ con $a_n=b_n$ para todo $n>=N_0$.
   Por lo tanto, definimos  $N_1=max{N,N_0}$ con esto tenemos que $N_1>=N_0$ y $N_1>=N$.
   
    Así, sea $n in NN$. Como   $n>=N_1>N$ y además como $n>=N_1>=N_0$ entonces $a_n=b_n$. Por lo tanto: 
   $ abs(a_n-L)< epsilon $ y  $ abs(a_n-L)= abs(b_n-L) $ 
   Entonces: $ abs(b_n-L)< epsilon $
   Por lo tanto $b_n->L$
  ]