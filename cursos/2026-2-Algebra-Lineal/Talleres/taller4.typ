#import "@preview/showybox:2.0.4": *

#let props = (
  title: "Taller 4",
  authors: (
    (name: "Christian Mauricio Cardenas Baron", id: "20251167009"),
    (name: "Federico Martinez Hernandez", id: "20251167001"),
  ),
  professor: "Yudy Marcela Bolaños Rivera",
  class: "Algebra Lineal",
  date: datetime(year: 2026, month: 10, day: 26),
)

// Custom Box
#let exercise(..args) = {
  // COMMENT THIS TO PRINT
  // START:
  // pagebreak()
  // END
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
#let note(color: luma(30%), width: auto, prefix: [*Nota*], content) = {
  align(center, block(
    width: width,
    stroke: (paint: color, thickness: 1pt, dash: "dashed"),
    inset: (x: 0.8em, y: 0.6em),
    radius: 0.5em,
    align(left, text(color, {
      prefix
      h(.6em)
      content
    })),
  ))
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
#set enum(numbering: "(i)")

#set math.mat(align: right, column-gap: .75em, delim: math.bracket)
#show math.equation.where(block: false): set math.mat(column-gap: .5em)

// COMMENT THIS TO PRINT
// START:
// #set page(height: auto, margin: 1em, numbering: none)
// END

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



= Taller
Desarrollar los siguientes ejercicios del libro de Kolman@kolman2013álgebra
- Ejercicio 4.1: 15, 24
- Ejercicio 4.2: 34, 37
- Ejercicio 5.1: 9
- Ejercicio 5.2: 12, 23
- Ejercicio 6.1: 1, 16
- Ejercicio 6.2: 12, 26, T.13
- Ejercicio 6.3: 2, 15
- Ejercicio 6.4: 16, 17

= Desarrollo

#exercise(title: "Ejercicio 4.1 - 15")[
  Determine el area del triangulo con vertices $(3,3),(-1,-1),(4,1)$
][
  _Solución:_ Sabemos que el area de un triangulo con vertices $(x_1,y_1),(x_2,y_2),(x_3,y_3)$ se puede calcular con determinantes de la siguiente forma
  $ "area" triangle = 1/2 abs(det mat(x_1, y_1, 1; x_2, y_2, 1; x_3, y_3, 1)) $
  Aplicándolo a los vertices dados:
  $
    "area" triangle & = 1/2 abs(det mat(3, 3, 1; -1, -1, 1; 4, 1, 1)) \
    & = 1/2 abs(3 det mat(-1, 1; 1, 1) - 3 det mat(-1, 1; 4, 1) + det mat(-1, -1; 4, 1)) \
    & = 1/2 abs(3(-2) - 3(-5) + 3) \
    & = 1/2 abs(-6 + 15 + 3) \
    & = abs(12)/2 = 6
  $
]

