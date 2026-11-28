#import "./../../template_notes.typ": *
#show: template


// set up heading numbering
#set heading(numbering: "1.")
#counter(heading).update(9)
#context {
  //if individual pdfs
  if target() == "paged" and sys.inputs.at("individualchs", default: "false") == "true" {
    [ #set document(title: "Section 10.2")
      = Parametric Equations and Polar Coordinates
      #counter(heading).step(level: 2)
    ]
  } else if (
    sys.inputs.at("html-frames", default: "false") == "true"
      and sys.inputs.at("individualchs", default: "false") == "true"
  ) {
    [ // if single html still print the stuff
      = Parametric Equations and Polar Coordinates
      #counter(heading).step(level: 2)
    ]
  } else {
    // main html
    [
      #counter(heading).update(10)
      #counter(heading).step(level: 2)
    ]
  }
}
== Calculus with Parametric Curves
// any functions and templating you want for just this chapter can go here

#emph-block[
  10.2 Learning Objectives:
  - Use chain rule to find the tangent line of a curve at a point
  - Use derivatives to find concavity of a curve
  - Find the arc length of a parametric equation
]

Now that we have learned how to represent curves using parametric equations, we'd like to be able to apply techniques learned in calculus to these curves.

For example, if we have a curve, #auto-alt($C$), defined by parametric equations, #auto-alt($x=f(t)$) and #auto-alt($y=g(t)$), if we can eliminate parameters to rewrite it as #auto-alt($y=h(x)$) (we should keep in mind that #auto-alt($x$) is also a function of #auto-alt($t$)). Then #auto-alt($ y=h(x(t)). $) Taking a derivative (with respect to #auto-alt($t$)) requires chain rule, and using Leibniz notation for clarity, we get #auto-alt($ dv(y, t) = dv(y, x) dv(x, t). $) Let's take a second to discuss what each piece of this means.
#set list(spacing: 1.3em)
- #auto-alt($display(dv(y, t))$) is how fast the #auto-alt($y$) coordinate is changing with respect to #auto-alt($t$)
- #auto-alt($display(dv(y, x))$) is the slope of the tangent line of the curve #auto-alt($y=h(x)$)
- #auto-alt($display(dv(x, t))$) is how fast the #auto-alt($x$) coordinate is changing with respect to #auto-alt($t$)

In general, even when dealing with parametric equations, we are still interested in the classic slope of the tangent line of the curve. Then, solving for #auto-alt($dv(y, x)$) we can find it from #auto-alt($ dv(y, x) = ((dv(y, t)))/((dv(x, t))) $) Note: #auto-alt($dv(y, x)$) is likely still a function of #auto-alt($t$).

*What about the second derivative?* Let's first rewrite the first derivative, and extrapolate a formula for the second derivative. The first derivative is like
#auto-alt(
  $
    dv(, x)(y(t)) & = (dv(, t)(y(t)))/(dv(x, t)) "    assuming " dv(x, t)!=0
  $,
)
taking another derivative with respect to #auto-alt($x$) means we plug in #auto-alt($dv(y, x)$) in for #auto-alt($y(t)$) here. So,
#auto-alt(
  $
    dv(y, x, deg: 2) = dv(, x)(dv(y, x)) & = (dv(, t)(dv(y, x)))/(dv(x, t)) "    assuming " dv(x, t)!=0
  $,
)
And we can continue this for as many derivatives as we need.

#example[
  Find #auto-alt($dv(y, x)$) and #auto-alt($dv(y, x, deg: 2)$) for the parametric curve defined by #auto-alt($x=t^2+1$) and #auto-alt($y=-t^3$).
]
#my-solution-block[
  We will need #auto-alt($dv(x, t) "and" dv(y, t)$) so starting there
  #auto-alt($ dv(x, t) = dv(, t) (t^2+1) = 2t " and " dv(y, t) = dv(, t) (-t^3)=-3t^2 $)
  The first derivative is
  #auto-alt($ dv(x, y) = ((dv(y, t)))/((dv(x, t))) = (-3t^2)/(2t) = -3/2 t, " for " t!=0 $)
  The second derivative is
  #auto-alt(
    $
      dv(y, x, deg: 2) = (dv(, t)(dv(y, x)))/(dv(x, t)) = (dv(, t) (-3/2 t))/(2t) = (-3/2)/(2t) = -3/(4t), " for " t!=0
    $,
  )
]
#warning-block[
  Make sure to check when #auto-alt($dv(x, t)=0$) and exclude these points from the derivative.
]

