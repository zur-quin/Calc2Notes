#import "./../../template_notes.typ": *
#show: template


// set up heading numbering
#set heading(numbering: "1.")
#counter(heading).update(9)
#context {
  //if individual pdfs
  if target() == "paged" and sys.inputs.at("individualchs", default: "false") == "true" {
    [ #set document(title: "Section 10.3a")
      = Parametric Equations and Polar Coordinates
      #counter(heading).step(level: 2)
      #counter(heading).step(level: 2)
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
    ]
  } else {
    // main html
    [
      #counter(heading).update(10)
      #counter(heading).step(level: 2)
      #counter(heading).step(level: 2)
    ]
  }
}
== Polar Coordinates

// any functions and templating you want for just this chapter can go here

#emph-block[
  10.3 Learning Objectives
  - Understand the connection between polar and Cartesian coordinates
  - Plot polar coordinates
  - Convert between polar and Cartesian coordinates
  - Graph polar equations
  // - Determine tangent lines of polar equations
]
// The first part of this section will take a break from calculus to go over polar coordinate system. In the later half of section 10.3 we will do calculus on polar equations.

To represent a location on a plane we can use the Cartesian coordinate system. The Cartesian coordinate system gives a point #auto-alt($(x,y)$) that represents the distance to go right/left from the origin, and then up/down from the origin. This is not the only way to uniquely describe to someone where a point is. We could also say how far away something is from the origin, and in which direction:

#definition[The Polar Coordinate System][
  + Choose a point in the plane that is called the _pole_ or origin. Label it #mathcalO.
  + Draw a ray starting at #mathcalO called the _polar axis_. This axis is usually drawn horizontally and lines up with the positive #xaxis.
  + Coordinates of points #auto-alt($P$) are of the form #auto-alt($(r,theta)$), where
    - #auto-alt($r$) represents the _distance_ from #mathcalO to the point #auto-alt($P$).
    - #auto-alt($r=0$) is a point on the pole #mathcalO.
    - #auto-alt($r<0$) will lie on the same line #inline_eq($overline(cal(O) P)$, "line between script o and p"), but in the opposite direction from #auto-alt($P$). (#auto-alt($180degree$) (or #auto-alt($pi$) radians) added to #auto-alt($theta$))
      - #auto-alt($theta$) represents the _angle_ between the polar axis and the line #inline_eq($overline(cal(O) P)$, "line between script o and p"). (Think angles on the unit circle)
        - #auto-alt($theta>0$) is an angle measured in the counterclockwise (or anticlockwise) direction (ccw) from the polar axis.
        - #auto-alt($theta<0$) is an angle measured in the clockwise direction (cw) from the polar axis.
  #figure(image(
    "figures/10_3polaraxis.svg",
    alt: "polar axis with point P in quadrant 2. the radius and angle are marked.",
  ))
]


#example[
  Plot and label the points whose polar coordinates are given.
  #set list(spacing: 1.5em)
  - #auto-alt($display(P_1(1,(4pi)/3))$)
  - #auto-alt($display(P_2(-1,(4pi)/3))$)
  - #auto-alt($display(P_3(2,3))$)
  - #auto-alt($display(P_4(0.5,-pi/4))$)
  #figure(image("figures/10_3polaraxisBLANK.svg", alt: "a blank polar axis"))
]
#my-solution-block[
  #figure(image("figures/10_3polarplotpoints.svg", alt: "a polar axis with 4 points plotted"))
]

If we consider the polar axis to line up with the positive #auto-alt($x$) axis in the Cartesian plane, then we can think about how to describe the location of the point with either polar _or_ Cartesian coordinates. We can also use this to translate back and forth between the 2 coordinate systems.
#figure(image(
  "figures/10_3polarconvert.svg",
  alt: "generic polar coordinate drawn on a polar axis with a Cartesian axis on top.",
))

#theorem[Converting from polar to Cartesian coordinates][
  Given a point #auto-alt($P$) in polar coordinates #auto-alt($(r, theta)$), we can convert these to Cartesian coordinates by using #auto-alt($ x = r cos(theta), "    " y = r sin(theta) $)
]
We know this from our usual unit-circle understanding of points, we have a triangle like the one below each time.

