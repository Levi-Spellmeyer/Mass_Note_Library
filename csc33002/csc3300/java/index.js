const express = require('express')
const cors = require('cors')
const mysql = require('mysql')
const {v4:uuidv4} = require('uuid')

const HTTP_PORT = 8000;


const condibbs = mysql.createPool({
    host:"localhost",
    user:"root",
    password:"password",
    database:"dibbs"
})


var app = express()
app.use(cors())
app.use(express.json())


// put is used to full update, delete
// get is req.query post/everything else is req.body
app.put("/sess",(req,res,next) =>{
    let strSessionId = req.body.sessionid
    let strCommand = "UPDATE tblsessions SET _____ = _____ WHERE ____= _____;"
    //same running comand and if else as other post functions
})
//status(500) whenever you have an error

//delete is the same as a post just replace the command with a delete query

// Assignment: Classroom Reservation System Database Design--------------------
app.post("/CreateRooms",(req,res,next) => {
    let strRoomNum = req.body.RoomNumber
    let intCapacity = req.body.Capacity
    let strEquipment = req.body.Equipment
    let intClassroomID = uuidv4()

    let strCommand = "INSERT INTO tblClassrooms (RoomNumber,Capacity,Equipment,Active) VALUES (?,?,?,1)"
    
    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,[strRoomNum,intCapacity,strEquipment],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                } else {
                    res.status(201).json({status:"success",classroomid:intClassroomID})
                }
            })
        }
    })
})
app.get("/ListClassrooms",(req,res,next) => {
    let strCommand = "SELECT * FROM tblClassrooms"
    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,function(err,result){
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
app.post("CreateReservation",(req,res,next) => {
    let strUserID = req.body.UserID
    let intClassroomID = req.body.ClassroomID
    let dateStartDateTIme = req.body.StartDateTime
    let dateEndDateTime = req.body.EndDateTime
    let intReservationID = uuidv4()

    let strCommand = "SELECT COUNT(*) AS TotalRooms FROM tblClassrooms WHERE RoomNumber = ? AND Active = 1 AND ClassroomID NOT IN (SELECT ClassroomID FROM tblReservations WHERE ClassroomID = ?;"
    let strCommand2 = "INSERT INTO tblReservations (ClassroomID,UserID,StartDateTime,EndDateTime) VALUES (?,?,?,?);" 

    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err);
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,[intClassroomID],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                }else {
                    if(result[0]['TotalRooms'] > 0){
                        condibbs.query(strCommand2,[intClassroomID, strUserID, dateStartDateTIme, dateEndDateTime],function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(201).json({status:"success",ReservationID:intReservationID})
                            }
                        })
                    } else {
                        res.status(401).json({status:"error",message:"Invalid reservation"})
                    }
                }
            })
        }
        connection.release()
    })
})
app.get("/ListReservatios",(req,res,next) => {
    let strCommand = "SELECT * FROM tblReservations"
    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,function(err,result){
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
//____________________________________________________________________________



app.post("/sessions",(req,res,next) => {
    let strEmail = req.body.Email;
    let strPassword = req.body.Password;
    let strSessionID = uuidv4();
    let strCommand = "SELECT COUNT(*) AS TotalUsers FROM tblUsers WHERE Email = ? AND Password = ?"
    let strCommand2 = "INSERT INTO tblSessions VALUES (?,NOW(),?)"
    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err);
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,[strEmail,strPassword],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
                }else {
                    if(result[0]['TotalUsers'] > 0){
                        condibbs.query(strCommand2,[strSessionID,strEmail],function(err,result){
                            if(err){
                                console.log(err)
                                res.status(500).json({status:"error",message:err})
                            } else {
                                res.status(201).json({status:"success",sessionid:strSessionID})
                            }
                        })
                    } else {
                        res.status(401).json({status:"error",message:"Invalid Credentials"})
                    }
                    res.status(201).json({status:"success",userid:strUserID})
                }
            })
        }
        connection.release()
    })
})
 
app.post("/users",(req,res,next) => {
    let strFirstName = req.body.FirstName;
    //console.log(strFirstName);
    let strLastName = req.body.LastName;
    //console.log(strLastName);
    let strPassword = req.body.Password;
    //console.log(strPassword);
    let strEmail = req.body.Email;
    //console.log(strEmail);
    let strUserID = uuidv4();
    let strCommand = "INSERT INTO tblUsers VALUES (?,?,?,?,1,?)"
    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err);
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,[strUserID,strEmail,strFirstName,strLastName,strPassword],function(err,result){
                if(err){
                    console.log(err)
                    res.status(500).json({status:"error",message:err})
 
                }else {
                    res.status(201).json({status:"success",userid:strUserID})
                }
            })
        }
    })
 
})
 
app.get("/hello",(req,res,next) =>{
    let strCommand = 'SELECT * FROM tblTickets'
    condibbs.getConnection(function(err,connection){
        if(err){
            console.log(err)
            res.status(500).json({status:"error",message:err})
        } else {
            condibbs.query(strCommand,function(err,result){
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
 
app.get("/goodbye",(req,res,next) => {
    res.status(200).json({message:"Goodbye World"})
})
 
app.get("/goodbyename",(req,res,next) => {
    let strName = req.query.name
    res.status(200).json({message:"Goodbye " + strName})
})
 
app.get("/name",(req,res,next) => {
    let strName = req.query.name
    res.status(200).json({message:"Hello " + strName})
})
 
app.listen(HTTP_PORT, () => {
    console.log('App listening on port', HTTP_PORT)
})
