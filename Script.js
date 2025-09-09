let signupbtn =document.querySelector('.signupbtn');

let signinbtn =document.querySelector('.signinbtn');

let c =document.querySelector('.c');

let title =document.querySelector('.title');

let underline =document.querySelector('.underline');

let text=document.querySelector('.text');

signinbtn.addEventListener('click',()=>{
  c.style.maxHeight='0';
  title.innerHTML='Sign In';
  text.innerHTML='Forget Password';
  signupbtn.classList.add('disable');
  signinbtn.classList.remove('disable');
  underline.style.transform='translateX(35px)';
});

signupbtn.addEventListener('click',()=>{
  c.style.maxHeight='60px';
  title.innerHTML='Sign Up';
  text.innerHTML='Password Suggestions';
  signupbtn.classList.remove('disable');
  signupbtn.classList.add('disable');
  underline.style.transform='translateX(0)';
});


