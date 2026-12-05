#import "@preview/showybox:2.0.4": *

#let props = (
  title: "Taller 1",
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

= Problemas

#exercise(title: "1. Representacion de una sucesion")[
  Considere 
  $
  a_n = (2n-1)/(n+2), quad b_1=3, quad b_(n+1)=2b_n-1, quad c_n=cos((n pi)/2)
  $
  + Calcule los seis primeros términos de cada sucesión.
  + Para $(b_n)$, conjeture una fórmula explícita y demuestre por inducción.
  + Determine el conjunto de valores de $(c_n)$ y explique por qué ese conjunto no contiene toda la información de la sucesión.
  + Indique cuáles de las tres sucesiones están dadas explícitamente y cuál recursivamente.
][
  _Solución:_
  #enum[
    $ (a_n) = {1/3, 3/4, 1, 7/6, 9/7, 11/8, dots } $ 
    $ (b_n) = {3, 5, 9, 17, 33, 65, dots} $
    $ (c_n) = {0, -1, 0, 1, 0, -1, dots } $
  ][
    Vea que al restar $1$ cada elemento de la sucesión se obtienen las potencias de $2$ $ {2,4,8,16,32,54,dots}$. Propongamos $b_n=2^n+1$
    #block[
    _Demostración:_
    - Caso base $n=1$
      $ b_1 = 2^1+1=3 $
      Se cumple con lo establecido que $b_1=3$ \
    - Suponga que para $k>=1$ se cumple $ b_k = 2^k+1 $
      Luego usando definición recurrente
      $
      b_(k+1) &= 2b_k - 1  \
      & = 2(2^k+1)-1 \
      & = 2^(k+1) + 1
      $
    Queda demostrado por inducción que $b_k=2^k+1$
    #qed
    ]
  ][
    El conjunto de valores de $(c_n)$ es $A={-1,0,1}$ \
    Vea que $A$ no contiene toda la información de la sucesión porque omite el orden, tampoco almacena valores repetidos por lo que se pierde la periodicidad y no representa que cada $n$ impar es $0$, ademas que pueden haber otras sucesiones distintas que compartan el mismo conjunto de valores.
  ][
    Las sucesiones $(a_n)$ y $(c_n)$ están dadas explícitamente, mientras que $(c_n)$ esta dada recursivamente
  ]
]

#exercise(title: "2. Monotonia y Cotas")[
  Sea $ u_n = (3n+1)/(n+2) $
  + Reescriba $u_n$ en la forma $A-B\/(n+2)$.
  + Demuestre que $(u_n)$ es estrictamente creciente calculando $u_(n+1)-u_n$.
  + Halle una cota inferior y una cota superior. Determine si alguna de ellas es máximo o mínimo.
  + Explique qué información conjunta proporcionan la monotonía y las cotas, sin usar todavía el teorema de convergencia monótona.
][
  _Solución:_
  #enum[
    Dividiendo:
    $ u_n = 3- 5/(n+2) $
  ][
    Por criterio de diferencia
    $ 
    U_(n+1) - u_n 
    & = 3-5/((n+1)+2) - 3+5/(n+2) \
    & = -5/(n+3)+5/(n+2) \
    & = (-5(n+2)+5(n+3))/((n+3)(n+2)) \
    & = (-5n-10+5n+15)/((n+3)(n+2)) \
    & = (5)/((n+3)(n+2)) > 0, quad forall n in NN\
    $
    Luego la sucesión $(u_n)$ es creciente.
  ][
    Para todo $n>=1$, se tiene que $n+2>=3$, ademas $0<n+2$ luego
    #show math.equation: set block(breakable: true)
    $
      0  < 1/(n+2)      <= 1/3 \
      0  > -5/(n+2)    >= -5/3 \
      3  > 3-5/(n+2)  >= 3-5/3 \
      3  > u_n          >= 4/3
    $
    Luego $4\/3$ es cota inferior y mínimo ya que esta en la sucesión.
    $ u_1 = 3-5/(1+2) = 4/3 $
    En cambio $3$ es cota superior pero no es máximo ya que no se encuentra en la sucesión, ya que si se encontrara debería existir un $n in NN$ tal que $u_n=3$
    $  3-5/(n+2) = 3 ==> -5/(n+2) = 0 ==> 5=0 $
    Luego $3 in.not (u_n)$, por tanto no es máximo.
  ][
    Si una sucesión tiene cotas nos asegura que no diverge a $plus.minus infinity$, y la monotonía nos permite ver el comportamiento de una sucesión si cambia de sentido y asegurar que no oscila.
  ]
]

