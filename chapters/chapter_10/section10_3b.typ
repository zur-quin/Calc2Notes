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



#emph-block[
  10.3b Section Summary:

]

