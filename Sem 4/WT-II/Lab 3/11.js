let numbers = [50,60,70,80,9,10,90];

let filter = numbers.filter((number)=>{
    return number>=60
});

let find = numbers.find((number)=>{
    return number<50
})

console.log(filter);
console.log(find);

