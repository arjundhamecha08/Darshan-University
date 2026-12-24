const path = require('path');

// Lab 5.1
console.log("\n========== Lab 5.1 ==========");

console.log("Directory Name: "+path.dirname(path.resolve()))
console.log("File Name: ",path.basename(path.resolve()));
let fnm = __filename.split('.');
console.log("Extension: "+path.extname("/folder/subfolder/file.txt"));
// console.log("Path: ",);

console.log("\n========== Lab 5.2 ==========");
//Lab 5.2
console.log("Join :(arjun, documents, project): --> "+
    path.join("arjun", "documents", "project")
);

//Lab 5.3
console.log("\n========== Lab 5.3 ==========");
console.log("Normalize (//folder//subfolder////file.txt): --> "+
    path.normalize("//folder//subfolder////file.txt")
);

//5.4
console.log("\n========== Lab 5.4 ==========");
console.log("PATH ABSOLUTE OR RELATIVE: --> "+
     (path.isAbsolute("//folder/subfolder/file.txt") ? "ABSOLUTE" : "RELATIVE")
) 

//5.5
console.log("\n========== Lab 5.5 ==========");
console.log(
    "Absolute Path: --> " + 
    (path.resolve('folder','subfolder','app.js'))
);

//5.6
console.log("\n========== Lab 5.6 ==========");
const os = require('os');
console.log("OS NAME: "+os.type());
console.log("OS RELEASE_VERSION: "+os.release());
console.log("OS PLATFORM: "+os.platform());
console.log("OS ARCHITECTURE: "+os.arch());

//5.7
console.log("\n========== Lab 5.7 ==========");
console.log("Total Memory: "+((os.totalmem)/(1024*1024*1024)).toFixed(2)+"GB");
console.log("Free Memory: "+((os.freemem)/(1024*1024*1024)).toFixed(2)+"GB");

//5.8
console.log("\n========== Lab 5.8 ==========");
console.log(`User ID: ${os.userInfo().uid}`);
console.log(`User Name: ${os.userInfo().username}`);
console.log(`User GID: ${os.userInfo().gid}`);
console.log(`User HOMEDIR: ${os.userInfo().homedir}`);
console.log(`User SHELL: ${os.userInfo().shell}`);

console.log("\n========== Lab 5.9 ==========");
const uptimeSecond = os.uptime();
console.log(`Uptime in second ${(uptimeSecond/3600).toFixed(2)}`);

const cpus = os.cpus()
console.log("\n========== Lab 5.10 ==========");
console.log(`Number of CPU cores: ${cpus.length}`);
console.log(`Model name of each core:`)
cpus.forEach((e) => console.log((e.model)));

console.log("\n");

const net = os.networkInterfaces()
// console.log(net);

console.log(`WIFI Address :${net["Wi-Fi"][0]["address"]}`);
console.log(`WIFI Netamsk :${net["Wi-Fi"][0]["netmask"]}`);
console.log(`WIFI Family :${net["Wi-Fi"][0]["family"]}`);
console.log(`WIFI Mac Address :${net["Wi-Fi"][0]["mac"]}`);

// for(i in net["Wi-Fi"]){
//     console.log(i)
// }
// console.log(`Network interface details:`);
// console.log(net);


