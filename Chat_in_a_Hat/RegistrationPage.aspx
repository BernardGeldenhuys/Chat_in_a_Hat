<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrationPage.aspx.cs" Inherits="Chat_in_a_Hat.RegistrationPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml"> 
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />  
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>

<head runat="server"> 


<!--CSS Code for the Registration Page--> 

<style >   
    
body { 
        background-image:url("Pictures/pic1hp.jpg"); 
        background-position: center;
        background-repeat: no-repeat;
        background-size: cover;
        position: relative;   
        min-height: 100vh;
}

form1
{ 
    margin: 0; 
    padding: 0; 
    box-sizing: border-box;  
    font-family: "poppins", sans-serif; 
    background-color:lightblue;
}
.container 
{ 
    display:flex; 
    justify-content: center; 
    align-items: center; 
    min-height: 100vh;
} 

.form2-box 
{ 
    position: relative; 
    width: 400px; 
    height:550px; 
    border:2px solid white; 
    border-radius:20px; 
    backdrop-filter: blur(15px); 
    display: flex; 
    justify-content:center; 
    align-items:center; 
} 

.form2-box h2 
{ 
    color:white; 
    text-align: center; 
    font-size: 32px; 
} 

.form2-box .input-box 
{ 
    position:relative; 
    margin: 30px 0; 
    width: 310px; 
    border-bottom: 2px solid white; 
} 

.form2-box .input-box input 
{ 
    width: 100%; 
    height: 45px; 
    background: transparent; 
    border: none; 
    outline:none; 
    padding: 0 20px 0 5px;  
    color:white; 
    font-size: 16px;   
}  

i
{  
  position:absolute;  
  color: white; 
  top:13px; 
  right:0; 
}
input::placeholder 
{ 
    color:white; 
} 

.button 
{ 
    color:white; 
    background-color:rgb(19,33,62); 
    width:100%;  
    height: 50px; 
    border-radius:5px; 
    outline: none; 
    border: none; 
    font-size: 17px; 
    cursor: pointer;
    box-shadow: 3px 0 10px black; 
    text-align: center;
}  

.group 
{ 
    display:flex; 
    justify-content: space-between;  
} 

.group span a  
{
     color:white; 
     position:relative; 
     top:  15px; 
     text-decoration: none; 
     font-weight: 500; 
     
}

.group a:focus 
{ 
    text-decoration: underline; 

}
 

.group span Login  
{
     color:white; 
     position:relative; 
     top:  15px; 
     text-decoration: none; 
     font-weight: 500; 
     
}

.group Login:focus 
{ 
    text-decoration: underline; 

}

</style>


<!--HTML code for the Registration Page-->

    <title>Registration Page</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="container"> 
        <div class="form2-box">  
               <form2 action="" name="Formfill" onsubmit="return validation()" >  
                <h2>Register</h2>  
                <p id="result"></p>
                <div class="input-box">
                    <i class='bx bxs-user' ></i>
                  <input type="text" name="Username" placeholder="Username" required="" />
                </div> 

                <div class="input-box">
                    <i class='bx bxs-envelope' ></i>
                    <input type="email" name="Email" placeholder="email@gmail.com" required="" />
                </div> 

                <div class="input-box">
                    <i class='bx bxs-lock-alt'></i>
                    <input type="password" name="Password" placeholder="Password" required="" />
                </div> 

                <div class="input-box">
                    <i class='bx bxs-lock-alt'></i>
                    <input type="password" name="cPassword" placeholder="Confirm Password" required="" />
                </div> 
                <div class="button"> 
                    <asp:Button ID="btnReg" runat="server"  class="button" Text="Register" OnClick="btnReg_Click"/>
                </div>
                
                <div class="group">
                    <span> <a href="#">Forget-Password</a></span>
                    <span><asp:HyperLink ID="HyperLink1" runat="server" Text="Login" NavigateUrl="~/LoginPage.aspx"></asp:HyperLink></span>
                </div> 
            
               </form2>
        </div>  
                
     </div> 

        </div>
    </form> 
 
</body>
</html>


