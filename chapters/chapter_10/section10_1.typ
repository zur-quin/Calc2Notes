#import "./../../template_notes.typ": *
#show: template


// set up heading numbering
#set heading(numbering: "1.")
#counter(heading).update(9)
#context {
  //if individual pdfs
  if target() == "paged" and sys.inputs.at("individualchs", default: "false") == "true" {
    [ #set document(title: "Section 10.1")
    ]
  }
}
= Parametric Equations and Polar Coordinates
== Curves Defined by Parametric Equations
#emph-block[
  10.1 Learning Objectives
  - Identify parametric equations and how they differ from Cartesian equations
  - Plot parametric equations
  - Convert parametric equations to Cartesian equations
]

Recall that a function takes in inputs and then gives us an output for each input.

Consider something that records where on a map a robot is. We can think of the function that we give it the input of a time, and it returns the coordinates of where the robot is at that time. This function sketches out a curve in 2-dimensional space.

For example, suppose that the coordinates #auto-alt($x$) and #auto-alt($y$) are both functions of a third variable #auto-alt($t$), like
#auto-alt(
  $
    x=t^2-1, "    " y = t-2, "    so long as " -3 <= t <= 3.
  $,
)

What does this path look like? To start figuring this out, we can plug in values of #auto-alt($t$) and get the coordinates:
#figure(table(
  columns: (auto, auto, auto, auto),
  inset: 10pt,
  align: horizon + center,
  table.header([#auto-alt($t$)], [#auto-alt($x=t^2-1$)], [#auto-alt($y=t-2$)], [#auto-alt($(x,y)$)]),
  auto-alt($-3$), auto-alt($8$), auto-alt($-5$), auto-alt($(8,-5)$),
  auto-alt($-2$), auto-alt($3$), auto-alt($-4$), auto-alt($(3,-4)$),
  auto-alt($-1$), auto-alt($0$), auto-alt($-3$), auto-alt($(0,-3)$),
  auto-alt($0$), auto-alt($-1$), auto-alt($-2$), auto-alt($(-1,-2)$),
  auto-alt($1$), auto-alt($0$), auto-alt($-1$), auto-alt($(0,-1)$),
  auto-alt($2$), auto-alt($3$), auto-alt($0$), auto-alt($(3,0)$),
  auto-alt($3$), auto-alt($8$), auto-alt($1$), auto-alt($(8,1)$),
))

Then we can plot the points and "watch" where the robot goes.

#figure(image(
  "figures/10_1ex0.svg",
  alt: "sketch of parametric curve, a parabola facing right with arrows starting at the bottom right, heading towards the vertex, and up and to the right on the upper branch",
))

We can see the robot starts at #auto-alt($(8,-5)$) at #auto-alt($t=-3$) and travels around in a parabolic shape until it stops at #auto-alt($t=3$) when it is at the point #auto-alt($(8,1)$).

There is another way we can see what is happening, notice that if #auto-alt($y=t-2$), then #auto-alt($t=y+2$). We can plug this value for #auto-alt($t$) into the equation for #auto-alt($x$) and get #auto-alt($x=(y+2)^2-1$). This is a parabola opening to the right, with vertex #auto-alt($(-1,-2)$). The equation #auto-alt($x=(y+2)^2-1$) does not give us any information about when the robot started, where it was at the start, where it stops, and where it is at the end. By writing this function as 2 equations that both depend on #auto-alt($t$), we get a lot more information.

#definition[
  *Parametric* equations of a curve express the coordinates of the points of the curve as functions of a variable called a *parameter*.

  We often use the parameter #auto-alt($t$), and express
  #auto-alt(
    $
      x=f(t),"    " y=g(t),"    ", a <=t<=b
    $,
  )
  As #auto-alt($t$) varies, the point #auto-alt($(x,y)=(f(t),g(t))$) varies and traces out a curve #auto-alt($C$), which we call a *parametric curve*.

  The curve has *initial point* #auto-alt($(f(a),g(a))$) and *terminal point* #auto-alt($(f(b),g(b))$).
]

#example[
  Sketch and identify the curve defined by the parametric equations
  #auto-alt(
    $
      x=t^2+t,"    "y=t^2-t,"    "-2<=t<=2.
    $,
  )
]
It can be helpful to identify the _Cartesian_ equation for the parametric equations. We do this by what is called _eliminating the parameter_. However, this new equation does not give the complete information of the parametric equations. It doesn't describe how the equations traverse the parametric curve as #auto-alt($t$) changes. Moreover, sometimes it's exceptionally difficult or impossible to eliminate the parameter.