#exercise(title: "Ejercicio 4.1 - 24")[
  ¿Cuales de los vectores
  $
    u_1=(1,2), quad u_2=(0,1), quad u_3=(-2,-4), quad u_4=(-2,1), quad u_5=(2,4), quad u_6=(-6,3)
  $
  son (o están)
  - ortogonales?
  - en la misma dirección?
  - en direcciones opuestas?
][
  _Solución:_
  #import "@preview/cetz:0.5.2" 
  #align(center, cetz.canvas({
    import cetz.draw: *
    let x-range = 6
    let y-range = 4
    // Draw axes with arrows
    let arrow-style = (
      mark: (start: "stealth", end: "stealth"),
      stroke: 1pt + rgb("#555"),
    )
    line((-x-range - 1, 0), (x-range + 1, 0), ..arrow-style, name: "x-axis")
    line((0, -y-range - 1), (0, y-range + 1), ..arrow-style, name: "y-axis")
    // Add axis labels
    content((rel: (-.25, .25), to: "x-axis.end"), $x$, anchor: "south-west")
    content((rel: (.5, 0), to: "y-axis.end"), $y$, anchor: "north-east")
    // Add axis numbers
    for x in range(x-range) {
      content((x + 1, -0.3), $#(x + 1)$)
      content((-(x + 1.1), -0.3), $-#(x + 1)$)
    }
    for y in range(y-range) {
      content((-0.25, y + 1), $#(y + 1)$)
      content((-0.35, -(y + 1)), $-#(y + 1)$)
    }
    // Add axis dots
    for x in range(-x-range, x-range + 1) {
      circle((x, 0), radius: 1pt, fill: black)
    }
    for y in range(-y-range, y-range + 1) {
      circle((0, y), radius: 1pt, fill: black)
    }
    // CONTENT
    let vector-style = (mark: (end: "stealth"))
    // u_1
    line((0, 0), (1, 2), ..vector-style, name: "u_1")
    content((rel: (0.1, 0), to: "u_1.end"), anchor: "north-west", $u_1$)
    // u_2
    line((0, 0), (0, 1), ..vector-style, name: "u_2")
    content((rel: (0.1, 0), to: "u_2.end"), anchor: "south-west", $u_2$)
    // u_3
    line((0, 0), (-2, -4), ..vector-style, name: "u_3")
    content((rel: (0.3, 0), to: "u_3.end"), anchor: "south-west", $u_3$)
    // u_4
    line((0, 0), (-2, 1), ..vector-style, name: "u_4")
    content((rel: (0, 0.1), to: "u_4.end"), anchor: "south-west", $u_4$)
    // u_5
    line((0, 0), (2, 4), ..vector-style, name: "u_5")
    content((rel: (0.1, 0), to: "u_5.end"), anchor: "north-west", $u_5$)
    // u_6
    line((0, 0), (-6, 3), ..vector-style, name: "u_6")
    content((rel: (0, 0.1), to: "u_6.end"), anchor: "south-west", $u_6$)
  }))
  #list[
    *Misma dirección:*
    - $2u_1=u_5$ así están en la misma dirección
    - $3u_4=u_6$ así están en la misma dirección
  ][
    *Dirección Opuesta:*
    - $u_3=-1/2u_1=-u_5$ así $u_3$ esta en dirección opuesta a $u_1$ y $u_5$
  ][
    *Ortogonales:*
    - $u_1 dot u_4 = (1,2) dot (-2,1) = -2+2=0$ por tanto $u_1$ y $u_4$ son ortogonales, Como $u_1$ y $u_4$ son ortogonales y ademas $u_1,u_5$ y $u_4,u_6$ comparten dirección respectivamente luego
      - $u_1$ y $u_6$ son ortogonales.
      - $u_5$ y $u_4$ son ortogonales.
      - $u_5$ y $u_6$ son ortogonales.
    - $u_3 dot u_4 = (-2,-4) dot (-2,1) = 4-4 = 0$ por tanto $u_3$ y $u_4$ son ortogonales. Como $u_4$ y $u_6$ comparten dirección
      - $u_3$ y $u_6$ son ortogonales
  ]
 
]

#exercise(title: "Ejercicio 4.2 - 34")[
  El vector $u=(20,30,80,10)$ proporciona el número de receptores, reproductores de discos compactos, bocinas y grabadoras que están a la venta en una tienda de artículos de sonido. El vector $v=(200,120,80,70)$ representa el precio (en dólares) de cada receptor, reproductor de discos compactos, juego de bocinas y grabadora, respectivamente. ¿Qué le indicaría el producto punto $u dot v$ al propietario de la tienda?
][
  _Solución:_ Como los vectores $u,v$ están bien organizados representando información $("cantidad", "valor unitario")$ sobre artículos de la tienda $("receptores", "reproductores", "bocinas", "grabadoras")$. Al hacer el producto punto se multiplicaría el valor unitario por la cantidad de unidades disponibles de cada articulo, y luego se sumarian los productos, dando como resultado el valor total de los artículos disponibles en la tienda.
  $
    u dot v = (20,30,80,10) dot (200,120,80,70) = 4000 + 3600 + 6400 + 700 = 14700
  $
]

#exercise(title: "Ejercicio 4.2 - 37")[
  #quote(block: true)[
    _Los ejercicios 36 a 39 implican el uso de matrices binarias._ \
  ]
  Sea $u=(0,1,0,1)$. Determine un vector $v$ en $B^4$ tal que $u+v=bold(0)$. ¿Existe más de un vector $v$? Explique.
][
  _Solución:_ Por definición de suma de vectores tendríamos que
  $
    u + v = (0+v_1,1+v_2,0+v_3,1+v_4) = bold(0) ==> cases(
      0+v_1=0, 1+v_2=0, 0+v_3=0, 1+v_2=0
    ) ==> cases(v_1=0, v_2=1, v_3=0, v_4=1) ==> v=(0,1,0,1)
  $
  Por como esta definida la suma binaria
  $ 0+0=0, quad 0+1=1, quad 1+0=1, quad 1+1=0 $
  - Si $u_i=0$ entonces es necesario que $v_i=0$ para que $u_i+v_i=0$
  - Si $u_i=1$ entonces es necesario que $v_i=1$ para que $u_i+v_i=0$
  Por tanto no hay otro $v$ que satisfaga $u+v=bold(0)$
]

