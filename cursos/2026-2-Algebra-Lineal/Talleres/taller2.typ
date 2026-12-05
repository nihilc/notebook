#import "@preview/showybox:2.0.4": *

#let props = (
  title: "Taller 2",
  authors: (
    (name: "Christian Mauricio Cardenas Baron", id: "20251167009"),
    (name: "Federico Martinez Hernandez", id: "20251167001"),
  ),
  professor: "Yudy Marcela Bolaños Rivera",
  class: "Algebra Lineal",
  date: datetime(year: 2026, month: 09, day: 03),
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
#set enum(numbering: "(i)")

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


= Taller
Desarrollar los siguientes ejercicios del libro de Kolman@kolman2013álgebra
- Ejercicio 1.2: 3
- Ejercicio 1.3: 13, 24, 41. Ej. Teóricos: 4
- Ejercicio 1.4: 9. Ej. Teóricos: 15, 18
- Ejercicio 1.5: 2, 25. Ej. Teóricos: 5
- Ejercicio 1.6: 16, 18. Ej.Teóricos: 11

= Desarrollo

#exercise(title: "Ejercicio 1.2 - 3")[
  Si
  $ mat(a+2b, c+d; c-d, a-b) = mat(4, 6; 10, 2) $
  Determine $a,b,c,d$
][
  _Solución:_ Igualando termino a termino de la matriz podemos montar los siguientes sistemas de ecuaciones
  $
    cases(a+2b & =4, a-b & = 2) quad quad & cases(c+d =6, c-d = 10) \
  $
  Resolviendo por eliminación tenemos:
  $
    cases(
      a+2b & =4,
      2a-2b & = 4
    ) --> & 3a =8 --> #rect($ a=8/3 $) \
      --> & b=1/2(4-8/3)=2/3 --> #rect($ b=2/3 $)
  $
  $
    cases(c+d =6, c-d = 10) & --> 2c= 16 --> #rect($c=8,d=-2$)
  $
  Verificando
  $
    mat(a+2b, c+d; c-d, a-b)
    = mat(8/3+2(2/3), 8+(-2); 8-(-2), 8/3-2/3)
    = mat(12/3, 6; 10, 6/3)
    = mat(4, 6; 10, 2)
  $
]

#exercise(title: "Ejercicio 1.3 - 13")[
  Sean
  $
    A = mat(1, -1, 2; 3, 2, 4; 4, -2, 3; 2, 1, 5), quad
    B = mat(1, 0, -1, 2; 3, 3, -3, 4; 4, 2, 5, 1)
  $
  Utilice el método del ejemplo 12 para calcular las siguientes columnas de $A B$
  + La primera columna
  + La tercera columna
][
  _Solución:_ Sabemos que $op("Col")_n (A B) = A dot op("Col")_n (B)$
  + Primera Columna
    $
      op("Col")_1(A B)
      = mat(1, -1, 2; 3, 2, 4; 4, -2, 3; 2, 1, 5) mat(1; 3; 4)
      &= (1)mat(1; 3; 4; 2) + (3)mat(-1; 2; -2; 1) + (4)mat(2; 4; 3; 5)\
      &= mat(1; 3; 4; 2) + mat(-3; 6; -6; 3) + mat(8; 16; 12; 20)
      &= mat(6; 25; 10; 25)
    $
  + Tercera Columna
    $
      op("Col")_3(A B)
      = mat(1, -1, 2; 3, 2, 4; 4, -2, 3; 2, 1, 5) mat(-1; -3; 5)
      &= (-1)mat(1; 3; 4; 2) + (-3)mat(-1; 2; -2; 1) + (5)mat(2; 4; 3; 5) \
      &= mat(-1; -3; -4; -2) + mat(3; -6; 6; -3) + mat(10; 20; 15; 25)
      &= mat(12; 11; 17; 20)
    $
]

#exercise(title: "Ejercicio 1.3 - 24")[
  Escriba cada una de las siguientes matrices como un sistema lineal en forma matricial.
  + $ x mat(1; 2) + y mat(2; 5) + z mat(0; 3) = mat(1; 1) $
  + $ x mat(1; 1; 2) + y mat(2; 1; 0) + z mat(1; 2; 2) = mat(0; 0; 0) $
][
  _Solución:_
  + $ mat(1, 2, 0; 2, 5, 3)mat(x; y; z) = mat(1; 1) $
  + $ mat(1, 2, 1; 1, 1, 2; 2, 0, 2) mat(x; y; z) = mat(0; 0; 0) $
]

