<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.ac.esi.gameverse.model.Mod" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>GameVerse Academy — Mods</title>

    <style>

        /* bouton ajouter */
        .add-btn{
            background:#66c0f4;
            color:#fff;
            border:none;
            padding:10px 15px;
            border-radius:4px;
            cursor:pointer;
            font-weight:bold;
        }

        .add-btn:hover{
            background:#417a9b;
        }

        /* actions buttons */
        .actions{
            margin-top:12px;
            display:flex;
            gap:10px;
        }

        /* modifier */
        .edit-btn{
            flex:1;
            background:#5cb85c;
            border:none;
            padding:6px;
            color:white;
            border-radius:4px;
            cursor:pointer;
        }

        .edit-btn:hover{
            background:#4cae4c;
        }

        /* supprimer */
        .delete-btn{
            flex:1;
            background:#d9534f;
            border:none;
            padding:6px;
            color:white;
            border-radius:4px;
            cursor:pointer;
        }

        .delete-btn:hover{
            background:#c9302c;
        }
        body{
            font-family: Arial, sans-serif;
            background:#171A21;
            color:#c7d5e0;
            margin:0;
        }

        /* container like steam library */
        .container{
            width:90%;
            margin:auto;
            padding-top:30px;
        }

        h1{
            color:#66c0f4;
            margin-bottom:30px;
        }

        /* grid layout */
        .mods-grid{
            display:grid;
            grid-template-columns:repeat(auto-fill,minmax(220px,1fr));
            gap:20px;
        }

        /* mod card */
        .mod-card{
            background:#1b2838;
            border-radius:6px;
            overflow:hidden;
            box-shadow:0 2px 10px rgba(0,0,0,0.5);
            transition:transform 0.2s, box-shadow 0.2s;
        }

        /* hover effect like steam */
        .mod-card:hover{
            transform:scale(1.03);
            box-shadow:0 6px 20px rgba(0,0,0,0.8);
        }

        /* image placeholder */
        .mod-image{
            height:120px;
            background:linear-gradient(135deg,#66c0f4,#2a475e);
        }

        /* content */
        .mod-content{
            padding:12px;
        }

        .mod-title{
            font-size:16px;
            font-weight:bold;
            color:#ffffff;
            margin-bottom:6px;
        }

        .mod-meta{
            font-size:13px;
            color:#8f98a0;
        }

        .downloads{
            margin-top:8px;
            color:#66c0f4;
            font-size:13px;
        }

        /* RESET */
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        /* BODY */
        body{
            font-family: "Segoe UI", Arial, sans-serif;
            background:#171a21;
            color:#c7d5e0;
        }

        /* HEADER USER */
        .user-info{
            display:flex;
            align-items:center;
            gap:10px;
            padding:15px 5%;
            background:#1b2838;
            border-bottom:1px solid #2a475e;
        }

        .user-info span{
            font-weight:500;
        }

        /* LOGOUT BUTTON */
        .logout-btn{
            margin:15px 5%;
            background:#d9534f;
            border:none;
            padding:8px 15px;
            color:white;
            border-radius:4px;
            cursor:pointer;
        }

        .logout-btn:hover{
            background:#c9302c;
        }

        /* CONTAINER */
        .container{
            width:90%;
            margin:auto;
            padding-top:20px;
        }

        /* HEADER FLEX */
        .container-header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:25px;
        }

        /* TITLE */
        h1{
            color:#66c0f4;
            font-size:28px;
        }

        /* ADD BUTTON */
        .add-btn{
            background:linear-gradient(135deg,#66c0f4,#417a9b);
            border:none;
            padding:10px 18px;
            border-radius:5px;
            color:white;
            font-weight:bold;
            cursor:pointer;
            transition:0.3s;
        }

        .add-btn:hover{
            transform:scale(1.05);
            box-shadow:0 0 10px #66c0f4;
        }

        /* GRID */
        .mods-grid{
            display:grid;
            grid-template-columns:repeat(auto-fill,minmax(240px,1fr));
            gap:25px;
        }

        /* CARD */
        .mod-card{
            background:#1b2838;
            border-radius:8px;
            overflow:hidden;
            position:relative;
            transition:0.3s;
        }

        /* HOVER EFFECT */
        .mod-card:hover{
            transform:translateY(-5px);
            box-shadow:0 10px 25px rgba(0,0,0,0.8);
        }

        /* IMAGE */
        .mod-image{
            height:140px;
            background:linear-gradient(135deg,#66c0f4,#2a475e);
        }

        /* CONTENT */
        .mod-content{
            padding:15px;
        }

        .mod-title{
            font-size:17px;
            font-weight:bold;
            color:#fff;
            margin-bottom:8px;
        }

        .mod-meta{
            font-size:13px;
            color:#8f98a0;
        }

        .downloads{
            margin-top:10px;
            color:#66c0f4;
            font-size:13px;
        }

        /* ACTION BUTTONS */
        .actions{
            margin-top:15px;
            display:flex;
            gap:10px;
        }

        /* EDIT BUTTON */
        .edit-btn{
            flex:1;
            background:#5cb85c;
            border:none;
            padding:7px;
            border-radius:4px;
            color:white;
            cursor:pointer;
            transition:0.2s;
        }

        .edit-btn:hover{
            background:#4cae4c;
            transform:scale(1.05);
        }

        /* DELETE BUTTON */
        .delete-btn{
            flex:1;
            background:#d9534f;
            border:none;
            padding:7px;
            border-radius:4px;
            color:white;
            cursor:pointer;
            transition:0.2s;
        }

        .delete-btn:hover{
            background:#c9302c;
            transform:scale(1.05);
        }

        /* RESPONSIVE */
        @media (max-width:600px){
            .container-header{
                flex-direction:column;
                gap:15px;
                align-items:flex-start;
            }
        }

    </style>
</head>

<body>

<div class="user-info">
    <i class="bi bi-person-circle"></i>
    <span>
<%= session.getAttribute("user") != null

        ? session.getAttribute("user") : "Visiteur" %>

</span>
</div>
<form action="<%= request.getContextPath() %>/LogoutController" method="post">
    <button type="submit" class="logout-btn">

        <i class="bi bi-box-arrow-right"></i> Déconnexion

    </button>

</form>

<div class="container">

    <div class="container-header">
        <h1>Mods Library</h1>

        <form action="<%= request.getContextPath() %>/ModSubmitController" method="get">
            <button class="add-btn">+ Ajouter Mod</button>
        </form>
    </div>
</div>

    <%
        List<Mod> mods = (List<Mod>) request.getAttribute("mods");
    %>

    <div class="mods-grid">

        <% for(Mod mod : mods){ %>

        <div class="mod-card">

            <div class="mod-image"></div>

            <div class="mod-content">

                <div class="mod-title">
                    <%= mod.getTitle() %>
                </div>

                <div class="mod-meta">
                    Category: <%= mod.getCategory() %>
                </div>

                <div class="mod-meta">
                    Author: <%= mod.getAuthor() %>
                </div>

                <div class="downloads">
                    ⬇ <%= mod.getDownloads() %> downloads
                </div>

                <div class="actions">

                    <!-- Modifier -->
                    <form action="<%= request.getContextPath() %>/ModController" method="get">
                        <input type="hidden" name="id" value="<%= mod.getId() %>">
                        <button class="edit-btn">Modifier</button>
                    </form>

                    <!-- Supprimer -->
                    <form action="<%= request.getContextPath() %>/ModController" method="post"
                          onsubmit="return confirm('Supprimer ce mod ?');">
                        <input type="hidden" name="id" value="<%= mod.getId() %>">
                        <input type="hidden" name="action" value="delete">
                        <button class="delete-btn">Supprimer</button>
                    </form>

                </div>

            </div>

        </div>

        <% } %>

    </div>



</body>
</html>