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

]


#emph-block[
  10.1 Section Summary:
]