#example[
  Consider the parametric curve defined by #auto-alt($ x=t^2-ln(t), "    " y = sin(pi t). $)Find the equation of the tangent line to the curve at the point #auto-alt($t=1$).
]
#note-block[
  Recall: The equation of a line can be written in _point slope_ form #auto-alt($ y-y_1=m(x-x_1) $) when you know the slope #auto-alt($m$) and a point on the curve #auto-alt($(x_1,y_1)$). Other forms may be used, but this will be the easiest for our purposes.
]
#my-solution-block[
  We need the slope, or derivative, at #auto-alt($t=1$), as well as the point at #auto-alt($t=1$). To get the slope, we need #auto-alt($dv(x, t)$) and #auto-alt($dv(y, t)$). So,
  #auto-alt($ dv(x, t) = 2t - 1/t " and " dv(y, t) = pi cos(pi t) $)
  #auto-alt(
    $
      m & = lr(dv(y, x)|)_(t=1) = lr(((dv(y, t)))/((dv(x, t)))|)_(t=1) = (pi (-1))/(2-1) = -pi
    $,
  )
  The point on the curve at #auto-alt($t=1$) is #auto-alt($x(1)=1^2-ln(1) = 1 - 0 = 1$) and #auto-alt($y(1) = sin(pi) = 0$). So the equation of the tangent line is #auto-alt($ y = -pi(x-1). $)
]

For fun, let's plot #auto-alt($x(t), y(t)$), the  parametric curve itself, and the tangent line at 1.
#figure(image(
  "figures/10_2tangent.svg",
  alt: "sketch of x of t, y of t and the parametric curve for x equals t squared minus ln of t and y equals sine of pi t.",
))
Observations:
#set list(spacing: auto)
- the #auto-alt($x$) coordinate "starts" at infinity since #auto-alt($lim_(t arrow 0) t^2-ln(t) = 0- (-infinity) = oo$). This is an asymptote for natural log, so the x coordinate shoots towards 0 from #auto-alt($oo$) in a very small distance of #auto-alt($t$).
- Similarly, the #auto-alt($x$) coordinate ends at #auto-alt($oo$). This happens slower, so if we "zoomed" out of the graph of the curve we would see the period of the wave slowly get longer and longer.
- The #auto-alt($y$) values oscillate.

#example[
  Consider the parametric curve defined by #auto-alt($ x=2t^2-1,"  " y = 2t^2+t. $) For what values of #auto-alt($t$) is the curve concave up?
]
Recall from Calc 1: The curve being concave up implies the second derivative #auto-alt($dv(y, x, deg: 2)>0$). We need to find the derivative, find where it is 0 (inflection points), and test either side of 0 for concavity.

#my-solution-block[
  First,
  #auto-alt($ dv(x, t) = 4t, "   " dv(y, t) = 4t+1 $)
  So,
  #auto-alt(
    $
      dv(y, x) = (4t+1)/(4t) = 1 + 1/4 t^(-1)
    $,
  )
  So,
  #auto-alt(
    $
      dv(y, x, deg: 2) = (dv(, t)(1 + 1/4 t^(-1)))/(4t) = (-1/4 t^-2)/(4t) =-1/16 t^(-3)
    $,
  )
  The only inflection point we have is where #auto-alt($dv(y, x, deg: 2)$) does not exist, which is at #auto-alt($t=0$). Then, we check the concavity on either side of 0. For #auto-alt($t=-1$), the second derivative is positive and for #auto-alt($t=1$) the second derivative is negative. So, the curve is concave up on #auto-alt($(-oo,-1)$).
]

Again, let's plot this for fun, and check the concavity. This is another case where parameter elimination is tricky, and we'll just have to plug in points. We get
#figure(image(
  "figures/10_2plotparamforfun.svg",
  alt: "sketch of parametric curve, until t = 0 the plot is in red and is concave up, then the curve switches to blue and concave down at t equals 0",
))

