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
  10.2 Learning Objectives
]

#emph-block[
  10.2 Section Summary:
]

