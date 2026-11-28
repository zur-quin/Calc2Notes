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

For example, if we have a curve, $C$, defined by parametric equations, $x=f(t)$ and $y=g(t)$, if we can eliminate parameters to rewrite it as $y=h(x)$ (we should keep in mind that $x$ is also a function of $t$). Then $ y=h(x(t)). $ Taking a derivative (with respect to $t$) requires chain rule, and using Leibniz notation for clarity, we get $ dv(y, t) = dv(y, x) dv(x, t). $ Let's take a second to discuss what each piece of this means.
#set list(spacing: 1.3em)
- $display(dv(y, t))$ is how fast the $y$ coordinate is changing with respect to $t$
- $display(dv(y, x))$ is the slope of the tangent line of the curve $y=h(x)$
- $display(dv(x, t))$ is how fast the $x$ coordinate is changing with respect to $t$

In general, even when dealing with parametric equations, we are still interested in the classic slope of the tangent line of the curve. Then, solving for $dv(y, x)$ we can find it from $ dv(y, x) = ((dv(y, t)))/((dv(x, t))) $ Note: $dv(y, x)$ is likely still a function of $t$.

*What about the second derivative?* Let's first rewrite the first derivative, and extrapolate a formula for the second derivative. The first derivative is like
$
  dv(, x)(y(t)) & = (dv(, t)(y(t)))/(dv(x, t)) "    assuming " dv(x, t)!=0
$
taking another derivative with respect to $x$ means we plug in $dv(y, x)$ in for $y(t)$ here. So,
$
  dv(y, x, deg: 2) = dv(, x)(dv(y, x)) & = (dv(, t)(dv(y, x)))/(dv(x, t)) "    assuming " dv(x, t)!=0
$
And we can continue this for as many derivatives as we need.

#example[
  Find $dv(y, x)$ and $dv(y, x, deg: 2)$ for the parametric curve defined by $x=t^2+1$ and $y=-t^3$.
]
#my-solution-block[
  We will need $dv(x, t) "and" dv(y, t)$ so starting there
  $ dv(x, t) = dv(, t) (t^2+1) = 2t " and " dv(y, t) = dv(, t) (-t^3)=-3t^2 $
  The first derivative is
  $ dv(x, y) = ((dv(y, t)))/((dv(x, t))) = (-3t^2)/(2t) = -3/2 t, " for " t!=0 $
  The second derivative is
  $ dv(y, x, deg: 2) = (dv(, t)(dv(y, x)))/(dv(x, t)) = (dv(, t) (-3/2 t))/(2t) = (-3/2)/(2t) = -3/(4t), " for " t!=0 $
]
#warning-block[
  Make sure to check when $dv(x, t)=0$ and exclude these points from the derivative.
]

#example[
  Consider the parametric curve defined by $ x=t^2-ln(t), "    " y = sin(pi t). $Find the equation of the tangent line to the curve at the point $t=1$.
]
#note-block[
  Recall: The equation of a line can be written in _point slope_ form $ y-y_1=m(x-x_1) $ when you know the slope $m$ and a point on the curve $(x_1,y_1)$. Other forms may be used, but this will be the easiest for our purposes.
]
#my-solution-block[
  We need the slope, or derivative, at $t=1$, as well as the point at $t=1$. To get the slope, we need $dv(x, t)$ and $dv(y, t)$. So,
  $ dv(x, t) = 2t - 1/t " and " dv(y, t) = pi cos(pi t) $
  $
    m & = lr(dv(y, x)|)_(t=1) = lr(((dv(y, t)))/((dv(x, t)))|)_(t=1) = (pi (-1))/(2-1) = -pi
  $
  The point on the curve at $t=1$ is $x(1)=1^2-ln(1) = 1 - 0 = 1$ and $y(1) = sin(pi) = 0$. So the equation of the tangent line is $ y = -pi(x-1). $
]

For fun, let's plot $x(t), y(t)$, the  parametric curve itself, and the tangent line at 1.
#figure(image(
  "figures/10_2tangent.svg",
  alt: "sketch of x of t, y of t and the parametric curve for x equals t squared minus ln of t and y equals sine of pi t.",
))
Observations:
#set list(spacing: auto)
- the $x$ coordinate "starts" at infinity since $lim_(t arrow 0) t^2-ln(t) = 0- (-infinity) = oo$. This is an asymptote for natural log, so the x coordinate shoots towards 0 from $oo$ in a very small distance of $t$.
- Similarly, the $x$ coordinate ends at $oo$. This happens slower, so if we "zoomed" out of the graph of the curve we would see the period of the wave slowly get longer and longer.
- The $y$ values oscillate.

#example[
  Consider the parametric curve defined by $ x=2t^2-1,"  " y = 2t^2+t. $ For what values of $t$ is the curve concave up?
]
Recall from Calc 1: The curve being concave up implies the second derivative $dv(y, x, deg: 2)>0$. We need to find the derivative, find where it is 0 (inflection points), and test either side of 0 for concavity.

#my-solution-block[
  First,
  $ dv(x, t) = 4t, "   " dv(y, t) = 4t+1 $
  So,
  $
    dv(y, x) = (4t+1)/(4t) = 1 + 1/4 t^(-1)
  $
  So,
  $
    dv(y, x, deg: 2) = (dv(, t)(1 + 1/4 t^(-1)))/(4t) = (-1/4 t^-2)/(4t) =-1/16 t^(-3)
  $
  The only inflection point we have is where $dv(y, x, deg: 2)$ does not exist, which is at $t=0$. Then,
]

#emph-block[
  10.2 Section Summary:
]