#exercise(title: "Ejercicio 1.3 - 41")[
  A partir de la matriz binaria $A=mat(1, 1; 0, 1,)$, determine la matriz $B$ de $2 times 2$ tal que $A B = mat(1, 0; 0, 1)$
][
  _Solución:_ Las matrices binarias tienen entradas en $ZZ_2$
  #align(center, grid(
    align: center,
    columns: 2,
    column-gutter: 3em,
    figure(
      caption: [Tabla de suma en $ZZ_2$],
      $
        mat(
          augment: #(hline: 1, vline: 1),
          delim: #none,
          align: #center,
          plus, 0, 1; 0, 0, 1; 1, 1, 0,
        )
      $,
    ),
    figure(
      caption: [Tabla de multiplicación en $ZZ_2$],
      $
        mat(
          augment: #(hline: 1, vline: 1),
          delim: #none,
          align: #center,
          dot, 0, 1; 0, 0, 0; 1, 0, 1,
        )
      $,
    ),
  ))
  Multiplicando las matrices
  $
    A B = & mat(1, 1; 0, 1) mat(b_11, b_12; b_21, b_22) & = mat(1, 0; 0, 1) \
          & mat(
              (1)b_11+(1)b_21, (1)b_12+(1)b_22;
              (0)b_11+(1)b_21, (0)b_12+(1)b_22
            )                                           & = mat(1, 0; 0, 1) \
          & mat(
              b_11+b_21, b_12+b_22;
              0 + b_21, 0 + b_22
            )                                           & = mat(1, 0; 0, 1)
  $
  De lo anterior igualando términos tenemos
  $
    cases(
      b_11+b_21 & =1 --> b_11 + 0 = 1 & --> #rect($b_11=1$),
      b_12+b_22 & =0 --> b_12 + 1 = 0 & --> #rect($b_12=1$),
      0 + b_21 & =0 --> #rect($b_21=0$),
      0 + b_22 & =1 --> #rect($b_22=1$)
    )
  $
  Por tanto la matriz $display(B=mat(1, 1; 0, 1))$
]

#exercise(title: "Ejercicio 1.3 - Teorico 4")[
  Demuestre que el producto de dos matrices diagonales es una matriz diagonal.
][
  _Demostración:_ Sean $A,B in cal(M)_(n times n)(RR)$, y sean $c_1,c_2,dots,c_n, d_1,d_2,dots,d_n in RR$. Tal que:
  $
    A=(a_(i j)), quad
    a_(i j) = cases(0 quad & "si" i != j, c_i & "si" i = j) \
    B=(b_(i j)), quad
    b_(i j) = cases(0 quad & "si" i != j, d_i & "si" i = j)
  $
  Por definición $A$ y $B$ son matrices diagonales, luego
  $ (A B)_(i j) & = sum_( k=1 )^n (a_(i k) b_(k j)) $
  Note que $a_(i k) = 0$ a menos que $k=i$ y $b_(k j) = 0$ a menos que $k=j$. Por tanto el único termino potencialmente distinto de cero ocurre cuando $k=i$ \
  Luego fijando $k=i$ la sumatoria se reduce a un solo termino
  $ (A B)_(i j) & = a_(i i) b_(i j) $
  - Si $i!=j$ como $B$ es diagonal, se tiene que $b_(i j)=0$ , luego
    $ (A B)_(i j) & = a_(i i) 0 = 0 $
  - Si $i=j$
    $ (A B)_(i j) & = a_(i i) b_(i i) = c_i d_i $
  Así tenemos que
  $
    (A B)_(i j) = cases(0 &"si" i!=j, c_i d_i quad&"si" i=j)
  $
  Por tanto $A B$ también es una matriz diagonal
  #qed
]

