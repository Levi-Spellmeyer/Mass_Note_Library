const express = require('express')
const cors = require('cors')
const mysql = require('mysql')
const {v4:uuidv4} = require('uuid')
const HTTP_PORT = 8000;

const conofficehours = mysql.createPool({
    host:"localhost",
    user:"root",
    password:"password",
    database:"officehours"
})

var app = express()
app.use(cors())
app.use(express.json())

//function to display schools
app.get("/schools", (req,res,next) => {
    let strCommand = "SELECT Name FROM tblSchools;"

    conofficehours.getConnection(function(err,connection) {
        if(err){
            console.log(err)
        } else {
            connection.query(strCommand, function(err,results){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(200).json(results)
                }
            })
        }
        connection.release()
    })
})


//register users
app.post("/users", (req,res,next) => {
    let strFacultyID = req.body.FacultyID
    let strFirstName = req.body.FirstName
    let strLastName = req.body.LastName
    let strSalutation = req.body.Salutation
    let strEmail = req.body.Email
    let strUsername = req.body.Username
    let strPassword = req.body.Password
    let strPhoneNumber = req.body.PhoneNumber
    let strProfilePic = req.body.ProfilePic
    let strSchoolID = req.body.SchoolID    

    let strCommand = ("INSERT INTO tblFaculty VALUES (?,?,?,?,?,?,?,?,?,?)")
    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strCommand,[strFacultyID,strFirstName,strLastName,strSalutation,strEmail,strUsername,strPassword,strPhoneNumber,strProfilePic,strSchoolID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(200).json({status:"success",message:result})
                }
            })
        }
        connection.release()
    })
})

//user login
app.post("/sessions", (req,res,next) => {
    let strFacultyID = req.body.FacultyID
    let strUsername = req.body.Username
    let strPassword = req.body.Password
    let sessionID = uuidv4()
    let strCommand1 = "SELECT * FROM tblFaculty WHERE FacultyID = ? AND Username = ? AND Password = ?;"
    let strCommand2 = "INSERT INTO tblSessions VALUES (?,?);"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strCommand1,[strFacultyID,strUsername,strPassword],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                }
                else if(result.length == 1){
                    connection.query(strCommand2,[sessionID, strFacultyID],function(err,result){
                        if(err){
                            console.log(err)
                            res.status(500).json({status:"error",message:err})
                        } else {
                            res.status(200).json({status:"success",message:result})
                        }
                    })
                } else {
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                }
            })
        }
        connection.release()
    })
})

//logout function
app.delete("/sessions", (req,res,next) => {
    let strFacultyID = req.body.FacultyID
    let strCommand = "DELETE FROM tblSessions WHERE FacultyID = ?;"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strCommand,[strFacultyID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(200).json({status:"success",message:result})
                } 
            })
        }
    })
})


//function to view office hours
app.get("/profhours", (req,res,next) => {
    let strFacultyID = req.query.FacultyID
    let strCommand = "SELECT StartTime, EndTime, Day FROM tblHours " +
    "LEFT JOIN tblDaysOfWeek ON tblHours.DayID = tblDaysOfWeek.DayID WHERE FacultyID = ?;"
    let strAuthorize = "SELECT SessionID from tblSessions WHERE FacultyID = ?"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strAuthorize,[strFacultyID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    if(result.length >= 0){
                        connection.query(strCommand,[strFacultyID],function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(200).json({status:"success",message:result})
                            }
                        })
                    } else {
                        console.log(err)
                        res.status(500).json({status:"error",message:"ERROR. NOT AUTHORIZED"})
                    }
                }
            })
        }
        connection.release()
    })
})


