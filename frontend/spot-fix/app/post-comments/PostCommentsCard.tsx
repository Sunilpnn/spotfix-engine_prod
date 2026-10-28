"use client"

import {useState,useCallback} from "react";


import { FiHeart } from "react-icons/fi";
import {CommentsResourceApi} from "@/src/app/shared/api/apis";
import {CommentDTO}  from "@/src/app/shared/docs";
import {FiMessageSquare} from "react-icons/fi";




export default function PostCommentsCard({myTicket,}:PostCommentsCard){

const [isActive,setIsActive] = useState(false);
const [comments ,setMyComments] = useState("");

const handleSubmit =  useCallback((e) =>{

        e.preventDefault();

      },[]);


return(

<div>

<button onClick ={() => setIsActive(!isActive)}>

<FiMessageSquare />

</button>

{isActive&&(

       <form onSubmit ={handleSubmit}>


        <input type = "text"  name = "name" placeholder = "write a comment" onChange ={(e) => setMyComments(e.target.value) }/>
        <button type = "submit"> Save </button>
        <button type = "reset"> Clear </button>


        </form>

    )

    }



</div>

 );


    }