#{
  let A = $mat(2, 1, -2; 3, 2, 5)$
  let B = $mat(2, -1; 3, 4; 1, -2)$
  let C = $mat(2, 1, 3; -1, 2, 4; 3, 1, 0)$
  let D = $mat(2, -1; -3, 2)$
  let E = $mat(1, 1, 2; 2, -1, 3; -3, 2, -1)$
  let F = $mat(1, 0; 2, -3)$
  exercise(title: "Ejercicio 1.4 - 9")[
    Sean
    $
      A=#A, quad B=#B, quad C=#C, \
      D=#D, quad E=#E, quad F=#F
    $
    De ser posible, calcule
    + $(3C - 2E)^T B$
    + $A^T (D+F)$
    + $B^T C + A$
    + $(2E)A^T$
    + $(B^T + A)C$
  ][
    _Solución:_
    #enum[
      #show math.equation.where(block: true): set block(breakable: true)
      $
        (3C - 2E)^T B &= ( 3#C - 2#E )^T #B \
        &= ( mat(6, 3, 9; -3, 6, 12; 9, 3, 0) - mat(2, 2, 4; 4, -2, 6; -6, 4, -2) )^T #B \
        &= mat(4, 1, 5; -7, 8, 6; 15, -1, 2)^T #B \
        &= mat(4, -7, 15; 1, 8, -1; 5, 6, 2) #B \
        &= mat(
          (4)(2)+(-7)(3)+(15)(1), (4)(-1)+(-7)(4)+(15)(-2);
          (1)(2)+(8)(3)+(-1)(1), (1)(-1)+(8)(4)+(-1)(-2);
          (5)(2)+(6)(3)+(2)(1), (5)(-1)+(6)(4)+(2)(-2);
        ) \
        &= mat(
          8-21+15, -4-28-30;
          2+24-1, -1+32+2;
          10+18+2, -5+24-4;
        ) \
        &= mat(
          2, -62;
          25, 33;
          30, 15;
        ) \
      $
    ][
      $
        A^T (D+F) & = #A^T (#D + #F) \
                  & = mat(2, 3; 1, 2; -2, 5) mat(3, -1; -1, -1) \
                  & = mat(
                      (2)(3)+(3)(-1), (2)(-1)+(3)(-1);
                      (1)(3)+(2)(-1), (1)(-1)+(2)(-1);
                      (-2)(3)+(5)(-1), (-2)(-1)+(5)(-1);
                    ) \
                  & = mat(
                      6-3, -2-3;
                      3-2, -1-2;
                      -6-5, 2-5;
                    ) \
                  & = mat(3, -5; 1, -3; -11, -3;) \
      $
    ][
      $
        B^T C + A & = #B^T #C + #A \
                  & = mat(2, 3, 1; -1, 4, -2) #C + #A \
      $
      Sea $P=B^T C$
      $
        P & = mat(2, 3, 1; -1, 4, -2) #C \
          & = mat(
              (2)(2) + (3)(-1) + (1)(3),
              (2)(1) + (3)(2) + (1)(1),
              (2)(3) + (3)(4) + (1)(0);
              (-1)(2) + (4)(-1) + (-2)(3),
              (-1)(1) + (4)(2) + (-2)(1),
              (-1)(3) + (4)(4) + (-2)(0)
            ) \
          & = mat(
              4 -3 + 3,
              2 + 6 + 1,
              6 + 12 + 0;
              -2 -4 -6,
              -1 +8 -2,
              -3 +16 + 0
            ) \
          & = mat(4, 9, 18; -12, 5, 13) \
      $
      Luego
      $
        B^T C + A = P + A
        = mat(4, 9, 18; -12, 5, 13) + #A
        = mat(6, 10, 16; -9, 7, 18)
      $
    ][
      $
        (2E)A^T & = (2#E) #A^T \
                & = mat(2, 2, 4; 4, -2, 6; -6, 4, -2) mat(2, 3; 1, 2; -2, 5) \
                & = mat(
                    (2)(2) + (2)(1) + (4)(-2),
                    (2)(3) + (2)(2) + (4)(5);
                    (4)(2) + (-2)(1) + (6)(-2),
                    (4)(3) + (-2)(2) + (6)(5);
                    (-6)(2) + (4)(1) + (-2)(-2),
                    (-6)(3) + (4)(2) + (-2)(5)
                  ) \
                & = mat(
                    4 + 2 - 8,
                    6 + 4 + 20;
                    8 - 2 - 12,
                    12 - 4 + 30;
                    -12 + 4 + 4,
                    -18 + 8 - 10
                  ) \
                & = mat(
                    -2, 30;
                    -6, 38;
                    -4, -20
                  ) \
      $
    ][
      $
        & (B^T + A)C \
        & = (#B^T + #A) #C \
        & = (mat(2, 3, 1; -1, 4, -2) + #A) #C \
        & = mat(4, 4, -1; 2, 6, 3) #C \
        & = mat(
            (4)(2) + (4)(-1) + (-1)(3),
            (4)(1) + (4)(2) + (-1)(1),
            (4)(3) + (4)(4) + (-1)(0);
            (2)(2) + (6)(-1) + (3)(3),
            (2)(1) + (6)(2) + (3)(1),
            (2)(3) + (6)(4) + (3)(0)
          ) \
        & = mat(
            8 -4 -3,
            4 +8 -1,
            12 +16 +0;
            4 -6 +9,
            2 +12 +3,
            6 +24 +0
          ) \
        & = mat(
            1, 11, 28;
            7, 17, 30
          )
      $
    ]
  ]
}

#exercise(title: "Ejercicio 1.4 - Teorico 15")[
  Demuestre que $(A-B)^T = A^T - B^T$
][
  _Demostración:_ Sean $A,B in cal(M)_(n times m)(RR)$ tal que $A=(a_(i j ))$ y $B=(a_(i j))$. \
  Sea también $C=A-B=(c_(i j))$ con $c_(i j) = a_(i j) - b_(i j)$. Luego
  $
    (A-B)^T &= ((a_(i j)) - (b_(i j)))^T = ((a_(i j) - b_(i j)))^T = (c_(i j))^T\
    & = (c_(j i)) = (a_(j i) - b_(j i)) = (a_(j i)) - (b_(j i)) = (a_(i j))^T - (b_(i j))^T = A^T - B^T
  $
  #place(bottom + right, sym.qed)
]

#exercise(title: "Ejercicio 1.4 - Teorico 18")[
  Demuestre que si $A$ es simétrica, entonces $A^T$ es simétrica.
][
  _Demostración:_ Por definición una matriz $M$ es simétrica si $M=M^T$.  \
  Sea $A$ una matriz simétrica, luego $A=A^T$ \
  Verificando si  $A^T$ es simétrica $(A^T)^T = A$ por propiedad de transpuesta \
  Pero $A=A^T$, luego $(A^T)^T=A^T$
  #qed
]

