**general and misc Notes** 

- cloned repo's are exact copies of the original

- you cannot publish an empty repository
- before you push all changes are local in .git folder (may be hidden)
- pushing to origin sends changes to the server/remote copy

- commits are records/checkpoints within the .git folder on your local device
- after a push only you and the server know what changes have been made, others must fetch
- fetching asks the server for the latest version of a file, allows you to see and compare newest version to old
- a pull brings the fetched changes from the remote repository into your local branch

- the md in readme.md stands for markdown

- a conflict is when a change exists on the branch you are in but does not exist on your local repo as you make changes (always evaluate changes before resolving a conflict)
- When working with different branches, you can create a merge commit back into the main branch. This saves the merge to your local repo.
    - option to compare
    - option to stash: maintaining changes and saves them so you can view changes coming in first
    - option to merge: merge with your changes or the changes coming in
    - option to resolve with both or none and get rid of all changes

- squash/ing                taking commits, staking them and then like a can squash it, and it leaves you see the top and bottom commit
                            the repo cannot be set back to previous commits nor can prev commits be viewed

- private vs public repo                    private can only be edited by collaborators

- a remote repository exists anywhere other than your local device

- 2 ways to check if where you are is a git repo, run git status, run ls -a to look for a .git folder

- '#' is a hashtag, *octothorpe*, pound sign, number sign, sharp

- whoami returns who is logged in

- servers are like cattle you can spin them up and kill them whenever you need to and you control what they do

- apt or aptitude is the case package manager for Debian

- yum is the package manager for CentOS or RHEL (red)

- history command includes all the commands a user has run in the current terminal session


**git hub desktop/git bash commands***********************************************************************************************  

- to set up an .html file use '!' then hit tab

- a branch can be developed independently and you can make branches on branches and merge them back into your main branch
- when merging branches, go to branch you want merged into and select the branch you want to merge

.gitignore                    will be a hidden folder

man _command_                displays help information and variations of command as well as summary of what command does (use q to get out of page)

pwd                           the directory you are currently in (print working directory) (tilda represents home directory)

cd                            takes you to your home directory
cd _directory name_           change directory
cd ..                         moves out of and back one directory

ls                            list the files and directories within the current directory
ls -a                         same thing as the ls command but also shows hidden files as well
ls -l                         displays extended information for files not including hidden files in alphabetical order 
ls -lr                        same as -l but is displayed in reverse alphabetical
ls -lt                        displays extended information like -l but displays with the most recently modified at the top
ls -la                        the long version of displaying all files and their information information including hidden in alphabetical order
ls -ltr                       displays files permissions and information based on modification time, oldest files at the top

    r:read - 4 
    w:write - 2
    x:execute - 1
     ___________   _______________   ____________   there are 3 positions for permision groups
      **OWNER**    **OWNER GROUP**    **WORLD**

chmod 777 _fileName_                    gives everyone the abilty to r w and x the file named (cant chmod a file that is root as a user)
sudo chmod 777 _fileName_               a way to chmod files that are owned by root as a non root
sudo chown _owner_:_group_ _file_       allows you to change the owner of a prev root owned file
chown _username_ _filename_             may need to use sudo but it will transfer ownership of filename to username

curl https:// ......                  allows you to take information from other domains

clear                                clears the screen of all text
up-arrow                             shows you previously used commands
&&                                   lets you chain 2 commands together

mkdir _dirName_                      creates a directory with the provided name
touch _fileName_                     creates and empty file of name provided but does not open it
echo "_word_"                        simply outputs word
nano _fileName.txt_                  built in text editor that creates or opens the file name listed
    - CTRL x (exit)
    - y then enter

cat _fileName_                       displays the full file listed
cat *                                displays all file content
head _fileName_                      shows the first 10 lines of the file listed   
tail _fileName_                      shows the last 10 line of the file listed

rm _fileName_                        removes that file
rm -r _dirName_                      is used to remove a directory and all the files within it
rmdir                                deletes directory only if it is empty

git status                          displays current branch, shows changes to be staged or currently staged, checks if you are up to date
git init -b  _branchName_           creates a new repo with the default branch named based on name inputed
git add _fileName_                  stages the individual file named
git add *                           stages all files
git commit -m "_message"            commit and commit message denoted by the -m (can commit one at a time by using file name)
git log                             shows commit history
git clone _SSH_                     clones a repo using the SSH key
git push                            uploads all commits and changes to the remote repository

git branch _name_                       creates a new branch of the name specified
git checkout _branchName_               creates and goes into the new branch of name provided
git checkout -b _bName_                 creates and goes into new branch of specified name