#exercise(title: "Ejercicio 5.1 - 9")[
  Determine el área del triángulo con vertices
  $ P_1=(1,-2,3), quad P_2=(-3,1,4), quad P_3=(0,4,3) $
][
  _Solución:_ Tome los vectores lados del triangulo
  $
    u & = arrow(P_1P_2) = (-3,1,4)-(1,-2,3) = (-4,3,1) \
    v & = arrow(P_1P_3) = (0,4,3)-(1,-2,3) = (-1,6,0)
  $
  Luego para obtener el area del triangulo tomamos la mitad del area del paralelogramo definido por esos dos vectores
  $
    "area" triangle & = 1/2 norm(u times v) \
                    & = 1/2 norm(det mat(i, j, k; -4, 3, 1; -1, 6, 0)) \
                    & = 1/2 norm(-6i + j - 21k) \
                    & = 1/2 sqrt(6^2 + 1^2 + 21^2) \
                    & = 1/2 sqrt(36+1+441) \
                    & = 1/2 sqrt(478) approx 10.931606
  $
  
]


#exercise(title: "Ejercicio 5.2 - 12")[
  En cada uno de los ejercicio siguientes, determine un par de planos cuya intersección sea la recta dada.
  #{
    show math.equation: set align(left)
    grid(columns: (1fr, 1fr, 1fr),)[
      1. $
          x=2-3t\
          y=3+t \
          z=2-4t
        $
    ][
      2. $frac(x-2, -2) = frac(y-3, 4) = frac(z+4, 3)$
    ][
      3. $
          & x=    & 4t \
          & y=1 + & 5t \
          & z=2 - &  t
        $
    ]
  }
  #note[
    Se están dando ecuaciones parametricas para la recta en $R^3$, a medida que $t$ toma valores va dando coordenadas $(x,y,z)$ de cada punto de la recta.
  ]
][
  _Solución:_
  #enum[
    Determinando las ecuaciones de la recta en forma simétrica, despejando $t$ e igualando:
    $ (2-x)/3 = y-3 = (2-z)/4 $
    Entonces, la recta dada es la intersección de los planos:
    $
           (2-x)/3 = y-3 quad & and quad y-3 = (2-z)/4 \
            2-x = 3(y-3) quad & and quad 4(y-3) = 2-z \
              2-x = 3y-9 quad & and quad 4(y-3) = 2-z \
      #rect($x+3y-11=0$) quad & and quad #rect($4y+z-14=0$)
    $
    #note[
      También se puede obtener otro plano relacionando $x$ y $z$.
    ]
    #note[
      Ademas se puede obtener el haz de planos que pasan por esa recta con la combinación lineal de los planos ya encontrados en este caso:
      $ k_1(x+3y-11)+k_2(4y+z-14)=0 quad quad k_1,k_2 in RR $
    ]
  ][
    Determinando las ecuaciones de la recta en forma simétrica:
    $ (x-2)/(-2) = (y-3)/4 = (z+4)/3 $
    Entonces la recta dada es la intersección de los planos:
    $
      (x-2)/(-2) = (y-3)/4 quad & and quad (y-3)/4 = (z+4)/3 \
          4(x-2) = -2(y-3) quad & and quad 3(y-3) = 4(z+4) \
              4x-8 = -2y+6 quad & and quad 3y-9 = 4z+16 \
       #rect($4x+2y-14=0$) quad & and quad #rect($3y-4z-25=0$) \
    $
  ][
    Determinando las ecuaciones de la recta en forma simétrica, despejando $t$ e igualando:
    $ x/4 = (y-1)/5 = 2-z $
    Entonces la recta dada es la intersección de los planos:
    $
             x/4=(y-1)/5 quad & and quad (y-1)/5 = 2-z \
               5x=4(y-1) quad & and quad y-1 = 5(2-z) \
                 5x=4y-4 quad & and quad y-1 = 10-5z \
      #rect($5x-4y+4=0$) quad & and quad #rect($y+5z-11=0$) \
    $
  ]
]



#exercise(title: "Ejercicio 5.2 - 23")[
  Determine una recta que pase por el punto $(-2,5,-3)$ y sea perpendicular al plano $2x-3y+4z+7=0$
][
  _Solución:_ Vea que el vector normal al plano es $n=(2,-3,4)$, luego para que la recta que pase por el punto $P=(-2,5,-3)$ sea perpendicular al plano su vector director $v$ debe tener la misma dirección que $n$, así
  $ v=(2,-3,4) $
  Usando el vector director $v$ y el punto $P$, sacamos las ecuaciones de la recta
  - Ecuación vectorial:
    $ (x,y,z)=P+v t=(-2,5,-3)+(2,-3,4)t, quad t in RR $
  - Ecuaciones paramétricas:
    $ cases(x=-2+2t, y=5-3t, z=-3+4t) $
  - Ecuación simétrica
    $ (x+2)/2 = (y-5)/(-3) = (z+3)/4 $
  
]


