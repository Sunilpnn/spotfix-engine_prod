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
const [updatedText,setUpdatedText] = useState("");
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



let commentContent;

if (comments.length > 0) {
  commentContent = comments.map((comment, index) => (
    <div key={comment.id || index} className="comment-card">
      {/* Use property access instead of Java getter methods */}
      <p>{comment.user?.firstName || comment.user?.login || "No Name"}</p>
      <p>{comment.title || "No Title"}</p>


<button
        type="button"
        onClick={() => comment.id && deleteComment(comment.id)}
        className="text-red-500 text-sm"
      >
        Delete
      </button>

<input type ="text" value= {updatedText}  placeholder= "update"
onChange = {(e) => setUpdatedText(e.target.value)}/>

<button type="button" onClick={() => comment.id && editComment(comment.id, updatedText)}>
  save change
</button>

    </div>



  ));
} else {
  commentContent = <p>No comments yet</p>;
}


 const deleteComment = async (id:number) => {


try{
    const  myCommentDelete = await commentApi.deleteComment({id});

     console.log(myCommentDelete);
     setComments(prevComments => prevComments.filter(comment => comment.id !== id));
    }catch(error){

        console.log("Cant delete the comment", error );


        }



 }


const editComment = async (id :number,updatedText:string) =>{


const updatedCommentObj: CommentDTO = {
  id :id,
  title: updatedText,
  content: updatedText,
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

    try{

        const updatedComment  = await commentApi.updateComment({id :id ,commentDTO:updatedCommentObj});

await fetchComment();

    setUpdatedText("");


        }catch(error){

            console.log("failed to  edit ",error);

            }


    }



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
                  {commentContent}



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
