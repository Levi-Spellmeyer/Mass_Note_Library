show dbs //show all databases

use dbTrees //creates a new database or switch to database
use dbPets
db.createCollection('dogs')
db.createCollection('goats')
//NOTE: mongo is not vertical scalable (not good for tables with a lot of rows)
//NOTE: sql is not as good when a ton of tables

db.createCollection('trees') //making like a table or folder in db you are in

db.trees.insertOne({ //inserts data into database
   name: 'Oak', 
   classification: 'Hardwood', 
   type: 'Deciduous'
  })

db.trees.insertOne({
  name:'Yellow Pine',
  classification: 'Softwood',
  type: 'Coniferous'
})
//Obect in mongo ar ecalled a document
db.trees.insertMany([
  {
    name: 'Sugar Maple',
    classification: 'Hardwood',
    type: 'Deciduous'
  },
  {
    name: 'White Cedar',
    classification: 'Softwood',
    type: 'Coniferous'
  }
])

db.trees.find() //works like a select * 

db.trees.find().sort({
  name:-1 // -1 for descending
})


db.trees.insertOne({
  name: 'Bradford Pear',
  classification: 'Softwood',
  type: 'Deciduous',
  Height: 20 
})

db.trees.insertOne({
  name: 'Gingko',
  classification: 'Softwood',
  type: 'Deciduous',
  width: 23.5 
})

db.trees.insertMany([
  {
    name: 'Big Tree',
    Classification: 'Hardwood',
    type: 'Coniferous'
  },
  {
    name: 'Tulip Poplar',
    Classification: 'Softwood',
    type: 'Deciduous'
  }
])

db.trees.insertOne({
  name: 'Wild Cherry',
  classification: 'Hardwood',
  uses: ["furniture","Firewood","Cooking"]
})

db.trees.insertOne({
  name: 'River Birch',
  classification: 'Hardwood',
  leafCharacteristics: {
    summerColor: 'Light Green',
    fallColor: 'Dark Red',
    shape: 'spear-shaped',
    outline: 'Jagged'
  }
})


db.trees.find({
  classification: 'Hardwood'
},{
  name:1,
  leafCharacteristics:1
}).sort({
  name:-1
})


db.trees.find({
  type: 'Deciduous'
})
db.trees.find({
  name: 'Sugar Maple'
})


db.trees.find({name:"Wild Cherry"}) 

db.trees.updateMany({name:"Wild Cherry"},{$set:{height:45}})


db.trees.deleteOne({name:"Wild Cherry"})
db.trees.deleteMany({name:"Wild Cherry"})

db.trees.insertOne({
  name: 'Crait Murtle',
  classification: 'Softwood',
  type:"Coniferous",
  height:175
})

db.trees.insertOne({
  name: 'Bradford Pear',
  classification: 'Softwood',
  type:"Coniferous",
  height:35
})

db.trees.insertOne({
  name: 'Eastern Red Cedar',
  classification: 'Softwood',
  type:"Coniferous",
  height:45
})

db.trees.insertOne({
  name: 'White Pine',
  classification: 'Softwood',
  type:"Coniferous",
  height:80
})

db.trees.find(
  {$and:
    [
      {height:
        {$eq:80}
      },
      {name:
        {eq:"White Pine"}
      }
    ]
  }
)

db.trees.find(
  {$or:
    [
      {name:
        {$eq:"White Pine"}
      },
      {name:
        {$eq: "Oak"}
      }
    ]
  }
).explain("executionStats")

db.trees.createIndex({name:1})
db.trees.getIndexes()


db.trees.find(
  {$nor:
    [
    {name:
      {$eq:"White Pine"}
    },
    {name:
      {$eq: "Oak"}
    }
  ]
  }
)


db.trees.find(
  {$and:
    [{height:
    {$gte: 80}
  },
    {height:
      {$lte: 120}
    }
   ]
  }    
)


// $lte is less than or equal too $gte is greater than or equal too
// $ne is not equal
db.trees.find(
  {name:
    {$ne:'White Pine'}
  }
)


//-------------------------------------
db.dogs.insertMany([
  {
    breed:"Coli",
    weight:25,
    name:"Suzie",
    age:3
  },
  {
    breed:"German Shepard",
    weight:75,
    name:'Bill',
    age:'5'
  },
  {
    breed:'Corgi',
    weight:20,
    name:"dexter",
    age:1
  }
])

db.dogs.updateMany({},{$set:{disposition:'Happy'}})
db.dogs.find()

db.goats.insertMany([
  {
    breed:"Fainting",
    age:3,
    weight:10
  },
  {
    breed:"loud",
    age:4,
    weight:8
  },
  {
    breed:"quiet",
    age:1,
    weight:4
  }
])
db.goats.find(
  {and:
    [{weight: {$gte: 30}},
      {breed:
        {$eq:'quiet'}
      }
    ]
  }
)
db.goats.find()

db.goats.updateMany({}, {$set:{name:'Purple'}})
db.goats.find().sort({name:1})
//to project just something do find({}, something:1)

//---------------------------------------------------------------
// Test 2 on Mongo

use dbKickstand

db.createCollection('bicycles')

db.bicycles.insertOne({
   manufacturer: "FastWheels", 
   model: "SpeedsterX", 
   wheelSize: 27, 
   price: 1200 })

db.bicycles.find()

db.bicycles.insertMany([
  { 
    manufacturer: "MountainMax", 
    model: "TrailBlazer500", 
    wheelSize: 29, 
    price: 1500 
  },
  { 
    manufacturer:"UrbanFlow", 
    model: "CityCruiser Pro", 
    wheelSize: 26, 
    price: 800 
  },
  { 
    manufacturer: "GreenCycle", 
    model:"EcoRide 300", 
    wheelSize: 28, 
    price: 1800 
  }])

db.bicycles.find({manufacturer:{$eq:"UrbanFlow"}})

db.bicycles.find(
 {$and:
  [
    {model:
      {$eq:"CityCruiser Pro"}
    },
    {price:
      {$gte:800}
    }
  ]
 }
)

db.bicycles.find().sort({
  model:1
})

db.bicycles.find({
  manufacturer:"MountainMax"
},{
  model:1,
  wheelSize:1
})

db.bicycles.updateMany({model:"EcoRide 300"},
  {$set:{parts:
    [
      {
        partname:"Front Derailluer",
        manufacturer:"Shimano",
        price:75
      },
      {
        partname:"Hydraulic Disc Brake",
        manufacturer:"SRAM",
        price:150
      }
    ]
  }})


  db.bicycles.deleteMany({price:{$gte:500}})
 