#exercise(title: "Ejercicio 6.1 - 1")[
  #quote(block: true)[
    _En los ejercicios 1 a 4, determine si el conjunto dado $V$ es cerrado bajo las operaciones $plus.o$ y $dot.o$._ \
  ]
  $V$ es el conjunto de todos los pares ordenados de número reales $(x,y)$, donde $x>0$ y $y>0$ con las operaciones:
  $
    (x,y) & plus.o (x',y') = (x+x',y+y') \
        c & dot.o (x,y) = (c x,c y)
  $
][
  _Solución:_
  Verificando cerradura de $plus.o "y" dot.o$ sobre $V$. Sean $u,u in V$ y $c in RR$
  - Cerradura Suma: $u plus.o v = (u_1+v_1,u_2+v_2)$ \ 
    Como $u_1+v_1>0$ y $u_2+v_2>0$, luego $(u_1+v_1,u_2+v_2) in V$
  - Cerradura Producto: $c dot.o u = (c u_1, c u_2)$ \
    Como $c$ no necesariamente es positivo, entonces puede darse el caso que $c u_1 <=0$ y $c u_2<=0$, por tanto $(c u_1, c u_2) in.not V$
  Luego $V$ es cerrado bajo $plus.o$ pero no bajo $dot.o$
]

#exercise(title: "Ejercicio 6.1 - 16")[
  #quote(block: true)[
    _En los ejercicios 11 a 17, determine si el conjunto dado, junto con las operaciones dadas, es un espacio vectorial. Si no lo es, enumere las propiedades de la definición 1 que no se cumplen._
  ]
  El conjunto de todos los pares ordenados de números reales $(x,y)$ con las operaciones
  $
    (x,y) & plus.o (x','y') = (x+x',y+y') \
        c & dot.o (x,y) = (0,0)
  $
][
  _Solución:_
  Sea $V={(x,y): x,y in RR}$ verificando si $V$ es un espacio vectorial con las operaciones dadas
  - *Suma:* Como es la suma estándar de vectores en $RR^n$ se heredan todas las propiedades.
  - *Producto:* Sean $u,v in V$ y $c,d in RR$, luego 
    - Cerradura:  $c dot.o u = (0,0) in V$
    - Distributividad sobre suma de vectores:
      $
      c dot.o (u plus.o v) 
      &= c dot.o (u_1+v_1, u_2+v_2) \
      &= (0,0) \
      &= (0+0,0+0) \
      &= (0,0)+(0,0) \
      &= c dot.o u + c dot.o v
      $
    - Distributividad sobre suma de escalares:
      $
      (c+d) dot.o u 
      &= (0,0) \
      &= (0+0,0+0) \
      &= (0,0)+(0,0) \
      &= c dot.o u + d dot.o u
      $
    - Asociatividad mixta:
      $
      c dot.o (d dot.o u) 
      &= c dot.o (0,0) 
      &= (0,0) 
      &= (c d) dot.o u
      $
    - Neutro multiplicativo: No existe un neutro $1$ tal que 
      $ 1 dot.o u = u $
      Ya que para todo $c in RR$ se tiene que $c dot.o u = (0,0)$, luego no necesariamente $u=(0,0)$
  Por tanto $V$ no es un espacio vectorial, a falta de neutro multiplicativo
]

#exercise(title: "Ejercicio 6.2 - 12")[
  Muestre que $P_n$ es un subespacio de $P$.
][
  _Demostración:_ Vea que $P_n$ no es vació, ya que $0 in P_n$ porque $"grad"(0)=0<=n$ \
  Sean $p(x), q(x) in P_n$ tal que
  $
  p(x) &= p_0 + p_1x + p_2x^2 + dots + p_n x^n, quad &p_i in RR \
  q(x) &= q_0 + q_1x + q_2x^2 + dots + q_n x^n,      &q_i in RR \
  $
  Por definición de suma de polinomios
  $ p(x) + q(x) = (p_0+q_0) + (p_1+q_1)x + (p_2+q_2)x^2 + dots + (p_n+q_n)x^n $
  - Si $p_n+q_n != 0$, entonces $"grad"(p(x)+q(x))=n$, luego $p(x)+q(x) in P_n$
  - Si $p_n+q_n = 0$, entonces $"grad"(p(x)+q(x))=n-1<n$, luego $p(x)+q(x) in P_n$
  Por tanto $P_n$ es cerrado bajo suma. \
  Sea $c in RR$, así
  $ c p(x) = c p_0 + c p_1 x + c p_2 x^2 + dots + c p_n x^n $
  - Si $c!=0$, entonces $"grad"(c p(x))=n$, luego $c p(x) in P_n$
  - Si $c=0$, entonces $"grad"(c p(x))=0<=n$, luego $c p(x) in P_n$
  Por tanto $P_n$ es cerrado bajo producto por escalar. \
  Entonces $P_n$ es subespacio de $P$
  #qed
]