#exercise(title: "Ejercicio 1.5 - 2")[
  Determine si la matriz dada está en la forma escalonada reducida por filas, en la forma escalonada por filas o en ninguna de las dos.
  $
    A=
    mat(
      0, 1, 0, 0, 5;
      0, 0, 1, 0, -4;
      0, 0, 0, -1, 3
    )
  $
][
  _Solución:_ No esta en forma escalonada reducida ya que el primer elemento distinto de cero de la fila $3$ es $-1$
]

#exercise(title: "Ejercicio 1.5 - 25")[
  Determine todos los valores de $a$ para los que el sistema lineal resultante
  + No tenga solución.
  + Tenga una solución única.
  + Tenga una infinidad de soluciones.
  $
    cases(
      x & +y & +z & = 2,
      x & +2y & +z & = 3,
      x & +y & +(a^2 -5)z & = a
    )
  $
][
  _Solución:_ Expresamos el sistema en su forma matricial aumentada, y lo reducimos a forma escalonada
  $
    mat(
      augment: #3,
      1, 1, 1, 2;
      1, 2, 1, 3;
      1, 1, a^2-5, a
    ) stretch(->)^(f_2 : f_2-f_1)_(f_3: f_3-f_1)
    mat(
      augment: #3,
      1, 1, 1, 2;
      0, 1, 0, 1;
      0, 0, a^2-6, a-2
    ) stretch(->)^(f_1 : f_1-f_2)
    mat(
      augment: #3,
      1, 0, 1, 1;
      0, 1, 0, 1;
      0, 0, a^2-6, a-2
    )
  $
  De aquí tenemos un sistema lineal equivalente
  $
    cases(
      x+z=1,
      y=1,
      (a^2-6)z=a-2
    )
  $
  #enum[
    *Sin Solución:* Si $a^2-6=0$ se generaría una inconsistencia ya que al remplazar en el sistema
    $
      (a^2-6)z & = a - 2 \
            0z & = plus.minus sqrt(6) -2 \
             2 & = plus.minus sqrt(6)
    $
    Por tanto sistema no tiene solución cuando $a=plus.minus sqrt(6)$
  ][
    *Solución Única:* Despejando $z$
    $
      (a^2-6)z & = (a-2) \
             z & =(a-2)/(a^2-6)
    $
    Luego remplazando $z$ en la primera ecuación
    $ x=1-(a-2)/(a^2-6) $
    Por tanto siempre que $a!=plus.minus sqrt(6)$ se puede obtener una única solución para el sistema de la forma
    $ (x,y,z) = (1-(a-2)/(a^2-6) , 1, (a-2)/(a^2-6)) $
  ][
    *Soluciones Infinitas:* Volviendo a expresar el sistema original en forma matricial encontramos el siguieten sistema equivalente
    $
      mat(
        augment: #3,
        1, 1, 1, 2;
        1, 2, 1, 3;
        1, 1, a^2-5, a
      )
      stretch(->)^(f_2 : f_2-f_1)
      mat(
        augment: #3,
        1, 1, 1, 2;
        0, 1, 0, 1;
        1, 1, a^2-5, a
      )
      stretch(->)^(f_1 : f_1-f_2)_(f_3: f_3-f_2)
      mat(
        augment: #3,
        1, 0, 1, 1;
        0, 1, 0, 1;
        1, 0, a^2-5, a-1
      )\
    $
    Para que el sistema tuviera infinitas soluciones deben existir dos ecuaciones equivalentes en el sistema, por tanto se necesitaría que
    $
                    a^2-5=1 & quad & and & quad & a-1 & =1 \
      a =plus.minus sqrt(6) &      & and &      & a=2
    $
    Lo cual es imposible, por tanto no hay forma que el sistema tenga infinitas soluciones.
  ]
]