#definition[Horizontal and Vertical Tangents][
  Consider the curve defined by the parametric equations #auto-alt($x=f(t)$) and #auto-alt($y=g(t)$). The parametric curve defined by these equations has
  - horizontal tangent line(s) at value(s) of #auto-alt($t$) where #auto-alt($dv(y, t)=0$) (and #auto-alt($dv(x, t)!=0$))
  - vertical tangent line(s) at value(s) of #auto-alt($t$) where #auto-alt($dv(x, t)=0$) (and #auto-alt($dv(y, t)!=0$))
]

#example[
  Consider the parametric curve defined by #auto-alt($ x = e^sin(theta), "    " y=e^cos(theta). $) Find all the points on the curve where the tangent is horizontal or vertical.
]
Note the parameter here is #auto-alt($theta$), not #auto-alt($t$). This is fine, the parameter can be any variable, we just normally use #auto-alt($t$).
#my-solution-block[
  vertical tangent lines:
  #auto-alt(
    $
      "we need " dv(x, theta) & =0 \
                 dv(x, theta) & = cos(theta) e^sin(theta) = 0 \
      arrow.double cos(theta) & = 0
    $,
  )
  So #auto-alt($theta = ((2k+1) pi)/2$) for any integer #auto-alt($k$). (Recall that #auto-alt($2k+1$) is a generic way to say "odd numbers"). The points in #auto-alt($(x,y)$) are then #auto-alt($(e^(sin(((2k+1)pi)/2)),e^(cos(((2k+1)pi)/2))) = (e^(plus.minus 1),e^0)$) so we only get 2 points in #auto-alt($(x,y)$) with vertical tangents: at #auto-alt($(e,1)$) and #auto-alt($(1/e,1)$).

  horizontal tangent lines:
  #auto-alt(
    $
      "we need " dv(y, theta) & =0 \
                 dv(y, theta) & = -sin(theta) e^cos(theta) = 0 \
      arrow.double sin(theta) & = 0
    $,
  )
  So #auto-alt($theta = k pi$) for any integer #auto-alt($k$). The points in #auto-alt($(x,y)$) are then #auto-alt($(e^(sin(k pi)),e^(cos(k pi))) = (e^(0),e^(plus.minus 1))$) so the points are #auto-alt($(1,e)$) and #auto-alt($(1,1/e)$).
]

=== Arc Length
#definition[Arc Length of Parametric Equations][
  If a curve #auto-alt($mathcalC$) is described by the parametric equations #auto-alt($x=f(t)$) and #auto-alt($y=g(t)$), #auto-alt($a <=t <=b$), where #auto-alt($f'$) and #auto-alt($g'$) are continuous on #closedint("a", "b") and #auto-alt($mathcalC$) is traversed exactly once as #auto-alt($t$) increases from #auto-alt($a$) to #auto-alt($b$), then the length, #auto-alt($L$), of the curve, #auto-alt($mathcalC$), is given by
  #auto-alt(
    $
      L = integral_a^b sqrt((dv(x, t))^2 + (dv(y, t))^2) dif t
    $,
  )
]
#note-block[
  - #auto-alt($L$) is actually the distance traveled of a particle whose position is given by #auto-alt($(x(t),y(t))$), and the integrand is the speed of the particle in 2-Dimensions. In this case, if the particle traverses the arc multiple times, the integral includes that distance in the computation.
    - Think about taking a walk from your house to the park and back. The arc length of this path is just how far it is from your house to the park, however the distance traveled is twice the arc length (for walking there then back again). If the walk there takes 1 hour then the arc length would be the integral from 0 to 1, but the distance traveled would need the integral from 0 to 2. (Assuming the return journey is the same time as the original and one isn't super up-hill, etc.)
  - One common way to test if you traverse the path only once is to look at derivatives. If #auto-alt($dv(x, t)$) never crosses 0 on the whole curve, then it is guaranteed that you did not "double back" on your walk. Similarly, if #auto-alt($dv(y, t)$) never crosses 0 on the whole curve.
    - If these conditions are not met, or are hard to check, then you can graph the parametric curve to justify that it doesn't traverse #auto-alt($mathcalC$) multiple times.
]
// #note-block[
//   - Our textbook requires #auto-alt($dv(x, t)>0$) for this formula because of how it derives this equation based on section 8.1.3., although that is not necessary in practice.
//   - Our textbook also derives that this formula holds for cases where #auto-alt($dv(x, t)$) is not necessarily positive, but it only holds if the curve is covered only once (i.e. in the case of the parametric curve where it wrapped around the circle 4 times, we would have to compute the arc length with more care.)
//   - For an interesting discussion on the finer details of how this formula is derived, see https://math.stackexchange.com/questions/5015776/formula-for-arc-length-of-parameterized-curve-where-fracdxdt-is-possibly