#exercise(title: "Ejercicio 6.2 - 26")[
  Cual de los siguiente vectores son combinaciones lineales de
  $
    A_1=mat(1, -1; 0, 3), quad A_2=mat(1, 1; 0, 2), quad A_3=mat(2, 2; -1, 1)
  $
  #show math.equation: set align(left)
  #grid(columns: 4, inset: (x: 4em))[
    1. $ mat(5, 1; -1, 9) $
  ][
    2. $ mat(-3, -1; 3, 2) $
  ][
    3. $ mat(3, -2; 4, 2) $
  ][
    4. $ mat(1, 0; 2, 1) $
  ]
][
  #let cA=$mat(c_1+c_2+2c_3, -c_1+c_2+2c_3; -c_3, 3c_1+2c_2+c_3)$
  _Solución:_
  Vea que la combinación lineal de $A_1,A_2,A_3$ con $c_1,c_2,c_3 in RR$ es
  $
  c_1A_1+c_2A_2+c_3A_3 
  &= c_1 mat(1,-1;0,3) + c_2mat(1,1;0,2) + c_3mat(2,2;-1,1) \
  &= mat(c_1,-c_1;0,3c_1) + mat(c_2,c_2;0,2c_2) + mat(2c_3,2c_3;-c_3,c_3) \
  &= cA 
  $
  #enum[
    Verificando la matriz dada si es combinación lineal
    $ mat(5,1;-1,9) = cA --> c_3=1 $
    Montando el sistema
    $
      cases(
        c_1  & +c_2  & +2c_3 & =5,
        -c_1 & +c_2  & +2c_3 & =1,
        3c_1 & +2c_2 & +c_3 & =9
      ) --> cases(
        c_1  & +c_2  & +2 & =5,
        -c_1 & +c_2  & +2 & =1,
        3c_1 & +2c_2 & +1 & =9
      ) --> cases(
        c_1  & +c_2  & =3,
        -c_1 & +c_2  & =-1,
        3c_1 & +2c_2 & =8
      )
    $
    Resolviendo
    #{
    set math.mat(augment: 2)
    $
    mat(1,1,3;-1,1,-1;3,2,8) stretch(->)^(f_2+f_1)_(f_3-3f_1)
    mat(1,1,3;0,2,2;0,-1,-1) stretch(->)^(1/2f_2)_(-f_3)
    mat(1,1,3;0,1,1;0,1,1) stretch(->)^(f_1-f_2)
    mat(1,0,2;0,1,1;0,1,1) --> cases(c_1=2,c_2=1)
    $
    }
    El sistema tiene solución $c_1=2,c_2=1,c_3=1$. \
    Por tanto $mat(5,1;-1,9)$ es combinación lineal de $A_1,A_2,A_3$
  ][
    Verificando la matriz dada si es combinación lineal
    $ mat(-3,-1;3,2) = cA  --> c_3=-3 $
    Montando el sistema
    $
    cases(
      c_1  &+c_2  &+2c_3 &=-3,
      -c_1 &+c_2  &+2c_3 &=-1,
      3c_1 &+2c_2 &+c_3 &=2,
    ) --> cases(
      c_1  &+c_2  &+2(-3) &=-3,
      -c_1 &+c_2  &+2(-3) &=-1,
      3c_1 &+2c_2 &+(-3) &=2,
    ) --> cases(
      c_1  &+c_2  &=3,
      -c_1 &+c_2  &=5,
      3c_1 &+2c_2 &=5,
    )
    $
    Resolviendo
    #{
      set math.mat(augment: 2)
      $
      mat(1,1,3;-1,1,5;3,2,5) stretch(->)^(f_2+f_1)_(f_3-3f_1)
      mat(1,1,3;0,2,8;0,-1,-4) stretch(->)^(1/2f_2)_(-f_3)
      mat(1,1,3;0,1,4;0,1,4) stretch(->)^(f_1-f_2)
      mat(1,0,-1;0,1,4;0,1,4) --> cases(c_1=-1,c_2=4)
      $
    }
    Luego el sistema tiene solución $c_1=-1,c_2=4,c_3=-3$ \
    Por tanto $mat(-3,-1;3,2)$ es combinación lineal de $A_1,A_2,A_3$
  ][
    Verificando la matriz dada si es combinación lineal
    $ mat(3, -2; 4, 2) = cA --> c_3=-4 $
    Montando el sistema
    $
    cases(
      c_1  &+c_2  &+2c_3 &=3,
      -c_1 &+c_2  &+2c_3 &=-2,
      3c_1 &+2c_2 &+c_3  &=2,
    ) --> cases(
      c_1  &+c_2  &+2(-4) &=3,
      -c_1 &+c_2  &+2(-4) &=-2,
      3c_1 &+2c_2 &+(-4)  &=2,
    ) --> cases(
      c_1  &+c_2   &=11,
      -c_1 &+c_2  &=6,
      3c_1 &+2c_2 &=6,
    )
    $
    Resolviendo
    #{
      set math.mat(augment: 2)
      $
      mat(1,1,11;-1,1,6;3,2,6) stretch(->)^(f_2+f_1)_(f_3-3f_1)
      mat(1,1,11;0,2,17;0,-1,-27) stretch(->)^(1/2f_2)_(-f_3)
      mat(1,1,11;0,1,17/2;0,1,27) --> c_2=17/2 and c_2=27
      $
    }
    Luego el sistema no tiene solución. \
    Por tanto $mat(3,-2;4,2)$ no es combinación lineal de $A_1,A_2,A_3$
  ][
    Verificando la matriz dada si es combinación lineal
    $ mat(1, 0; 2, 1) = cA --> c_3=-2 $
    Montando el sistema
    $
    cases(
      c_1  &+c_2  &+2c_3 &=1,
      -c_1 &+c_2  &+2c_3 &=0,
      3c_1 &+2c_2 &+c_3  &=1,
    ) --> cases(
      c_1  &+c_2  &+2(-2) &=1,
      -c_1 &+c_2  &+2(-2) &=0,
      3c_1 &+2c_2 &+(-2)  &=1,
    ) --> cases(
      c_1  &+c_2   &=5,
      -c_1 &+c_2  &=4,
      3c_1 &+2c_2 &=3,
    )
    $
    Resolviendo
    #{
      set math.mat(augment: 2)
      $
      mat(1,1,5;-1,1,4;3,2,3) stretch(->)^(f_2+f_1)_(f_3-3f_1)
      mat(1,1,5;0,2,9;0,-1,-12) stretch(->)^(1/2f_2)_(-f_3)
      mat(1,1,11;0,1,9/2;0,1,12) --> c_2=9/2 and c_2=12
      $
    }
    Luego el sistema no tiene solución. \
    Por tanto $mat(1,0;2,1)$ no es combinación lineal de $A_1,A_2,A_3$
  ]
]

