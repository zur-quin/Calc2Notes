// main_notes.typ

// put all useful functions and variables you will use across chapters in template
#import "template_notes.typ": *

#show: template


#set document(title: "Math 1226 Notes")

// some additional formatting
#show: it => context {
  set page(numbering: "1") if target() == "paged"
  it
}

// #show: show-theorion


// but don't define functions or variables there!
// chapters will not see it

#outline(depth: 2)

// Now the chapters themselves as some Typst content

// test 1
#include "chapters/chapter_5/section5_2.typ"
#include "chapters/chapter_5/section5_5.typ"
#include "chapters/chapter_6/section6_1.typ"
#include "chapters/chapter_6/section6_2a.typ"
#include "chapters/chapter_6/section6_2b.typ"
#include "chapters/chapter_6/section6_3.typ"
#include "chapters/chapter_6/section6_4a.typ"
#include "chapters/chapter_6/section6_4b.typ"
#include "chapters/chapter_6/section6_5.typ"
#include "chapters/chapter_7/section7_1a.typ"
#include "chapters/chapter_7/section7_1b.typ"
#include "chapters/chapter_7/section7_2.typ"

// test 2
#include "chapters/chapter_7/section7_3a.typ"
#include "chapters/chapter_7/section7_3b.typ"
#include "chapters/chapter_7/section7_4a.typ"
#include "chapters/chapter_7/section7_4b.typ"
#include "chapters/chapter_7/section7_5.typ"
#include "chapters/chapter_7/section7_7.typ"
#include "chapters/chapter_8/section8_3.typ"
#include "chapters/chapter_4/section4_4a.typ"
#include "chapters/chapter_4/section4_4b.typ"
#include "chapters/chapter_7/section7_8a.typ"
#include "chapters/chapter_7/section7_8b.typ"
#include "chapters/chapter_8/section8_5.typ"

// test 3
#include "chapters/chapter_11/section11_1a.typ"
#include "chapters/chapter_11/section11_1b.typ"
#include "chapters/chapter_11/section11_2a.typ"
#include "chapters/chapter_11/section11_2b.typ"
#include "chapters/chapter_11/section11_3.typ"
#include "chapters/chapter_11/section11_4a.typ"
#include "chapters/chapter_11/section11_4b.typ"
#include "chapters/chapter_11/section11_5a.typ"
#include "chapters/chapter_11/section11_5b.typ"
#include "chapters/chapter_11/section11_6a.typ"
#include "chapters/chapter_11/section11_6b.typ"
#include "chapters/chapter_11/section11_7.typ"
#include "chapters/chapter_11/section11_8.typ"
#include "chapters/chapter_11/section11_9a.typ"
#include "chapters/chapter_11/section11_9b.typ"
#include "chapters/chapter_11/section11_10a.typ"
#include "chapters/chapter_11/section11_10b.typ"
#include "chapters/chapter_11/section11_11a.typ"
#include "chapters/chapter_11/section11_11b.typ"

// post test 3
#include "chapters/chapter_10/section10_1.typ"
#include "chapters/chapter_10/section10_2.typ"

#include "chapters/chapter_10/section10_3a.typ"
#include "chapters/chapter_10/section10_3b.typ"