#exercise(title: "3. Construccion de ejemplos y contraejemplos")[
  Construya una sucesión para cada condición y demuestre que cumple exactamente lo pedido:
  + Acotada, pero no monótona.
  + Estrictamente creciente y no acotada superiormente.
  + Eventualmente creciente, pero no creciente desde $n=1$.
  + Con exactamente dos valores distintos sin ser constante.
  No se aceptan solo lista de términos: debe proporcionar una regla de formación.
][
  _Solución:_
   + La sucesión $ a_n =  sin((n pi)/2) $ Esta sucesión aprovecha que la función seno está acotada entre -1 y 1. Así,  $a_n$ puede admitir los siguientes 3 valores $a_n=0$ si n es par y $a_n=1$ o $a_n=-1$ si el valor de n es impar. Así, la sucesión está acotada superiormente por 1 y acotada inferiormente por -1. Sin embargo, como sus términos oscilan entre -1 y 1, la función no es creciente ni decreciente, por lo tanto no es monótona, para verlo más claro, tomemos $a_2=0$, $a_3=-1$ y $a_4=0$. Así, $a_2>a_3$ pero $a_3<a_4$. 
  + La sucesión $ a_n = n $
    Los números enteros se pueden considerar como una sucesión creciente ya que
     $ n+1>n $   Además, al ser un conjunto infinito, no posee una cota superior. 
  + La sucesión $ a_n = (n-2)^2-(n-2) $ 
    Evaluando la sucesión para $n=1$ entonces $a_1=2$, para $n=2$  entonces $a_2=0$, como podemos ver $a_1>a_2$, sin embargo, $a_3=0$ y $a_4=2$. Para ver por qué se vuelve creciente, tomamos el término $a_n$ y lo comparamos con $a_(n+1)$, así:
    $ a_(n+1)-a_n= (n+1-2)^2-(n+1-2)- (n-2)^2 + (n-2)  $
     $ a_(n+1)-a_n= (n-1)^2-(n-1)-(n-2)^2 +(n-2)  $
     $ a_(n+1)-a_n= n^2-2n+1-n+1-n^2+4n-4 +n-2  $ 
      $ a_(n+1)-a_n= 2n-4  $ Como podemos ver, $2n-4<=0$ para $n<=2$ , sin embargo, $2n-4>0$ para $n>=3$. Por lo tanto, la sucesión se vuelve creciente luego de $n=3$  
    
  +  La sucesión $ a_n= (-1)^(n+1) $
     Esta sucesión toma los valores $a_n=1$ para $n=2k+1$ y $a_n=-1$ para $n=2k$ con 
     
     $k={0,1,2,3,...}$. Así, la sucesión tiene exactamente 2 valores y por lo tanto no es una sucesión constante. 
]

#exercise(title: "4. Subsucesiones")[
  Sea $ v_n = cos((n pi)/2) $
  + Construya tres subsucesiones constantes con valores distintos, escribiendo explícitamente sus indices $n_k$.
  + Construya una subsucesión que reproduzca el patrón completo $0,-1,0,1,dots$
  + Explique por qué la selección de índices $2,1,4,3,6,5,dots$ no define una subsucesión.
][ 
  _Solución:_
  + Una subsucesión es una sucesión de números naturales estrictamente crecientes.
  
    La primera subsucesión puede ser la de los números pares: siendo $n_k=2k$. Así, la subsucesión sería: $ v_(2k)=  cos(k pi)$
    
    Así mismo, la segunda subsucesión puede considerar los números múltiplos de 4, siendo esta: $n_k=4n$. Así, la subsucesión sería: $ v_(4k)=  cos(2k pi)$
    
    La tercera subsucesión la podemos considerar como los cuadrados de los naturales, los cuáles también son una sucesión creciente, siendo esta: $n_k=n^2$.  Así, la subsucesión sería: $ v_(k^2)=  cos((k^2 pi)/2) $
  + Una subsucesión con la que se puede conseguir el mismo patrón de la sucesión, es la subsucesión  $ n_k=3n $
    Esta subsucesión, cumple que $v_n=v_(3k)$, ya que la sucesión tiene 3 valores posibles, los cuáles se repiten en un 
  + Los subíndices 2,1,4,3,5,6... no cumplen con una subsucesión, ya que la subsucesión debe cumplir que el término $n_k$ sea menor que $n_(k+1)$, en este caso, $n_1=2$ y $n_2=1$, por lo tanto no puede ser considerada una subsucesión. 
]

