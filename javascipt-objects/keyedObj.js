let users = [
  {id: 'john', name: "John Smith", age: 20},
  {id: 'ann', name: "Ann Smith", age: 24},
  {id: 'pete', name: "Pete Peterson", age: 31},
];

function groupById(users) {
    let rtn = {};
    for( let user of users) {
        rtn[user.id] = user;
    }

    return rtn;
};


let usersById = groupById(users);

console.log(usersById)