#exercise(title: "Ejercicio 6.2 - T.13")[
  Demuestre que si un subconjunto $W$  de un espacio vectorial $V$ no contiene el vector cero, entonces $W$ no es un subespacio de $V$.
][
  _Demostración:_
  Por definición para que $W$ sea un subespacio de $V$ debe cumplirse $W$ sea cerrado bajo las operaciones suma y producto por escalar de $V$. \
  Suponga que $W$ es subespacio de $V$, por tanto debe ser cerrado por producto por escalar.\
  Sea $w in W$ y $c$ un escalar, entonces $c w in W$, en especifico si $c=0$, luego $0 w = bold(0) in W$, lo cual contradice que $bold(0) in.not W$ por tanto es necesario que que $W$ contenga el vector cero.
  #qed
]

#exercise(title: "Ejercicio 6.3 - 2")[
  ¿Cuales de los siguientes conjuntos de vectores generan a $RR^3$?
  + ${(1,-1,2),(0,1,1)}$
  + ${(1,2,-1),(6,3,0),(4,-1,2),(2,-5,4)}$
  + ${(2,2,3),(-1,-2,1),(0,1,0)}$
  + ${(1,0,0),(0,1,0),(0,0,1),(1,1,1)}$
][
  _Solución:_
  Sea $bold(x)=(x,y,z) in RR^3$ y sean $c_i in RR$ para $1<=i<=k$ donde $k$ es el numero de elementos del conjunto dado. Verificando si cada conjunto genera $RR^3$:
  #enum(spacing: 1em)[
    $S={(1,-1,2),(0,1,1)}$
    $
    bold(x) &= c_1(1,-1,2)+ c_2(0,1,1) \
    bold(x) &= (c_1,-c_1,2c_1)+ (0,c_2,c_2) \
    (x,y,z) &= (c_1,-c_1+c_2, 2c_1+c_2) 
    $
    Montando el sistema
    $
    &cases(
      c_1        &= x,
      -c_1 + c_2 &= y --> c_2 = x+y,
      2c_1 + c_2 &= z --> c_2 = -2x+z
    )
    $
    Como $c_2=x+y=-2x+z$, luego $S$ solo puede generar vectores tal que $3x+y-z=0$.
    Por tanto $S$ no es generador de $RR^3$
  ][
    $S={(1,2,-1),(6,3,0),(4,-1,2),(2,-5,4)}$
    $
    bold(x) &= c_1(1,2,-1) + c_2(6,3,0) + c_3(4,-1,2) + c_4(2,-5,4) \
    bold(x) &= (c_1,2c_1,-c_1) + (6c_2,3c_2,0) + (4c_3,-c_3,2c_3) + (2c_4,-5c_4,4c_4) \
    (x,y,z) &= (c_1+6c_2+4c_3+2c_4, 2c_1+3c_2-c_3-5c_4, -c_1+2c_3+4c_4) 
    $
    Montando el sistema:
    $
    cases(
      c_1 &+6c_2 &+4c_3 &+2c_4 &= x,
      2c_1 &+3c_2 &-c_3 &-5c_4 &= y,
      -c_1 &&+2c_3 &+4c_4 &= z
    )
    $
    Resolviendo el sistema
    #{
    set math.mat(augment: 4)
    $
    mat(
      1,6,4,2,x;
      2,3,-1,-5,y;
      -1,0,2,4,z
    ) stretch(->)^(f_2-2f_1)_(f_3+f_1)
    mat(
      1,6,4,2,x;
      0,-9,-9,-9,y-2x;
      0,6,6,6,z+x
    ) stretch(->)^(-1/9f_2)_(1/6f_3)
    mat(
      1,6,4,2,x;
      0,1,1,1,(2x-y)/9;
      0,1,1,1,(x+z)/6
    )
    $
    }
    De esto obtenemos que el sistema solo tiene solución cuando 
    $
    (2x-y)/9 &= (x+z)/6 \
    12x-6y &= 9x+9z \
    3x-6y-9z &= 0 \
    x-2y-3z &= 0
    $
    Entonces $S$ solo genera vectores que se encuentran en ese plano.\
    Por tanto $S$ no genera $RR^3$
  ][
    $S={(2,2,3),(-1,-2,1),(0,1,0)}$
    $
    bold(x) &= c_1(2,2,3) + c_2(-1,-2,1) + c_3(0,1,0) \
    bold(x) &= (2c_1,2c_1,3c_1) + (-c_2,-2c_2,c_2) + (0,c_3,0) \
    (x,y,z) &= (2c_1-c_2, 2c_1-2c_2+c_3, 3c_1+c_2) 
    $
    Montando el sistema
    $
    cases(
      2c_1&-c_2&=x,
      2c_1&-2c_2+c_3&=y,
      3c_1&+c_2&=z
    )
    $
    Resolviendo el sistema
    #{
      set math.mat(augment: 3)
      $
      & mat( 2,-1,0,x; 2,-2,1,y; 3,1,0,z; ) 
      stretch(->)_(f_3+f_1) mat(
        2,-1,0,x;
        2,-2,1,y;
        5,0,0,z+x;
      )
      stretch(->)^(f_1<->f_3) mat(
        5,0,0,z+x;
        2,-2,1,y;
        2,-1,0,x;
      ) \
      stretch(->)^(-5f_2)_(-5f_3) & mat(
        5,0,0,z+x;
        -10,10,-5,-5y;
        -10,5,0,-5x;
      )
      stretch(->)^(f_2+2f_1)_(f_3+2f_1) mat(
        5,0,0,z+x;
        0,10,-5,-5y+2(z+x);
        0,5,0,-5x+2(z+x);
      ) \
      stretch(->)^(f_2-2f_3) & mat(
        5,0,0,z+x;
        0,0,-5,-5y+2(z+x)-2(-5x+2(z+x));
        0,5,0,-5x+2(z+x);
      ) \
      stretch(->)^"simplificando" & mat(
        5,0,0,x+z;
        0,0,-5,8x-5y-2z;
        0,5,0,-3x+2z;
      ) 
      stretch(->)^(-f_2<->f_3) mat(
        5,0,0,x+z;
        0,5,0,-3x+2z;
        0,0,5,-8x+5y+2z;
      )
      $
    }
    Así el sistema tiene solución
    $
      c_1=(x+z)/5, quad
      c_2=(-3x+2z)/5, quad
      c_3=(-8x+5y+2z)/5
    $
    Por tanto $S$ genera $RR^3$
  ][
    $S={(1,0,0),(0,1,0),(0,0,1),(1,1,1)}$
    $
    bold(x) &= c_1(1,0,0) + c_2(0,1,0) + c_3(0,0,1) + c_4(1,1,1) \
    bold(x) &= (c_1,0,0) + (0,c_2,0) + (0,0,c_3) + (c_4,c_4,c_4) \
    (x,y,z) &= (c_1+c_4,c_2+c_4,c_3+c_4)
    $
    Montando el sistema
    $
    cases(
      c_1 &+c_4 &=x,
      c_2 &+c_4 &=y,
      c_3 &+c_4 &=z,
    ) --> cases(
      c_1 &=x -c_4,
      c_2 &=y -c_4,
      c_3 &=z -c_4,
    )
    $
    Se puede tomar $c_4$ como una variable libre en $RR$. 
    - si $c_4=0$, el sistema tiene solución
      $ c_1=x, quad c_2=y, quad c_3=z $
    - si $c_4=k in RR$, el sistema tiene solución
      $ c_1=x-k, quad c_2=y-k, quad c_3=z-k $
    Así el sistema siempre tiene solución.\
    Por tanto $S$ genera $RR^3$
  ]
]