#my-solution-block[
  We can try eliminating the parameter, but we have to use some different techniques. Because there are #auto-alt($t^2$) in both equations and #auto-alt($t$) is between #auto-alt($-2$) and 2, we cannot solve for #auto-alt($t$) directly. The inverse would work for either the negative or positive values of #auto-alt($t$), but not both.

  Instead, notice that if we add
  #auto-alt(
    $
                   x+y & = t^2+t + t^2 - t \
                       & = 2t^2 \
      arrow.double t^2 & = ((x+y)/2)
    $,
  )
  and if we subtract
  #auto-alt(
    $
                   x-y & = t^2 + t - (t^2 - t) \
                       & = 2 t \
        arrow.double t & = (x-y)/2 \
      arrow.double t^2 & = ((x-y)/2)^2
    $,
  )
  So we can set these #auto-alt($t^2$) values equal to get the Cartesian equation
  #auto-alt(
    $
      ((x+y)/2) & = ((x-y)/2)^2 \
          2x+2y & = x^2 - 2x y + y^2.
    $,
  )
  _This is not something we are expected to know how to graph by hand. So in this case, eliminating the parameter did not help us identify the overall shape of the parametric curve._

  Instead we will plot points and connect the dots.
  #figure(table(
    columns: (auto, auto, auto),
    inset: 10pt,
    align: horizon + center,
    table.header([#auto-alt($t$)], [#auto-alt($x=t^2+t$)], [#auto-alt($y=t^2-t$)]),
    auto-alt($-2$), auto-alt($2$), auto-alt($6$),
    auto-alt($-1$), auto-alt($0$), auto-alt($2$),
    auto-alt($-0.5$), auto-alt($-0.25$), auto-alt($0.75$),
    auto-alt($0$), auto-alt($0$), auto-alt($0$),
    auto-alt($0.5$), auto-alt($0.75$), auto-alt($-0.25$),
    auto-alt($1$), auto-alt($2$), auto-alt($0$),
    auto-alt($2$), auto-alt($5$), auto-alt($2$),
  ))
  Notice in the table, we had a few values repeated in the #auto-alt($x$) or #auto-alt($y$) column, so we put another point between them to learn more about the behavior of the curve near these points. (This is why we check #auto-alt($t= plus.minus 0.5$))

  The curve is then
  #figure(image(
    "figures/10_1ex1.svg",
    alt: "graph of the parametric curve represented by x equals t squared plus t and y equals t squared minus t from t equals minus 2 to 2. It is parabolic but at an angle, so it is symmetric about the line y equals x",
  ))
]
#note-block[
  A complete graph of a parametric curve includes the following details:
  - the initial point and terminal point (if applicable)
  - general shape for all times between the initial and terminal points
  - arrows indicating direction to travel along the curve for _increasing_ #auto-alt($t$)
  - notes (in words) about any other relevant details we cannot see in the plot (see next examples for this)
]

#example[
  Sketch and identify the curves defined by the parametric equations in the following 2 parts. How are the curves similar and how are they different?
  + #auto-alt($x = cos(t), "    " y = sin(t), "    " 0<=t <=2 pi$)
  + #auto-alt($x = cos(4t), "    " y = sin(4t), "    " 0<=t <=2 pi$)
]
#my-solution-block[
  + #auto-alt($x = cos(t), "    " y = sin(t), "    " 0<=t <=2 pi$)

    Again, we need to use some special tools to eliminate the parameter here. Recall the Pythagorean identity #auto-alt($cos^2(t)+sin^2(t) = 1$). Then,
    #auto-alt(
      $
        (cos(t))^2 + (sin(t))^2 & = 1 \
         arrow.double x^2 + y^2 & = 1
      $,
    )
    we can now see that this is the equation of a circle with radius 1. We need to check where the start and end points are, and maybe a few points in between. For #auto-alt($t=0$) we get the initial point is #auto-alt($(1,0)$), and for #auto-alt($t=2pi$) we get the terminal point is #auto-alt($(1,0)$). We know from properties of sine and cosine that these are the only times in the interval that give us #auto-alt($(1,0)$). The graph of this parametric curve is
    #figure(image(
      "figures/10_1ex2.svg",
      alt: "the sketch of the parametric curve for x equals cosine of t and y equals sine of t for t from 0 to 2 pi.",
    ))

  + #auto-alt($x = cos(4t), "    " y = sin(4t), "    " 0<=t <=2 pi$)

    In contrast, while the Pythagorean identity holds for any angle, so the Cartesian equation is still
    #auto-alt(
      $
        (cos(4t))^2 + (sin(4t))^2 & = 1 \
           arrow.double x^2 + y^2 & = 1
      $,
    )
  there are other values of #auto-alt($t$) where we have the point #auto-alt($(1,0)$). Namely, #auto-alt($t=pi/2,pi,(3pi)/2,2pi$) all have output #auto-alt($(1,0)$).
  We can visualize this as going around the circle 4 times, and while you aren't expected to plot these this way, you can sort of think about it like this
  #figure(image(
    "figures/10_1ex2b.svg",
    alt: "a parametric curve starting at 1 comma 0 and going around the circle radius 1 4 times before stopping.",
  ))
  Note: the circle is *not* changing radius, this is just done to help visualize going around the circle 4 times.

  You would probably draw something more like the graph below for this curve, and note (_write in words_) that we go around the circle 4 times:
  #figure(
    image(
      "figures/10_1ex2balt.svg",
      alt: "a simple plot of a circle with arrows going counterclockwise and the point (1,0) is labeled with t equals 0 pi over 2, pi, 3 pi over 2, and 2 pi.",
    ),
  )

  While the _Cartesian_ equations for both of these is the same circle with radius 1, the _parametric_ equations include more information about how many times we go around the circle, and in which direction.
]

