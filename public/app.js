let questions = [];
let current = 0;
let answers = {};
let timer = 600;
let interval;



function login(){

document.getElementById("loginPage").style.display="none";
document.getElementById("dashboard").style.display="block";

}



function logout(){

location.reload();

}



async function startExam(){

document.getElementById("dashboard").style.display="none";
document.getElementById("examPage").style.display="flex";

const res = await fetch("/api/questions");
const data = await res.json();

questions = data.questions.slice(0,15);

timer = data.duration * 60;

showQuestion();
startTimer();

}



function showQuestion(){

const q = questions[current];

document.getElementById("questionText").innerText =
(current+1) + ". " + q.question_text;

document.getElementById("questionCounter").innerText =
"Question " + (current+1) + " / " + questions.length;

const options = document.getElementById("options");

options.innerHTML="";

["a","b","c","d"].forEach(letter=>{

const btn=document.createElement("div");

btn.className="option";

btn.innerText=q["option_"+letter];

btn.onclick=()=>{

document
.querySelectorAll(".option")
.forEach(o=>o.classList.remove("selected"));

btn.classList.add("selected");

answers[q.id]=letter.toUpperCase();

};

options.appendChild(btn);

});

/* show submit button on last question */

if(current === questions.length-1){

document.getElementById("nextBtn").style.display="none";
document.getElementById("submitBtn").style.display="block";

}

}



function nextQuestion(){

if(current < questions.length-1){

current++;
showQuestion();

}

}



function startTimer(){

interval=setInterval(()=>{

timer--;

let m=Math.floor(timer/60);
let s=timer%60;

document.getElementById("timer").innerText =
m + ":" + s.toString().padStart(2,"0");

if(timer<=0){

submitExam();

}

},1000);

}



async function submitExam(){

clearInterval(interval);

document.getElementById("examPage").style.display="none";

const res = await fetch("/api/submit",{

method:"POST",

headers:{
"Content-Type":"application/json"
},

body:JSON.stringify({
userId:1,
answers:answers
})

});

const result = await res.json();

document.getElementById("resultPage").style.display="block";

document.getElementById("score").innerText =
Math.round(result.percentage) + "%";

document.getElementById("scoreDetails").innerText =
"Score: " + result.score + " / " + result.total;

}



function backDashboard(){

document.getElementById("resultPage").style.display="none";
document.getElementById("dashboard").style.display="block";

current=0;
answers={};

}