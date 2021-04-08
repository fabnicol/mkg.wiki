awk  '/^.*gentoo-small.png.*$/ { print "![](../mkg/gentoo-small.png)\n  "; next;}  {print $0}' Home.md > Home2.md
sed -i 's/^.*github_.*png.*$/![workflow](..\/mkg\/github_workflow.png)/g' '5.-Troubleshooting,-Testing-and-Debugging.md'
cl=Home2.md
for i in {1..9}*.md
do 
echo "## $(sed -r -e 's/-/ /g' -e 's/.md//g' <<< $i)" > 0-${i}
echo "    " >> 0-${i}
echo "    " >> 0-${i}
cat $i >> 0-${i}
cl="${cl} 0-${i}"
done
echo "## 10. Frequently Asked Questions (FAQ)" >>  'Frequently-Asked-Questions-(FAQ)2.md'
cat 'Frequently-Asked-Questions-(FAQ).md' >> 'Frequently-Asked-Questions-(FAQ)2.md'
echo "    " >>  'Frequently-Asked-Questions-(FAQ)2.md'
echo "    " >>  'Frequently-Asked-Questions-(FAQ)2.md'
cl="${cl} Frequently-Asked-Questions-(FAQ)2.md"
echo "## 11. MKG Cheat Sheet" >  'MKG-Cheat-Sheet2.md'
tail -n +2 'MKG-Cheat-Sheet.md' >> 'MKG-Cheat-Sheet2.md'
echo "    " >>  'MKG-Cheat-Sheet2.md'
echo "    " >>  'MKG-Cheat-Sheet2.md'
cl="${cl} MKG-Cheat-Sheet2.md"

pandoc ${cl} -V margin-right=0.75cm -V margin-left=0.75cm -o wiki.pdf
rm Home2.md
rm 'Frequently-Asked-Questions-(FAQ)2.md'
rm 'MKG-Cheat-Sheet2.md'
git checkout '5.-Troubleshooting,-Testing-and-Debugging.md'
rm 0-*