// ]


#example[
  Find the length of the curve defined by #auto-alt($ x = t- 1/2 sin(2t),"    " y = 1 - 1/2 cos(2t) $) on #auto-alt($0<=t<=pi$).
]
#my-solution-block[
  This parametric curve is not super easy to graph by hand, so to use the formula we will need to check that #auto-alt($dv(x, t)$) (#auto-alt($or dv(y, t)$)) never crosses 0.

  #auto-alt($dv(y, t) = sin(2t)$)

  And, #auto-alt($dv(x, t) = 1-cos(2t)$), so we have #auto-alt($dv(x, t)>=0$) for all #auto-alt($t$). It never crosses 0, so we aren't double backing. (remember that #auto-alt($dv(x, t)$) is how much left/right motion the curve has, so #auto-alt($dv(x, t)>=0$) means we always have some right ward motion or no horizontal motion, but we never turn to the left).

  So, our formula is valid, then
  #auto-alt(
    $
      L=integral_0^pi sqrt((1-cos(2t))^2 + (sin(2t))^2) dif t
    $,
  )
  Now, it is just a matter of doing this trig integral.
  #auto-alt(
    $
      L & = integral_0^pi sqrt((1-cos(2t))^2 + (sin(2t))^2) dif t \
        & = integral_0^pi sqrt(1-2cos(2t) + underbrace(cos^2(2t) + sin^2(2t), "Pythagorean ID")) dif t \
        & = integral_0^pi sqrt(1-2cos(2t) +1) dif t \
        & = integral_0^pi sqrt(2underbrace((1-cos(2t)), "double angle ID")) dif t \
        & = integral_0^pi sqrt(4sin^2(t)) dif t " on "[0,pi], sin(t)>0 " so" \
        & = integral_0^pi 2 sin(t) dif t \
        & = lr(-2cos(t)|)_0^pi \
        & = 2-(-2) = 4.
    $,
  )
]
#example[
  The position of a particle at time #auto-alt($t$) is given by #auto-alt($x=cos^2(t)$) and #auto-alt($y=cos(t)$). Set up the integral to find the distance the particle travels from #auto-alt($t=0$) to #auto-alt($t=4pi$).
]
#my-solution-block[
  Because we are looking for distance traveled, the integral #auto-alt($L= integral_a^b sqrt((dv(x, t))^2 + (dv(y, t))^2) dif t$) gives us the distance. No need to check if the curve is traversed only once or anything like that.

  Alternatively, you could find out that in #auto-alt($[0,4pi]$) the curve is traversed 4 times, and so you could do the integral from #auto-alt($0$) to #auto-alt($pi$) and multiply the arc length you get there by 4 to get the total distance.

  Doing the simpler case, we just compute the integral
  #auto-alt(
    $
      L & = integral_0^(4pi) sqrt((dv(x, t))^2 + (dv(y, t))^2) dif t \
        & = integral_0^(4pi) sqrt((-2cos(t)sin(t))^2 + (-sin(t))^2) dif t \
    $,
  )
]
#exercise[
  Do this integral. It is a little complicated (requiring a #auto-alt($u$)-sub (section 5.5) and a trig-sub (section 7.3)), but is good review for the final exam in a few weeks.

  You will need a calculator for the final step of plugging in the bounds, but you should get something #auto-alt($approx 11.832$).
]

#emph-block[
  10.2 Section Summary:
  - We can discuss the slope of the tangent lines and concavity of parametric curves.
  - We reviewed Calc 1 and found the tangent line to parametric curves.
  - We can find where a parametric curve has horizontal and vertical tangent lines.
  - We discussed the difference between arc length and total distance traveled, and we can compute and understand either.

]

