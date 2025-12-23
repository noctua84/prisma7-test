import {prisma} from "../lib/prisma.js";


const Users = await prisma.user.findMany()
console.log(Users)