#exercise(title: "Ejercicio 1.5 - Teorico 5")[
  Sea
  $
    A= mat(a, b; c, d)
  $
  Demuestre que $A$ es equivalente por filas a $I_2$ si y solo si $a d - b c != 0$
][
  _Demostración:_
  #ifonlyif[
    Suponga que $a d-b c=0$, luego $a d = b c$
    #list[
      Si $a d = b c = 0$
      #list[
        Si $a = d = b = c = 0$
        $ A = mat(0, 0; 0, 0) $
      ][
        Si $a=0 and d=0 ==> b=0 or c=0$
        $ A = mat(0, 0; c, 0) quad or quad A=mat(0, b; 0, 0) $
      ][
        Si $a=0 and d!=0 ==> b=0 or c=0$
        $ A=mat(0, 0; c, d) quad or quad A=mat(0, b; 0, d) $
      ]
      Análogamente se consideran los casos
      - $b=0 and c=0 ==> a=0 or d=0$
      - $a!=0 and d=0 ==> b=0 or c=0$
      - $b=0 and c!=0 ==> a=0 or d=0$
      - $b!=0 and c=0 ==> a=0 or d=0$
    ][
      Si $a d = b c != 0 ==> a,b,c,d != 0$
      $
        A=mat(a, b; c, d) stretch(->)^(c f_1)_(a f_2)
        mat(a c, b c; a c, a d) =
        mat(a c, b c; a c, b c) stretch(->)^(f_1: f_1-f_2)
        mat(0, 0; a c, b c)
      $
    ]
    Se puede observar que en todos estos casos una columna o fila es nula. \
    Por tanto si $a d-b c=0$, entonces $A$ no es reducible a $I_2$ \
    Luego por reciproco $A$ es reducible a $I_2$ si $a d - b c != 0$
  ][
    Por hipótesis $a d - b c != 0$
    #list[
      Si $a!=0$
      $
        A =
        mat(a, b; c, d) stretch(->)_(f_2: f_2 - c/a f_1)
        mat(a, b; 0, (a d - b c)/a) stretch(->)_(a/(a d - b c) f_2)
        mat(a, b; 0, 1) stretch(->)^(f_1: f_1 - b f_2)
        mat(a, 0; 0, 1) stretch(->)^(1/a f_1)
        mat(1, 0; 0, 1) = I_2
      $
    ][
      Si $a=0$, luego $-b c != 0$, entonces $b != 0$ y $c != 0$
      $
        A= mat(0, b; c, d) stretch(->)^(f_1<->f_2)
        mat(c, d; 0, b) stretch(->)^(1/c f_1)_(1/b f_2)
        mat(1, d/c; 0, 1) stretch(->)^(f_1: f_1-d/c f_2)
        mat(1, 0; 0, 1) = I_2
      $
    ]
    En ambos casos es posible obtener la matriz $I_2$. \
    Por tanto si $a d-b c=0$ entonces $A$ es reducible a $I_2$
  ]
  #qed
]

