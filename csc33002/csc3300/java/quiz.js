const express = require('express')
const cors = require('cors')
const mysql = require('mysql')
const {v4:uuidv4} = require('uuid')

const HTTP_PORT = 8000;


const conquiz2 = mysql.createPool({
    host:"localhost",
    user:"root",
    password:"password",
    database: "quiz2"
})


var app = express()
app.use(cors())
app.use(express.json())



// function to list all books with their status
app.get("/books",(req,res,next) => {
    let strTitle = req.query.title
    let strAuthor = req.query.author
    let strCommand = "SELECT * FROM tblBooks WHERE tblBooks.title = ? AND tblBooks.author = ?"

    quiz2.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
           quiz2.query(strCommand,[strTitle,strAuthor],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(200).json(result)
                }
            })
        }
        connection.release();
    })
})


//function to remove a book
app.delete("/books",(req,res,next) => {
   let strTitle = req.body.title
   let strAuthor = req.body.author

   let strCommand = "DELETE FROM tblBorrowed WHERE book_id = (SELECT FROM tblBooks WHERE title = ? AND author = ?);"
   let strCommand2 = "DELETE FROM tblBooks WHERE title = ? AND author = ?;"

   quiz2.getConnection(function(err,connection){
    if(err){
        console.log(err);
        res.status(500).json({status:"error",message:err})
    } else {
        quiz.query(strCommand,[strTitle,strAuthor],function(err,result){
            if(err){
                console.log(err)
                res.status(500).json({status:"error",message:err})
            } else {
                if(result[0]['Total books'] > 0){
                    condibbs.query(strCommand2,[strTitle,statusbar],function(err,result){
                        if(err){
                            console.log(err)
                            res.status(500).json({status:"error",message:err})
                        } else {
                            res.status(201).json({status:"success",result})
                        }
                    })
                } else {
                    res.status(401).json({status:"error",message:"No book deleted"})
                }
                res.status(201).json({status:"success",result})
            }
            })
        }
        connection.release()
    })
})



//modifies the details of a book(title or author)
app.put("/books", (req,res,next) => {
    let strTitle = req.body.title
    let strAuthor = req.body.author
    let strStatus = req.body.status

    let strCommand = "UPDATE tblBooks SET status = ? WHERE title = ? AND author = ?"

    quiz2.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            quiz2.query(strCommand,[strTitle,strAuthor,strStatus],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(201).json({status:"success",strTitle:title})
                }
            })
        }
        connection.release()
    })
})


//adds a new book to the database
app.post("/books", (req,res,next) => {
    let strTitle = req.body.title
    let strAuthor = req.body.author
    let strStatus = req.body.status
    let strCommand = "INSERT INTO tblBooks (title,author,status) VALUES (?,?,?);"
    quiz2.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            quiz2.query(strCommand,[strTitle,strAuthor,strStatus],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(201).json({status:"success",strTitle:title})
                }
            })
        }
        connection.release()
    })
})

//creates a new entry in borrowed database for a book that has been loaned
app.post("/loans",(req,res,next) => {
    let intBook_id = req.body.book_id
    let BorrowID = uuidv4
    let strBorrower_name = req.body.borrower_name
    
    let strCommand = "INSERT INTO tblBorrowed (book_id, borrower_name, borrow_date) VALUES (?,?, NOW());"
    quiz2.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            quiz2.query(strCommand,[intBook_id,strBorrower_name],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(201).json({status:"success",result})
                }
            })
        }
        connection.release()
    })
})


app.listen(HTTP_PORT, () => {
    console.log('App listening on port', HTTP_PORT)
})