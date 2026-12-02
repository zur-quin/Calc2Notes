// chapter_5.typ

#import "./../../template_notes.typ": *
#show: template


// set up heading numbering
#set heading(numbering: "1.")
#counter(heading).update(9)
#context {
  //if individual pdfs
  if target() == "paged" and sys.inputs.at("individualchs", default: "false") == "true" {
    [ #set document(title: "Section 10.3b")
      = Parametric Equations and Polar Coordinates
      #counter(heading).update(10)
      #counter(heading).step(level: 2)
      #counter(heading).step(level: 2)
      == Polar Coordinates
    ]
  } else if (
    sys.inputs.at("html-frames", default: "false") == "true"
      and sys.inputs.at("individualchs", default: "false") == "true"
  ) {
    [ // if single html still print the stuff
      = Parametric Equations and Polar Coordinates
      #counter(heading).update(10)
      #counter(heading).step(level: 2)
      #counter(heading).step(level: 2)
      == Polar Coordinates
    ]
  } else {
    // main html
    [
      #counter(heading).update(10)
      #counter(heading).step(level: 2)
      #counter(heading).step(level: 2)
      #counter(heading).step(level: 2)
    ]
  }
}
// #counter(heading).step(level: 3)
// #counter(heading).step(level: 3)

// any functions and templating you want for just this chapter can go here

#emph-block[
  10.3 Learning Objectives
  - Understand the connection between polar and Cartesian coordinates
  - Plot polar coordinates
  - Convert between polar and Cartesian coordinates
  - Graph polar equations
  - Determine tangent lines of polar equations
]

#example[
  Graph the polar equation#auto-alt($r=2cos(theta)$).
]
#my-solution-block[
  Starting the only way we know how, we will plug in poins and plot them.
  #grid(
    columns: (auto, auto),
    align: center + horizon,
    column-gutter: 5em,
    table(
      columns: (auto, auto),
      align: center + horizon,
      table.header([#auto-alt($theta$)], [#auto-alt($r$)]),
      auto-alt($0$), auto-alt($2$),
      auto-alt($pi/6$), auto-alt($sqrt(3)$),
      auto-alt($pi/4$), auto-alt($sqrt(2)$),
      auto-alt($pi/3$), auto-alt($1$),
      auto-alt($pi/2$), auto-alt($0$),
      auto-alt($2pi/3$), auto-alt($-1$),
      auto-alt($3pi/4$), auto-alt($-sqrt(2)$),
      auto-alt($5pi/6$), auto-alt($-sqrt(3)$),
      auto-alt($pi$), auto-alt($-2$),
    ),
    figure(image(
      "figures/10_3polar2cos.svg",
      alt: "polar plot of r = 2 cosine theta, it is a circle wiht radius 1 centered at the cartesian coordinate (1,0)",
    )),
  )
]

If we want, we can convert#auto-alt($x=r cos(theta)$) back into a Cartesian equation using#auto-alt($cos(theta)=x/r$). Then,
#auto-alt(
  $
                             r & = 2cos(theta) \
                             r & = 2(x/r) \
                           r^2 & = 2x \
                     x^2 + y^2 & = 2x \
                x^2 - 2x + y^2 & = 0 \
    arrow.double (x-1)^2 + y^2 & = 1 " by completing the square "
  $,
)
This is also the circle shifted right 1 with radius 1!

#example[
  Graph#auto-alt($r=1+sin(theta)$)
]
#my-solution-block[
  We can use a table again, or just a sketch of#auto-alt($sin(theta)$) without polar coordinates and use that to plot points in the polar axis. If you prefer to do the same as before and plot points, that is okay too!
  #grid(
    columns: (auto, auto, auto),
    align: center + horizon,
    column-gutter: 1em,
    figure(image("figures/10_3cartcardioid.svg", alt: "cartesian plot of y = 1 plus sine of x.")),
    auto-alt($arrow.long$),
    figure(image(
      "figures/10_3polarcardioid.svg",
      alt: "polar plot of r = 2 cosine theta, it is a circle wiht radius 1 centered at the cartesian coordinate (1,0)",
    )),
  )
]
#note-block[
  This shape is called a *cardioid*, because it is heart-shaped.
]

#example[
  Graph#auto-alt($r=cos(2theta)$).
]
#my-solution-block[
  #grid(
    columns: (auto, auto, auto),
    align: center + horizon,
    column-gutter: 1em,
    figure(image("figures/10_3cartquatrifolium.svg", alt: "cartesian plot of y equals cosine of 2 x")),
    auto-alt($arrow.long$),
    figure(image(
      "figures/10_3polarquatrifolium.svg",
      alt: "polar plot of r = cosine 2 theta, it is a 4 leaf clover shape.",
    )),
  )
]

#note-block[
  This shape is called a quatrifolium (4 leaf rose).
]

Suppose#auto-alt($r=cos(a theta)$), where#auto-alt($a>0$) is an integer. How many leaves will the graph have?

- If#auto-alt($a$) is even, then#auto-alt($r=cos(a theta)$) has#auto-alt($2a$) leaves/petals.
- If#auto-alt($a$) is odd, then#auto-alt($r=cos(a theta)$) has#auto-alt($a$) leaves/petals. However, each petal is traversed _twice_ as#auto-alt($theta$) goes from 0 to#auto-alt($2pi$).


=== Calculus on polar curves
We can find the equation of tangent lines to these curves as well, and just like with parameterize curves our idea of the derivative is altered by the change in coordinates.

#definition[Slope of Tangent Lines to Polar Curves][
  To find a tangent line (in Cartesian coordinates) to a polar curve#auto-alt($r=f(theta)$), where we regard#auto-alt($theta$) as a parameter and we have parametric equations
  #auto-alt($ x=r cos(theta) = f(theta) cos(theta) " and " y = r sin(theta) = f(theta) sin(theta) $) then,#auto-alt($ dv(y, x) = ((display(dv(y, theta))))/((display(dv(x, theta)))) = (r cos(theta) + display(dv(r, theta)) sin(theta))/(-r sin(theta) + display(dv(r, theta)) cos(theta)) $)
]
#example[
  Find the slope of the tangent line to the polar curve#auto-alt($r=2-sin(theta)$) at the point specified by#auto-alt($theta=pi/3$).
]
#my-solution-block[
  We just use the formula above, we will need#auto-alt($dv(r, theta) = dv(, theta)(2-sin(theta))= -cos(theta)$).

  So,
  #auto-alt(
    $
      dv(y, x) & = (r cos(theta) + dv(r, theta) sin(theta))/(-r sin(theta) + dv(r, theta) cos(theta)) \
               & = (r cos(theta) + (-cos(theta)) sin(theta))/(-r sin(theta) + (-cos(theta)) cos(theta))
    $,
  )
  The#auto-alt($r$) value of the point is#auto-alt($r(pi/3)=2-sin(pi/3)= 2=sqrt(3)/2 = (4-sqrt(3))/2$). Then pluggin in the point we get
  #auto-alt(
    $
      lr(dv(y, x)|)_(theta=pi/3) & = (((4-sqrt(3))/2) cos(pi/3) + (-cos(pi/3)) sin(pi/3))/(-((4-sqrt(3))/2) sin(pi/3) + (-cos(pi/3)) cos(pi/3)) \
      & = (2-sqrt(3))/(1-2sqrt(3))
    $,
  )
]

#emph-block[
  10.3b Section Summary:
  - We graphed polar equations on the polar axis. We also found the slope of a tangent line to polar curves using our slope of parameterized curves.

]

