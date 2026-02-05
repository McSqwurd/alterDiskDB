// Autehntication process - to be loaded into q process to provide autentication to access that process

// Table of usernames and password to be saved/used by .z.pw -> this may need defined elsewhere later
users:([] Username:                           
    (`userCharlie;`user2;`user3;`user13265;`user83755); 
    Password:
    ("password";"pass2";"pass3";"d3bnn02a";"nkvard7x"))

path:`:pass.txt                                                               / path for user credentials
path 0: ":" 0: users                                                          / Load file and save as table

/ Permanantly add a user to users table
.perm.Add:{[userN; pass]                                                      / Takes 2 arguments -> userN: username (string), pass: password (symbol)
    newT:("S*"; enlist ":") 0: path;                                          / Load file into memory as a table
    newT:newT upsert (userN; pass);                                           / Add new user account to table
    path 0: ":" 0: newT                                                       / Update password.txt file used for authenication
    }

// Permanantly remove a user to authentication table
.perm.Remove:{[userN]                                                         / Takes 1 argument -> userN: username (string)
    tab:("S*"; enlist ":") 0: path;                                           / Load file into memory as a table
    tab:delete from tab where Username=userN;                                 / Delete user from users tab
    path 0: ":" 0: tab                                                        / Update pass.txt file used for authentication 
    }

// Get nested list of valid usersnames and passwords
getValidUsers:{[]
    data:("SS"; enlist ":") 0: path;                                          / Getting valid credentials as table format 
    userL:exec Username from data;                                            / Getting list of valid usernames
    passL:exec Password from data;                                            / Getting list of valid passwords
    (userL; passL)                                                            / Returning nested list of both
    }

userL:getValidUsers[][0]                                                      / Getting list of valid usernames
passL:getValidUsers[][1]                                                      / Getting list of valid passwords

// Perform validation checks - FIX
.z.pw:{[userN; pass]
    $[(userN in userL) and ((`$pass) in passL); 1b; 0b]                       / Checking both username and password are valid  * CAN U CROSS USERNAME WITH OTHER PASSWORD?
    }

