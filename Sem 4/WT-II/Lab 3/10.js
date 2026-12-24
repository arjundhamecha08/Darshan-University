let numbers = [1,2,3,4,5];
numbers.forEach((number)=>{
    console.log(number);
    
})

let square = numbers.map((number)=>{
    return number*number;
})

console.log(square);
