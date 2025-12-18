**Json file** _"semi-structured data"_
bracket indicates and array, {} indicate and object, commas used to seperate values and objects
[{"value name":"actual value", value name": "2nd value"}, {}, {}]


**The building blocks of design** _Key terms_
<<Database - collection of tables and programmatic features that store information
<<table - similar to a spreadsheet
<<row - anagolous to an entry or entity
<<column - properties stored for an entry in a table ( described by type, length, key )
<<cell - convergence of a row and a column


**keys** _key terms_
* Primary key
  - unique
  - non-repeating
  - auto-incrementing
* combination
  - made up of two or more columns
* foreign
  - references a primary key in another table


**Normal forms**  *will build on each other*

_First normal form - 1NF_
* one value per cell (atomocity)
* The table should have a primary key
  - unique and non repeatable
* Rows and columns should be unique not repeated

_Second normal form - 2NF_
* must meet the requirerments of 1NF
* eliminates partial dependencies
  - fancy way to say remove redundancy from the tables
  - ensure everything in the table are related to the main subject of the table

_Third normal form 3NF_
* must meet the requirements of 2NF
* eliminates all transitive partial dependencies
  - remove anything to another table that does not depend on main subject
  - further ravoids redundancy and increrases managibility of the data

_Best normal form - BNF_
* not a formal normal form of database design
* practical implementation that balances multiple concers
  - data integrity
  - performance
  - practicaliy


