#exercise(title: "5. Una recurrencia y una región invariable")[
  Sea $ x_1=1, quad x_(n+1)=sqrt(2+x_n) $
  + Demuestre por inducción que $1<=x_n<2$ para todo $n$
  + Pruebe que $x_(n+1)>= x_n$ para todo $n$.
  + Resuelva la ecuación de punto fijo $L=sqrt(2+L)$
  + Explique cuidadosamente por qué resolver la ecuación de punto fijo todavía no prueba que $(x_n)$ converja.
][
  #enum[
    _Demostración:_  Caso base $n=1$: Como $x_1=1$ tiene que $1<=1<=2$\ 
    Suponga que $1<=x_k<=2$, para $k>=1$. Luego
    $ 
    1 <= x_k <= 2 \
    3 <= 2+x_k <= 4 \
    sqrt(3) <= sqrt(2+x_k) <= sqrt(4) \
    sqrt(3) <= x_(k+1) <= 2 \
    $
    y como $1<=sqrt(3)<=x_(k+1)$, luego $1<=x_(k+1)<=2$
    #qed
  ][
    _Demostración:_ Caso base $n=1$: Evaluando $x_1=1,quad x_2=sqrt(3)$, entonces $x_2>=x_1$\
    Suponga que $x_(k+1)>=x_k$, para $k>=1$. Luego
    $
     x_(k+1) >= x_k \
     2+x_(k+1) >= 2+x_k \
     sqrt(2+x_(k+1)) >= sqrt(2+x_k) \
     x_(k+2) >= x_(k+1)
    $
    #qed
  ][
    Resolviendo para $L$
    $
    L=sqrt(2+L) \
    L^2-L-2=0 \
    (L-2)(L+1)=0
    $
    Luego $L=2$ o $L=-1$
  ][
    // PENDIENTE
    La ecuación de punto fijo no determina si la sucesión converja, solo dice el limite de la sucesión *si* esta converge. Esto ya que primero se deberia verificar que exista el limite $L$.
  ]
]

#exercise(title: "6. Identidad de Fibonacci")[
  Use la convención
  $ F_0=0,quad F_1=1, quad F_(n+2)=F_(n+1)+F_n $
  Demuestre por inducción que, para todo $n>=0$
  $ sum_(k=0)^n F_k = F_(n+2)-1 $
  Después verifique la identidad para $n=5$ mediante cálculo directo.
][
  #block[
    _Demostración:_
    Caso base $n=0$
    $ sum_(k=0)^n F_k = F_0 = 0 = 1-1 = F_(2) - 1 $
    Suponga que para $m>=0$ se cumple que
    $ sum_(k=0)^m F_k = F_(m+2) -1 $
    Luego
    $ 
    sum_(k=0)^(m+1) F_k = (sum_(k=0)^m F_k) + F_(m+1) 
    = F_(m+2)-1+F_(m+1)
    $
    Por la definición de la sucesión $F_(m+2)+F_(m+1)=F_(m+3)$, entonces
    $
    sum_(k=0)^(m+1) = F_((m+1)+2) - 1
    $
    Queda demostrado por inducción.
    #qed
  ]
  Verificando para $n=5$
  $ (F_n) =  {0,1,1,2,3,5,8,13,dots} $
  $ sum_(k=0)^5 F_k = F_7-1 = 13-1 = 12 $
  $ sum_(k=0)^5 F_k = 0 + 1 + 1 + 2 + 3 + 5 = 12 $
]