#exercise(title: "Ejercicio 6.3 - 15")[
  ¿Para que valores de $k$ son los vectores $(-1,0,-1),(2,1,2)$ y $(1,1,k)$ en $R^3$ linealmente dependientes?
][
  _Solución:_
  Verificando dependencia lineal. Sean $c_1,c_2,c_3 in RR$
  $
  bold(0) &= c_1(-1,0,-1) + c_2(2,1,2) + c_3(1,1,k) \
  bold(0) &= (-c_1,0,-c_1) + (2c_2,c_2,2c_2) + (c_3,c_3,k c_3) \
  (0,0,0) &= (-c_1+2c_2+c_3, c_2+c_3, -c_1+2c_2+k c_3)
  $
  Montando el sistema
  $
  cases(
    -c_1 +&2c_2 &+c_3   &= 0,
         &c_2   &+c_3   &= 0,
    -c_1 +&2c_2 &+k c_3 &= 0,
  )
  $
  Resolviendo el sistema
  #{
    set math.mat(augment: 3)
    $
    mat(
      -1,2,1,0;
      0,1,1,0;
      -1,2,k,0;
    ) 
    stretch(->)^(-f_1) mat(
      1,-2,-1,0;
      0,1,1,0;
      -1,2,k,0;
    )
    stretch(->)^(f_3+f_1) mat(
      1,-2,-1,0;
      0,1,1,0;
      0,0,k-1,0;
    )
    stretch(->)^(f_1+2f_2) mat(
      1,0,1,0;
      0,1,1,0;
      0,0,k-1,0;
    )
    $
  }
  Volviendo a montar el sistema
  $
  cases(
    c_1 +c_3 &=0 --> c_1=-c_3,
    c_2 +c_3 &=0 --> c_2=-c_3,
    (k-1)c_3 &=0
  ) 
  $
  Para que el sistema tenga una solución no trivial, necesario que $c_3!=0$, entonces $k-1=0$, \
  Por tanto los vectores son linealmente dependientes si $k=1$
]

#exercise(title: "Ejercicio 6.4 - 16")[
  Considere el siguiente subconjunto del espacio vectorial de todas las funciones con valores reales
  $ S={cos^2(t),sin^2(t),cos(2t)} $
  Determine una base para el subespacio $W=op("gen") S$. ¿Cuál es $dim W$?
][
  _Solución:_
]

#exercise(title: "Ejercicio 6.4 - 17")[
  #quote(block: true)[
    _En los ejercicios 17 y 18, determine una base para los subespacios dados de 
    $R^3$ y de $R^4$_
    + Todos los vectores de la forma $(a,b,c)$, donde $b=a+c$
    + Todos los vectores de la forma $(a,b,c)$, donde $b=a$
    + Todos los vectores de la forma $(a,b,c)$, donde $2a+b-c=0$
  ]
][
  _Solución:_
]

#bibliography("algebra-lineal.bib", style: "american-physics-society")