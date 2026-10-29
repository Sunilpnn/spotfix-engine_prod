"use client"

import {useState,useCallback,useEffect} from "react";
import {
  CommentDTO,
  TicketDTO,
  UserDTO,
  WardProposalDTO
} from "@/src/app/shared/docs";
import { FiHeart } from "react-icons/fi";


import {FiMessageSquare} from "react-icons/fi";
import { CommentResourceApi } from "@/src/app/shared/api";

interface PostCommentsCard {

  myTicket: number;

}
const MOCK_CURRENT_USER_ID = 1;
export default function PostCommentsCard({myTicket,}:PostCommentsCard){

const [isActive,setIsActive] = useState(false);
const [comments, setComments] = useState<CommentDTO[]>([]);
const [newCommentText, setNewCommentText] = useState("");

const commentApi = new CommentResourceApi();

/*
const commentObj : CommentDTO = {

title : newCommentText,
content: newCommentText,
createdDate:new Date(),
updatedDate:new Date(),
delete:false,
deletedDate:undefined,
ticket:{id :myTicket} as TicketDTO,
wardProposal: undefined,
user:{ id: MOCK_CURRENT_USER_ID } as UserDTO

    }
*/

const commentObj: CommentDTO = {
  title: newCommentText,
  content: newCommentText,
  createdDate: new Date(),
  updatedDate: new Date(),
  deleted: false,
  deletedDate: undefined,
  ticket: {
    id: myTicket,
    // Initialize required dates on the nested ticket object to satisfy the serializer:
    createdDate: new Date(),
    updatedDate: new Date(),
  } as TicketDTO,
  wardProposal: undefined,
  user: {
    id: MOCK_CURRENT_USER_ID,
    // Do the same for UserDTO if it also has date fields that throw an error:
    createdDate: new Date(),
  } as UserDTO
};



 const saveComment = async () => {


  try{

    const myComment =  await commentApi.createComment({commentDTO :commentObj,});

    console.log("Comment Saved" ,myComment);

    }catch(error){

        console.log("error to save",error);

        }
            }




const fetchComment = async()=> {

   try{

       const   allComments : CommentDTO[] = await commentApi.getAllComments({ticketIdEquals: myTicket,});
       setComments(allComments);

       }catch(error){

           console.log("Failed to fetch Data ",error);

     }
    };

useEffect(() => {

    if(isActive){

        fetchComment();

        }

    },[isActive,myTicket]);

return(

<div>

<button onClick ={() => setIsActive(!isActive)}>

<FiMessageSquare />

</button>



{isActive&&(
       <form onSubmit ={(e) => {
           e.preventDefault();
           void saveComment();
           }}>

       <div>
                   {comments.length > 0 ? (
                     comments.map((comment, index) => (
                       <p key={index}>{comment.title || "No Title"}</p>
                     ))
                   ) : (
                     <p>No comments yet</p>
                   )}
                 </div>

    <input value={newCommentText} onChange={(e) => setNewCommentText(e.target.value)}
      placeholder="Write a comment"
    />

    <button type="button" onClick={saveComment}>
      Save
    </button>
        <button type = "reset"> Clear </button>


        </form>

    )

}



</div>

 );


    }
