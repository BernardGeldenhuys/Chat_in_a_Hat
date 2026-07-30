<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="Chat_in_a_Hat.LoginPage" %> 
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />
    <!--CSS code for Login Page-->

<style >

body {  
       
    display: flex; 
    justify-content: center; 
    align-items: center; 
    min-height: 100vh; 
    background-image:url("Pictures/pic1hp.jpg"); 
    background-repeat: no-repeat;
    background-size: cover; 
    background-position: center;
    position: relative;
} 

form1{ 
    margin: 0; 
    padding: 0; 
    box-sizing: border-box;
    font-family: "Poppins", sans-serif;
    background-color:darkblue;
} 


.wrapper { 
    width: 420px; 
    background:transparent;  
    border: 2px solid rgba(255, 255, 255, .2);
    backdrop-filter: blur(20px); 
    box-shadow: 0 0 10px rgba(0,0,0,.2);
    color: white;  
    border-radius: 10px; 
    padding: 30px 40px; 
} 

.wrapper h1 { 
    font-size: 36px; 
    text-align: center;
} 

.wrapper .input-box {  
    position: relative; 
    width: 100%; 
    height: 50px; 
    margin: 30px 0;
} 


.input-box input { 
    width: 100%;  
    height: 100%; 
    background: transparent; 
    border: none; 
    outline: none;  
    border: 2px solid rgba(255, 255, 255, .2); 
    border-radius: 40px; 
    font-size: 16px; 
    color:white; 
    padding: 5px 8px 5px 5px;
    } 

.input-box input::placeholder{ 
    color: white;
}  

.input-box i{ 
    position: absolute; 
    right: 20px; 
    top: 50%;
    transform: translateY(-50%); 
    font-size: 20px;
}

.wrapper .btn { 
    width: 100%;  
    height: 45px; 
    background:midnightblue; 
    border: none; 
    outline: none; 
    border-radius: 40px;
    box-shadow: 0 0 10px rgba(0,0,0,.1); 
    cursor: pointer; 
    font-size: 21px; 
    color:white ; 
    font-weight:600;
}

.wrapper .register-link { 
    font-size: 20px; 
    text-align: center; 
    margin: 20px 0 15px; 
}

.register-link p a{ 
    color: white; 
    text-decoration: none; 
    font-weight: 600; 
} 
.register-link p a:hover { 
    text-decoration: underline;
}
</style>



<!--HTML code for Login Page -->
    <title>Login Page</title>
</head>
<body>
    <form id="form1" runat="server">
        <div> 
            <div class="wrapper">
        <form2 action="">  
            <h1>Login</h1> 

            <div class="input-box">  
                <input type="text" placeholder="Username" required="" />
                <i class='bx bxs-user'></i>
            </div> 

            <div class="input-box">  
                <input type="password" placeholder="Password" required=""/>
                <i class='bx bxs-lock-alt' ></i>
            </div> 
             
            <asp:Button ID="btnLog" runat="server"  class="btn" Text="Login" OnClick="btnLog_Click"/>
            
            <div class="register-link">  
                <p>Don't have an account? <asp:HyperLink ID="Registeration" runat="server" Text="Register" NavigateUrl="~/RegistrationPage.aspx"></asp:HyperLink></p>
            </div>
        </form2>
    </div>
        </div>
    </form>
</body>
</html> 