#figure(image("figures/triangle.svg", alt: "a right triangle with x,y,theta, and r labeled."))

Recall, #auto-alt($x/r=cos(theta)$) and #auto-alt($y/r=sin(theta)$)

#example[
  Convert the following polar coordinates to Cartesian coordinates.
  + #auto-alt($(2,(2pi)/3)$)
  + #auto-alt($(2,pi/4)$)
  + #auto-alt($(-1,pi/6)$)
  + #auto-alt($(4,pi)$)
]
#my-solution-block[
  + #auto-alt($r=2," " theta = (2pi)/3$) so #auto-alt($x=2cos((2pi)/3)$) and #auto-alt($y=2sin((2pi)/3)$) so the Cartesian coordinates for the point is #auto-alt($(1,sqrt(3))$).
  + #auto-alt($r=2," " theta = pi/4$) so #auto-alt($x=2cos(pi/4)$) and #auto-alt($y=2sin(pi/4)$) so the Cartesian point is #auto-alt($(sqrt(2),sqrt(2))$).
  + #auto-alt($r=-1," " theta = pi/6$) so #auto-alt($x=-cos(pi/6)$) and #auto-alt($y=-sin(pi/6)$) so the Cartesian point is #auto-alt($(-sqrt(3)/2,-1/2)$).
  + #auto-alt($r=4," " theta = pi$) so #auto-alt($x=4cos(pi)$) and #auto-alt($y=4sin(pi)$) so the Cartesian point is #auto-alt($(-4,0)$).
]

#theorem[Converting from Cartesian to Polar Coordinates][
  Given Cartesian coordinates #auto-alt($(x,y)$), we can convert these to polar coordinates by using
  #auto-alt($ r^2 = x^2 + y^2,"    " tan(theta)=y/x $)
  Being careful to use the "correct" inverse of #auto-alt($r^2$) or #auto-alt($tan(theta)$).
]
#warning-block[
  This does not give us #auto-alt($r$) and #auto-alt($theta$), but #auto-alt($r^2$) and #auto-alt($tan(theta)$). The inverse of #auto-alt($r^2$) only gives positive values, but #auto-alt($r$) could be negative! Similarly, #auto-alt($arctan$) has range #auto-alt($(-pi/2,pi/2)$), if the angle we need is outside this range we have to add #auto-alt($pi$) to find the correct angle. A sketch will help you with these!
]

#example[
  Convert the following Cartesian coordinates to polar coordinates:
  + #auto-alt($(1,sqrt(3))$)
  + #auto-alt($(sqrt(3),-1)$)
  + #auto-alt($(-2,0)$)
  + #auto-alt($(-1,-2)$) (calculator okay for this one)
]

