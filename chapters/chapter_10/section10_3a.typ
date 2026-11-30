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
The first part of this section will take a break from calculus to go over polar coordinate system. In the later half of section 10.3 we will do calculus on polar equations.

To represent a location on a plane we can use the Cartesian coordinate system. The Cartesian coordinate system gives a point $(x,y)$ that represents the distance to go right/left from the origin, and then up/down from the origin. This is not the only way to uniquely describe to someone where a point is. We could also say how far away something is from the origin, and in which direction:

#definition[The Polar Coordinate System][
  + Choose a point in the plane that is called the _pole_ or origin. Label it #mathcalO.
  + Draw a ray starting at #mathcalO called the _polar axis_. This axis is usually drawn horizontally and lines up with the positive #xaxis.
  + Coordinates of points $P$ are of the form $(r,theta)$, where
    - $r$ represents the _distance_ from #mathcalO to the point $P$.
    - $r=0$ is a point on the pole #mathcalO.
    - $r<0$ will lie on the same line $overline(#mathcalO P)$, but in the opposite direction from $P$. ($180degree$ (or $pi$ radians) added to $theta$)
      - $theta$ represents the _angle_ between the polar axis and the line $overline(#mathcalO P)$. (Think angles on the unit circle)
        - $theta>0$ is an angle measured in the counterclockwise (or anticlockwise) direction (ccw) from the polar axis.
        - $theta<0$ is an angle measured in the clockwise direction (cw) from the polar axis.
  #figure(image(
    "figures/10_3polaraxis.svg",
    alt: "polar axis with point P in quadrant 2. the radius and angle are marked.",
  ))
]


#example[
  Plot and label the points whose polar coordinates are given.
  #set list(spacing: 1.5em)
  - $display(P_1(1,(4pi)/3))$
  - $display(P_2(-1,(4pi)/3))$
  - $display(P_3(2,3))$
  - $display(P_4(0.5,-pi/4))$
  #figure(image("figures/10_3polaraxisBLANK.svg", alt: "a blank polar axis"))
]
#my-solution-block[
  #figure(image("figures/10_3polarplotpoints.svg", alt: "a polar axis with 4 points plotted"))
]

If we consider the polar axis to line up with the positive $x$ axis in the Cartesian plane, then we can think about how to describe the location of the point with either polar _or_ Cartesian coordinates. We can also use this to translate back and forth between the 2 coordinate systems.
#figure(image(
  "figures/10_3polarconvert.svg",
  alt: "generic polar coordinate drawn on a polar axis with a Cartesian axis on top.",
))

#theorem[Converting from polar to Cartesian coordinates][
  Given a point $P$ in polar coordinates $(r, theta)$, we can convert these to Cartesian coordinates by using $ x = r cos(theta), "    " y = r sin(theta) $
]
We know this from our usual unit-circle understanding of points, we have a triangle like the one below each time.

#figure(image("figures/triangle.svg", alt: "a right triangle with x,y,theta, and r labeled."))

Recall, $x/r=cos(theta)$ and $y/r=sin(theta)$

#example[
  Convert the following polar coordinates to Cartesian coordinates.
  + $(2,(2pi)/3)$
  + $(2,pi/4)$
  + $(-1,pi/6)$
  + $(4,pi)$
]
#my-solution-block[
  + $(2,(2pi)/3)$
  + $(2,pi/4)$
  + $(-1,pi/6)$
  + $(4,pi)$
]

#theorem[Converting from Cartesian to Polar Coordinates][
  Given Cartesian coordinates $(x,y)$, we can convert these to polar coordinates by using
  $ r^2 = x^2 + y^2,"    " tan(theta)=y/x $
  Being careful to use the "correct" inverse of $r^2$ or $tan(theta)$.
]
#warning-block[
  This does not give us $r$ and $theta$, but $r^2$ and $tan(theta)$. The inverse of $r^2$ only gives positive values, but $r$ could be negative! Similarly, $arctan$ has range $(-pi/2,pi/2)$, if the angle we need is outside this range we have to add $pi$ to find the correct angle. A sketch will help you with these!
]

#emph-block[
  10.3 Section Summary:
]

