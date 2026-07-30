<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WelcomePage.aspx.cs" Inherits="Chat_in_a_Hat.WelcomePage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    
 <!--CSS code for the Welcome Page-->
<style>
body { 
        background-image:url("Pictures/pic1hp.jpg"); 
        height: 100vh;
        background-position: center;
        background-repeat: no-repeat;
        background-size: cover;
        position: relative;
}

*{ 
    padding: 0; 
    margin: 0; 
    box-sizing: border-box;
}

header { 
    width: 100%; 
    height: 100vh;
    background-size: cover;
    font-family: 'Poppins', san-serif;
}

nav { 
    width: 100%; 
    height: 100px;  
    color: White; 
    display: flex; 
    justify-content: space-around; 
    align-items: center;
} 

.logo { 
    font-size: 2em; 
    letter-spacing:2px; 
} 

.menu a{ 
  text-decoration: none; 
  color: white; 
  padding: 20px 30px;  
  font-size: 40px; 
} 

.menu a:hover { 
    border: 1px solid rgb(2, 2, 69); 
    background: transparent;
}

.login a { 
    text-decoration: none; 
    color: white; 
    padding: 20px 30px;  
    font-size: 35px;  
    justify-content: space-between; 
    background: transparent;
    border-radius: 1px;
}   

.login a:hover { 
    background:transparent; 
}

.h-text { 
    position: absolute; 
    top: 50%; 
    left:50%; 
    max-width: 650px;
    transform: translate(-50%,-50%); 
    text-align: center; 
    color: white;
} 

.h-text span { 
    letter-spacing: 5px;
} 

.h-text h1 { 
    font-size: 3.0rem; 
} 

.h-text a { 
    text-decoration: none; 
    background: transparent; 
    left:45%;
    border-radius: 1px;
    padding: 10px 20px; 
    color: white; 
    letter-spacing: 5px; 
    transition:0.4s;
    font-size: 30px;
} 

.h-text  a:hover {  
    border: 1px solid white;
    background:transparent; 
}
</style>


<!--HTML code for the Welcome Page -->
<title>Chat in a Hat</title>
</head>
<body> 
    <form id="form1" runat="server">
        <div> 
            <header> 
      <nav>  
        <div class="logo">Chat Lounge </div> 
        <div class="menu">  
            <a href="#">Chat in a Hat</a>
        </div>
        <div class="login">  
            <asp:HyperLink ID="Login" runat="server" Text="Login" NavigateUrl="~/LoginPage.aspx"></asp:HyperLink>
            <asp:HyperLink ID="Registration" runat="server" Text="Register" NavigateUrl="~/RegistrationPage.aspx"></asp:HyperLink>
        </div>
      </nav> 

      <section class="h-text">  
        <span>Welcome to Chat in a Hat</span> 
        <h1>A space to chat with your friends</h1> 
        <br/> 
        <asp:HyperLink ID="Login2" runat="server" Text="Login to Start" NavigateUrl="~/LoginPage.aspx"></asp:HyperLink>
      </section>
    </header>
        </div>
    </form> 
</body>
</html>