#exercise(title: "Ejercicio 1.6 - 16")[
  Determine todos los valores de $a$ para los que la inversa de
  $
    A = mat(1, 1, 0; 1, 0, 0; 1, 2, a)
  $
  existe. ¿Cual es el valor dentro $A^(-1)$?
][
  _Solución_ Usando la matriz aumentada $(A|I_3)$ y aplicando Gauss-Jordan
  #{
    set math.mat(augment: 3)
    $
      & mat(
          1, 1, 0, 1, 0, 0;
          1, 0, 0, 0, 1, 0;
          1, 2, a, 0, 0, 1;
        )
        stretch(->)^(f_2: f_2-f_1)_(f_3:f_3-f_1)
        mat(
          1, 1, 0, 1, 0, 0;
          0, -1, 0, -1, 1, 0;
          0, 1, a, -1, 0, 1;
        ) \
      & stretch(->)^(f_2: -f_2)
        mat(
          1, 1, 0, 1, 0, 0;
          0, 1, 0, 1, -1, 0;
          0, 1, a, -1, 0, 1;
        )
        stretch(->)^(f_1: f_1-f_2)_(f_3: f_3-f_2)
        mat(
          1, 0, 0, 0, 1, 0;
          0, 1, 0, 1, -1, 0;
          0, 0, a, -2, 1, 1;
        )
    $
  }
  Note que $A^(-1)$ existe solamente cuando $a!=0$, luego
  $ A^(-1) = mat(0, 1, 0; 1, -1, 0; -2/a, 1/a, 1/a) $
]

#exercise(title: "Ejercicio 1.6 - 18")[
  Suponga que $A = mat(1, 3; 2, 7)$
  + Determine $A^(-1)$
  + Determine $(A^T)^(-1)$
  + ¿Como se relacionan $(A^T)^(-1)$ y $A^(-1)$?
][
  _Solución:_
  #enum(spacing: 1em)[
    Usando la matriz aumentada $(A | I_2)$ y aplicando Gauss-Jordan
    #{
      set math.mat(augment: 2)
      $
        mat(
          1, 3, 1, 0;
          2, 7, 0, 1;
        ) stretch(->)^(f_2: f_2-2f_1)
        mat(
          1, 3, 1, 0;
          0, 1, -2, 1;
        ) stretch(->)^(f_1: f_1-3f_2)
        mat(
          1, 0, 5, -3;
          0, 1, -2, 1;
        )
      $
    }
    Luego $display(A^(-1) = mat(-5, -3; -2, 1))$
  ][
    Usando la matriz aumentada $(A^T | I_2)$ y aplicando Gauss-Jordan
    #{
      set math.mat(augment: 2)
      $
        mat(
          1, 2, 1, 0;
          3, 7, 0, 1;
        ) stretch(->)^(f_2: f_2-3f_1)
        mat(
          1, 2, 1, 0;
          0, 1, -3, 1;
        ) stretch(->)^(f_1: f_1-2f_2)
        mat(
          1, 0, 5, -2;
          0, 1, -3, 1;
        )
      $
    }
    Luego $display((A^T)^(-1) = mat(-5, -2; -3, 1))$
  ][
    Observe que $(A^T)^(-1) = (A^(-1))^T$
  ]
]