git branch -m _oldName_ _newName_       renames a branch specified with a specified new name
mv _oldName_ _newName_                  used to rename directory or files     
cp _fileName1_ _fileName2_              creates a copy of the file listed to the 2nd name listed
mv _file.txt_ _dirName_/_file.txt_      moves a file into a directory of your choosing (can rename file by using its  new name after the '/')

sudo apt-get install __(git for example)__
sudo apt-get update                     (do this before every install)
sudo                                    switch user and do, if you do not specify user it will change to root

_file1_ >> _file2_                      file redirection sends file1 into the specified file2 (>> creates a file and appends information)
_file1_ > _file2_`                      single alligator creates and overwrites file2

grep -l "_word_" *                      searches and returns instances of that word in the names of files (returns files that it shows up in)  
grep "_word_"  *                        same results as -l but it shows the key term that is located in each specific file
grep -lr                                adds recursion to the grep so that it can look through directories  
grep -irl                               searches all files in a users home directory and sub dirs while ignoring case sensititvity and returns the name of file not line
grep -r                                 command used to search the current home directory and sub directories for case sensitive word 
- - - - - # can also include the file name at the end of the command - - - - 

ls | grep _word_                       (we send the results of the ls to the grep search)  '|' is called a pipe and return all files that contain "_word_"
                                      -can pipe and file redirect in the same line _ls | grep >> file.txt_
ls -l | grep -r _keyWord_               searches directory and all included files for keyword

sort -r _fileName_                      reverses the content of a file and if > is used a file is created for reversed content
sort _filename_                         sorts a files content alphabeticaly

awk                                    is a query language, 
awk '{print $_columnNum_}'             isolates one column
top | awk "{print $2}"                 all the names of files currently running (just one column) (can do $2, $4 or other column numbers)
top                                    shows information for all running processes 
top | grep root >> root.log            sends information from top to a file
awk '/_word_/ {print}' _fileName_      returns the line that the word specified is on

sed                                    lets you go into a file and replace contents within that file but not permanently
sed 's/_ogWord_/_replacement_/g' _file_  goes into the file specified and replaces og word with the replacement at all occurences (g means global instance)
                                        - does not keep changes must send to another file
sed -i -e                                 replaces desired output in current file 


**.json object formats**
[
    {"firstname":"Bart,"lastname":"simpson","email":"something@gmail.com"},
    {_next object_}
]


six commands that can be used to view the contents of a file
- nano
- cat
- head
- tail
- vim
- vi
- echo






**GCP/scripting notes** ***********************************************************************************

- elasticity is the ability to increase or decrease in size or performance (resources) based upon need of the business

- every shell script starts with a sha bang #! /bin/bash
- to run a shell script use ./_name of file/script_ _parameters_
- must use at least **chmod 744 _fileName_** before you can run any script

- e2 micro is cheapest due to low amounts of physical resources
- screen capturing does not affect cost
- distance adds more cost (the west) cheapest is in Las Vegas
- green check means its costing money


_variable example_ 
name="levi spellmeyer"
firstname=levi 

firstnumber=1     secondnumber=2      
echo $firstnumber+$secondnumber           - displays 1+2 because its not actual doing calculations

echo "$name" or echo '$name'                     - displays the value stored in name

firstname = levi  _( will give an error )_     - is white case sensitive
Hello $1                                       - where the $1 takes in one parameter when you ./filename var    var is the same thing as $1

read -p "the prompt: " _data type/ var name_      - taking input from a prompt, the -p is for taking in input on same line

echo "the prompt"                                - takes input on the next line after the prompt is given
read _datatypeName_

./filename parameters
bash filename parameters                            - different ways to run a bash shell script
sh filename parameters

**loops** *************************************************************************************************

if [ $1 = "value" ]; then                             - if first parameter equals the compared string; then
else                                                    - if else statements always end with a fi
fi     

-eq                                 - checks if 2 int are equal
-gt                                 - greater than
-lt                                 - less than
-ge                                 - greater than or equal
-le                                 - less than or equal
-ne                                 - not equal to

# parameters sent to a script that does not need them, the parameters will be ignored

.       - can add > or >> to the end of a line to send the results to the respective file

.       - epoch time is calculated by the number of seconds since 1970 is
.       - date > $1 where 1 is the parameter of a file, will display date in day month time year format
.       - date +%Y %b %m       displays time in year month day


cat peppers.json | jq .[1].PepperName            - takes output of .json and turns it into an array where [1] is the index and .peppername is a specific value
jq -r                                            - the -r removes all quotes etc
cat file.json | jq lenght                        - returns the length of the array
jq is .json specific

while [ "$intCurrent" -lt "$intLength" ]        - simple format of a while loo[]
do
    command
    command
    command
    ((intCurrent++))
done

cut -c -#   gives you the number of characters from the beginning