#my-solution-block[
  + #auto-alt($(1,sqrt(3))$) we have #auto-alt($x=1$) and #auto-alt($y=sqrt(3)$) so #auto-alt($r^2=1^2 + (sqrt(3))^2 = 4$) so #auto-alt($r=plus.minus 2$). And #auto-alt($tan(theta) = sqrt(3)/1$) so #auto-alt($theta = (pi)/3$) or #auto-alt($theta = (4pi)/3$) etc. There are multiple correct answers possible here, so let's plot the point and pick a combination of #auto-alt($r$) and #auto-alt($theta$) that land on the same spot.
    #figure(image(
      "figures/10_3cartconvertbackex.svg",
      alt: "sketch of the cartesian point 1 comma root 3 in the cartesian plane. r and theta to find polar coordinates are sketched as well",
    ))
    We can see that #auto-alt($(r,theta)=(2,pi/3)$) AND #auto-alt($(r,theta)=(-2,(4pi)/3)$) both get us to the same point (and there are infinitely many other correct polar coordinates if we add #auto-alt($2pi$) to the angle of a correct point!). We will use #auto-alt($(2,pi/3)$) as the answer (#auto-alt($r>0$) is nicer to use when possible)

  + #auto-alt($(sqrt(3),-1)$) we have #auto-alt($x=sqrt(3)$) and #auto-alt($y=-1$), so #auto-alt($r^2 = 3+1=4$) so #auto-alt($r=plus.minus 2$) and #auto-alt($tan(theta) = (-1)/sqrt(3)$), so #auto-alt($theta = -pi/6$) or #auto-alt($theta = (5pi)/6$). Sketching (or just thinking about which quadrant the point is in) we see #auto-alt($(r,theta)=(2,-pi/6)$) is one correct point.
    #figure(image(
      "figures/10_3cartconvertbackex2.svg",
      alt: "sketch of the cartesian point root 3 comma negative 1 in the cartesian plane. r and theta to find polar coordinates are sketched as well.",
    ))

  + #auto-alt($(-2,0)$) we have #auto-alt($x=-2$) and #auto-alt($y=0$) so #auto-alt($r^2 = 4$) so #auto-alt($r=plus.minus 2$) and #auto-alt($tan(theta)=0$) so #auto-alt($theta = 0,pi,2pi,...$) sketching the point we see #auto-alt($(r,theta)=(-2,0)$) or #auto-alt($(r,theta)=(2,pi)$) both are valid polar points.
    #figure(image(
      "figures/10_3cartconvertbackex3.svg",
      alt: "sketch of the cartesian point root -2 comma 0 in the cartesian plane. r and theta to find polar coordinates are sketched as well.",
    ))

  + #auto-alt($(-1,-2)$) we have #auto-alt($x = -1$) and #auto-alt($y=-2$) so #auto-alt($r^2 = 1+4 = 5$) so #auto-alt($r = plus.minus sqrt(5)$) and #auto-alt($tan(theta)=(-2)/(-1)=2$) so #auto-alt($theta = arctan(2) approx 1.11 < pi/2 approx 1.5$). We can tell this angle is in quadrant 1 because #auto-alt($arctan$) can only give angles in quadrant 1 and 4, and it is a positive angle (it gives angles in Q4 as negative). However, the point #auto-alt($(x,y)=(-1,-2)$) is in Quadrant 3. We can just use #auto-alt($r=-5$) to get to Q3 (we could instead add #auto-alt($pi$)to #auto-alt($theta$), but that doesn't simplify nicely this time, so #auto-alt($r<0$) is actually preferable here. Both are correct though!)

  So #auto-alt($(r,theta)=(-sqrt(5),1.11)$) is the point in polar form.
]

=== Graphs of Polar Equations
Just like we could write functions in cartesian coordinates, #auto-alt($y=f(x)$), we can do something similar in polar coordinates, #auto-alt($r=f(theta)$).

#definition[
  The *graph of a plar equation* #auto-alt($r=f(theta)$) or #auto-alt($F(r,theta)=0$) is the set of all points #auto-alt($P$) that have _at leaset one_ polar representation #auto-alt($(r,theta)$) that satisfy the equation.
]

#example[
  Graph the polar equation #auto-alt($r=2$).
  #figure(image("figures/10_3polaraxisBLANK.svg", alt: "blank polar axis for solution."))
]
#my-solution-block[
  This function does not depend on tthe angle #auto-alt($theta$). No matter the angle, the distance from the origin is 3. This is a circle centered at the origin with #auto-alt($r=3$).
  #figure(image(
    "figures/10_3polarplots.svg",
    alt: "polar plot of r equals 2, a circle with radius 2 cnetered at the origin.",
  ))
]

#example[
  Graph the polar equation #auto-alt($theta=2.$)
  #figure(image("figures/10_3polaraxisBLANK.svg", alt: "blank polar axis for solution."))
]
#my-solution-block[
  Now the angle is fixed, but #auto-alt($r$) can be any real number. So we get a line cutting through the origin.
  #figure(image(
    "figures/10_3polarplotsline.svg",
    alt: "polar plot of theta equals 2, a line going through the origin at angle theta = 2 radians",
  ))
]

#example[
  Sketch the region of the plane consisting of points whose polar coordinates satisfy #auto-alt($1<r<4$), #auto-alt($pi/4<theta<pi$).
  #figure(image("figures/10_3polaraxisBLANK.svg", alt: "blank polar axis for solution."))
]
#my-solution-block[
  #figure(image(
    "figures/10_3polarplotregion.svg",
    alt: "polar plot of the region",
  ))
]

#emph-block[
  10.3 Section Summary:
  - We learned about the polar coordinate system and converted between polar and Cartesian coordinates. Then we started to plot some simple polar equations. We will continue plotting polar equations next section.
]