#exercise(title: "Ejercicio 1.6 - Teorico 11")[
  Haga una lista de todas las posibles matrices binarias de $2 times 2$ y determine cuáles son no singulares. (Vea el ejercicio Teórico 13 de la sección 1.2)
][
  #set enum(numbering: "(1)", spacing: 1.25em)
  _Solución:_
  #{
    let M = (
      "1": $mat(0, 0; 0, 0)$,
      "2": $mat(0, 0; 0, 1)$,
      "3": $mat(0, 0; 1, 0)$,
      "4": $mat(0, 0; 1, 1)$,
      "5": $mat(0, 1; 0, 0)$,
      "6": $mat(0, 1; 0, 1)$,
      "7": $mat(0, 1; 1, 0)$,
      "8": $mat(0, 1; 1, 1)$,
      "9": $mat(1, 0; 0, 0)$,
      "10": $mat(1, 0; 0, 1)$,
      "11": $mat(1, 0; 1, 0)$,
      "12": $mat(1, 0; 1, 1)$,
      "13": $mat(1, 1; 0, 0)$,
      "14": $mat(1, 1; 0, 1)$,
      "15": $mat(1, 1; 1, 0)$,
      "16": $mat(1, 1; 1, 1)$,
    )
    show math.equation: set block(breakable: true)
    $
      #for n in range(1, 5) { $&M_#n &= #M.at(str(n)) quad$ } \
      #for n in range(5, 9) { $&M_#n &= #M.at(str(n)) quad$ } \
      #for n in range(9, 13) { $&M_#n &= #M.at(str(n)) quad$ } \
      #for n in range(13, 17) { $&M_#n &= #M.at(str(n)) quad$ } \
    $
    [
      *Singulares:* Note que ninguna de las siguientes matrices $M_i$ se puede reducir a $I_2$, luego es imposible hallar su inversa utilizando la matriz ampliada $(M_i | I_2)$
      - La Matriz $M_1$ es nula.
      - Las Matrices $M_2, M_3, M_4, M_5, M_9, M_13$ tienen una fila nula.
      - Las Matrices $M_6, M_11, M_16$ tienen ambas filas iguales.
    ]
    [
      *No Singulares:* $M_7, M_8, M_10, M_12, M_15$:
      #set math.mat(augment: 2)
      #let MI7 = $(M_7)^(-1) &= mat(augment: #none, 0, 1; 1, 0)$
      #let MI8 = $(M_8)^(-1) &= mat(augment: #none, 0, 1; 1, 0)$
      #let MI10 = $(M_10)^(-1) &= mat(augment: #none, 1, 0; 0, 1)$
      #let MI12 = $(M_12)^(-1) &= mat(augment: #none, 1, 0; 1, 1)$
      #let MI15 = $(M_15)^(-1) &= mat(augment: #none, 0, 1; 1, 1)$
      $
         (M_7 | I_2) & = mat(0, 1, 1, 0; 1, 0, 0, 1)
                       stretch(->)^(f_1<->f_2)
                       mat(1, 0, 0, 1; 0, 1, 1, 0)   & --> & #MI7 \
         (M_8 | I_2) & = mat(0, 1, 1, 0; 1, 1, 0, 1)
                       stretch(->)^(f_1<->f_2)
                       mat(1, 1, 0, 1; 0, 1, 1, 0)
                       stretch(->)^(f_1:f_1+f_2)
                       mat(1, 0, 1, 1; 0, 1, 1, 0)   & --> & #MI8 \
        (M_10 | I_2) & = mat(1, 0, 1, 0; 0, 1, 0, 1) & --> & #MI10 \
        (M_12 | I_2) & = mat(1, 0, 1, 0; 1, 1, 0, 1)
                       stretch(->)^(f_2:f_2+f_1)
                       mat(1, 0, 1, 0; 0, 1, 1, 1)   & --> & #MI12 \
        (M_15 | I_2) & = mat(1, 1, 1, 0; 1, 0, 0, 1;)
                       stretch(->)^(f_1<->f_2)
                       mat(1, 0, 0, 1; 1, 1, 1, 0;)
                       stretch(->)^(f_2:f_2+f_1)
                       mat(1, 0, 0, 1; 0, 1, 1, 1;)  & --> & #MI15
      $
    ]
  }
]

#bibliography("algebra-lineal.bib", style: "american-physics-society")
