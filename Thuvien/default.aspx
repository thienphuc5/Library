<%@ Page Title="Home page" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="Thuvien._default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <div class="container">
        <div class="row">
            <div id="demo" class="carousel slide" data-ride="carousel">
                 <!-- Indicators -->
                <ul class="carousel-indicators">
                    <li data-target="#demo" data-slide-to="0" class="active"></li>
                    <li data-target="#demo" data-slide-to="1"></li>
                    <li data-target="#demo" data-slide-to="2"></li>
                </ul>

                <!-- The slideshow -->
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="SlideImg/lms1.png" alt="Los Angeles">
                    </div>
                    <div class="carousel-item">
                        <img src="SlideImg/lms2.jpg" alt="Chicago" width="1000" height="575">
                    </div>
                    <div class="carousel-item">
                        <img src="SlideImg/lms3.jpg" alt="New York" width="1000" height="575">
                    </div>
                </div>
                 <!-- Left and right controls -->
                <a class="carousel-control-prev" href="#demo" data-slide="prev">
                    <span class="carousel-control-prev-icon"></span>
                </a>
                <a class="carousel-control-next" href="#demo" data-slide="next">
                    <span class="carousel-control-next-icon"></span>
                </a>

            </div>
        </div>
     </div>

      <div class="row">
            <div class="col-sm-12">
               <h2>EXPLORE THE WORLD OF KNOWLEDGE</h2>
                <h5>Updated on March 15, 2025</h5>
                <div class="fakeimg">Illustration Image</div>
                <p>Welcome to our Library Management System!</p>
                <p>Discover thousands of books, from novels and scientific works to research materials. Join now to experience seamless book borrowing and efficient account management.</p>
                <br>
                <h2>YOUR GATEWAY TO LEARNING</h2>
                <h5>Updated on March 20, 2025</h5>
                <div class="fakeimg">Illustration Image</div>
                <p>Start your reading journey today!</p>
                <p>Our Library Management System offers a user-friendly platform to browse, borrow, and manage your favorite books. Dive into a world of knowledge with just a few clicks!</p>
            </div>
        </div>

     <%-- <div class="row">
            <div class="container">
                <div class="row">
                    <div class="col-sm-4">
                        <div class=" panel panel-primary">
                            <div class="panel-heading">BLACK FRIDAY DEAL</div>
                            <div class="card-body">
                                <img src="https://placehold.it/150x80?text=IMAGE" class="img-responsive" style="width: 100%" alt="Image">
                            </div>
                            <div class="panel-footer">Buy 50 mobiles and get a gift card</div>
                        </div>
                    </div>
                    <div class="col-sm-4">
                        <div class=" card panel panel-danger">
                            <div class="panel-heading">BLACK FRIDAY DEAL</div>
                            <div class="card-body">
                                <img src="https://placehold.it/150x80?text=IMAGE" class="img-responsive" style="width: 100%" alt="Image">
                            </div>
                            <div class="panel-footer">Buy 50 mobiles and get a gift card</div>
                        </div>
                    </div>
                    <div class="col-sm-4">
                        <div class="panel panel-success">
                            <div class="panel-heading">BLACK FRIDAY DEAL</div>
                            <div class="card-body">
                                <img src="https://placehold.it/150x80?text=IMAGE" class="img-responsive" style="width: 100%" alt="Image">
                            </div>
                            <div class="panel-footer">Buy 50 mobiles and get a gift card</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>--%>
</asp:Content>