//funtion to update office hours 
app.put("/profhours", (req,res,next) => {
    let intOHourID = req.body.OHourID
    let strFacultyID = req.body.FacultyID
    let timeStartTime = req.body.StartTime
    let timeEndTime = req.body.EndTime
    let strAuthorize = "SELECT SessionID from tblSessions WHERE FacultyID = ?"

    let strCommand1 = "UPDATE tblHours SET StartTime = ?, EndTime = ? WHERE OHourID = ? AND FacultyID = ?;"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strAuthorize,[strFacultyID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    if(result.length > 0){
                        connection.query(strCommand1,[timeStartTime, timeEndTime, intOHourID, strFacultyID], function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(200).json({status:"success",message:result})
                            }
                        })
                    } else {
                        console.log(err)
                        res.status(500).json({status:"error",message:"ERROR. NOT AUTHORIZED"})
                    }
                }
            })
        }
        connection.release()
    })
})


//function to delete office hours
app.delete("/profhours", (req,res,next) => {
    let intOHourID = req.body.OHourID
    let strCommand = "DELETE FROM tblHours WHERE OHourID = ?;"
    let strAuthorize = "SELECT SessionID from tblSessions WHERE FacultyID = ?"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strAuthorize,[strFacultyID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    if(result.length > 0){
                        connection.query(strCommand, [intOHourID], function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(200).json({status:"success",message:result})
                            }
                        })
                    } else {
                        console.log(err)
                        res.status(500).json({status:"error",message:"ERROR. NOT AUTHORIZED"})
                    }
                }
            })
        }
        connection.release()
    })
})


//function to view notes
app.get("/profnotes", (req,res,next) => {
    let strFacultyID = req.query.FacultyID
    let strCommand = "SELECT StudentEmail,Contents,StatusName AS Status FROM tblNotes " +
    "LEFT JOIN tblnotestatus ON tblNotes.StatusID = tblNotestatus.StatusID WHERE FacultyID = ?;"
    let strAuthorize = "SELECT SessionID from tblSessions WHERE FacultyID = ?"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strAuthorize,[strFacultyID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    if(result.length > 0){
                        connection.query(strCommand,[strFacultyID],function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(200).json({status:"success",message:result})
                            }
                        })
                    } else {
                        console.log(err)
                        res.status(500).json({status:"error",message:"ERROR. NOT AUTHORIZED"})
                    }
                }
            })
        }
        connection.release()
    })
})

//function to update note status
app.put("/profnotes", (req,res,next) => {
    let strNoteID = req.body.NoteID
    let strFacultyID = req.body.FacultyID
    let intStatusID = req.body.StatusID
    let strCommand = "UPDATE tblNotes SET StatusID=? WHERE NoteID=? AND FacultyID=?;"
    let strAuthorize = "SELECT SessionID from tblSessions WHERE FacultyID = ?"

    conofficehours.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            connection.query(strAuthorize,[strFacultyID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    if(result.length > 0){
                        connection.query(strCommand,[intStatusID,strNoteID,strFacultyID],function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(201).json({status:"success",message:result})
                            }
                        })
                    } else {
                        console.log(err)
                        res.status(500).json({status:"error",message:"ERROR. NOT AUTHORIZED"})
                    }
                }
            })
        }
        connection.release()
    })
})


//function to display prof info
app.get("/studentdetails", (req,res,next) => {
    let strFacultyID = req.query.FacultyID
    let strCommand = "SELECT * FROM tblFaculty WHERE FacultyID = ?;"

    conofficehours.getConnection(function(err,connection){
        if (err) { 
            console.log(err)
            res.status(500).json({ status: "error", message: err })
        } else {
            connection.query(strCommand,[strFacultyID], function(err,results){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(200).json(results)
                }
            })
        }
        connection.release()
    })
})


//function to add a note
app.post("/studentnote", (req,res,next) => {
    let strNoteID = req.body.NoteID
    let strStudentEmail = req.body.StudentEmail
    let strContents = req.body.Contents
    let strFacultyID = req.body.FacultyID

    let strCommand = "INSERT INTO tblNotes VALUES (?,?,?,?,1);"

    conofficehours.getConnection(function(err,connection) {
        if(err) {
            console.log(err)
        } else {
            connection.query(strCommand,[strNoteID,strStudentEmail,strContents,strFacultyID], function(err,results){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(200).json(results)
                }
            })  
        }
        connection.release()
    })
})


app.listen(HTTP_PORT, () => {
    console.log('App listening on port', HTTP_PORT)
})