#exercise[
  What changes for the graph of #auto-alt($ x = cos(-t), "    " y = sin(-t), "    " 0<=t <=2 pi $) compared to the previous 2 parametric equations?
]

#exercise[
  (We will go over this one in class) How would we write the parametric equations for a circle of radius #auto-alt($r$), centered at #auto-alt($(h,k)$)? Where does your circle start and end, and how many times does it go around the circle? How could you adjust these options?
]

#example[
  Sketch and identify the curve defined by each of the parametric equations:
  + #auto-alt($x=t^3," " y=t$)
  + #auto-alt($x = t^(3/2)," " y=sqrt(t)$)
  + #auto-alt($x = e^(-3t)," "y=e^(-t)$)
]
#my-solution-block[
  Thinking about eliminating the parameter for these, we will see that all the Cartesian equations are the same. However, the parametric equations include a lot more information.
  + #auto-alt($x=t^3," " y=t$)

    When we eliminate the parameter we get #auto-alt($root(3, x)=t$), so the curve is #auto-alt($y=t=root(3, x)$). As #auto-alt($t$) increases (from any number to any other bigger number), both #auto-alt($x$) and #auto-alt($y$) increase, so we move up the cube-root curve from bottom left to top-right. This gives the following parametric curve.
  #figure(image("figures/10_1ex3a.svg", alt: "parametric curve for x equals t cubed and y equals t"))


  + #auto-alt($x = t^(3/2)," " y=sqrt(t)$)

    When we think about possible values of #auto-alt($t$) here, #auto-alt($y$) is only defined for #auto-alt($t>=0$). Then
    #auto-alt(
      $
                              x & = t^(3/2) \
        arrow.double root(3, x) & = sqrt(t) \
                 arrow.double y & =sqrt(t)=root(3, x)
      $,
    )
    again. This time, the smallest value of #auto-alt($t$) is 0, so we have initial point 0, and as #auto-alt($t$) increases both #auto-alt($x$) and #auto-alt($y$) still increase. This gives the following parametric curve.
  #figure(image(
    "figures/10_1ex3b.svg",
    alt: "parametric curve for x equals t to the 3 halves and y equals square root of t",
  ))
  + #auto-alt($x = e^(-3t)," "y=e^(-t)$)
  Because exponentials are always positive, #auto-alt($x,y>0$) for all #auto-alt($t$). Eliminating the parameter and we get
  #auto-alt(
    $
                            x & = e^(-3t) \
      arrow.double root(3, x) & = e^(-t) \
               arrow.double y & = e^(-t) = root(3, x)
    $,
  )
  again. This time, there is a hole at #auto-alt($(0,0)$) and as #auto-alt($t$) gets larger it approaches this point. Also, for very small #auto-alt($t$), the values of #auto-alt($x,y$) are large, so the initial point is far away from the origin. This gives the following parametric curve.
  #figure(image(
    "figures/10_1ex3c.svg",
    alt: "parametric curve for x equals e to the minus 3 t and y equals e to the negative t",
  ))

]

#example[
  Graph the parametric curve given the graphs of the parametric equations #auto-alt($x=f(t)$) and #auto-alt($y=g(t)$) given below:
  #figure(image("figures/parammultiplot.svg", alt: "2 plots for the parametric equations x and y"))
]
#my-solution-block[
  Given the graphs of the parametric equations, we have #auto-alt($-2<=t<=2$) and we can plot some points. Instead of plugging #auto-alt($t$) into 2 equations, one for #auto-alt($x$) and one for #auto-alt($y$), we just get an approximation based on the plots.

  #table(
    columns: (auto, auto, auto),
    align: horizon + center,
    table.header([*t*], [*x*], [*y*]),
    auto-alt($-2$), auto-alt($-2$), auto-alt($0$),
    auto-alt($-1$), auto-alt($2$), auto-alt($1.7$),
    auto-alt($0$), auto-alt($0$), auto-alt($2$),
    auto-alt($1$), auto-alt($-2$), auto-alt($1.7$),
    auto-alt($2$), auto-alt($2$), auto-alt($0$),
  )
  Then we can plot the points, being careful to note the order of the points, and connect them up.
  #figure(image(
    "figures/10_1ex4.svg",
    alt: "a parametric curve in the x y plane for x and y functions of t given by plots in the problem",
  ))
]



#emph-block[
  10.1 Section Summary:
  - We converted parametric equations to Cartesian equations using parameter elimination.
  - We discussed the differences in what information parametric equations tell us compared to Cartesian equations.
  - We plotted parametric equations.
]

