REM This is a comment that describes the script's purpose
echo My name is bob!
mkdir BatchTest
cd BatchTest
echo Now in Directory: %cd%
echo This is an example file > example.txt 
@REM the above code creates example.txt, with the text This is an example file inside the text file
dir BatchTest > directory_list.txt 
copy example.txt C:\Cache
del example.txt C:\Cache
if exist directory_list echo "The file directory_list.txt is present!"
pause
schtasks /create /tm "OpenNotepad" /tr "notepad.exe"/sc weekly /d MON /st 09:00
cmd /c color 1E