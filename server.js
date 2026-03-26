require("dotenv").config()

const express = require("express")
const bodyParser = require("body-parser")
const path = require("path")

const db = require("./config/db")

const app = express()

const PORT = process.env.PORT || 3000


app.use(bodyParser.json())
app.use(bodyParser.urlencoded({extended:true}))

app.use(express.static(path.join(__dirname,"public")))


app.post("/api/auth/login",async(req,res)=>{

const {username,password}=req.body

try{

const [rows]=await db.execute(

"SELECT * FROM users WHERE username=? AND password=?",

[username,password]

)

if(rows.length===0){

return res.status(401).json({

success:false,

message:"Invalid credentials"

})

}

res.json({

success:true,

user:rows[0]

})

}catch(err){

console.error(err)

res.status(500).json({

success:false,

message:"Database error"

})

}

})


app.post("/api/auth/register",async(req,res)=>{

const {username,password}=req.body

try{

await db.execute(

"INSERT INTO users(username,password,role) VALUES(?,?,?)",

[username,password,"student"]

)

res.json({success:true})

}catch(err){

res.status(500).json({

success:false,

message:"Username exists"

})

}

})


app.get("/api/subjects",async(req,res)=>{

const [rows]=await db.execute(

"SELECT DISTINCT subject FROM questions"

)

res.json(rows.map(r=>r.subject))

})


app.get("/api/questions",async(req,res)=>{

const {subject}=req.query

let query="SELECT id,question_text,option_a,option_b,option_c,option_d FROM questions"

let params=[]

if(subject){

query+=" WHERE subject=?"

params.push(subject)

}

const [questions]=await db.execute(query,params)

const [settings]=await db.execute(

"SELECT setting_value FROM settings WHERE setting_key='exam_duration'"

)

const duration=settings.length?parseInt(settings[0].setting_value):10

res.json({questions,duration})

})


app.post("/api/submit",async(req,res)=>{

const {userId,answers}=req.body

const [questions]=await db.execute(

"SELECT id,correct_option FROM questions"

)

let score=0

questions.forEach(q=>{

if(answers[q.id]===q.correct_option){

score++

}

})

const total=questions.length

const percentage=(score/total)*100

const status=percentage>=50?"Pass":"Fail"

await db.execute(

"INSERT INTO results(user_id,score,total_questions,percentage) VALUES(?,?,?,?)",

[userId,score,total,percentage]

)

res.json({

success:true,

score,

total,

percentage,

status

})

})


app.get("/api/admin/results",async(req,res)=>{

const [rows]=await db.execute(`

SELECT r.*,u.username

FROM results r

JOIN users u ON r.user_id=u.id

ORDER BY exam_date DESC

`)

res.json(rows)

})


app.listen(PORT,()=>{

console.log(`Server running on http://localhost:${PORT}`)

})