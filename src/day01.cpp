#include <bits/stdc++.h>
using namespace std;

int main() {
    // read from stdin (we'll redirect input/day01.txt)
	vector<string> lines;
    	string s;
    	while (getline(cin, s)) {
        	if (!s.empty())
            	lines.push_back(s);
    	}
	int dial = 50;
	int cnt = 0;
	while(!lines.empty()){
		s = lines.front();
		lines.erase(lines.begin());
		cout << s << "\n";
		int value = stoi(s.substr(1));
		cout << value << "\n";
		if(s[0] == 'L'){
			//dial = (dial - value) % 100;
			for(int i = 0; i < value; i++){
				dial = (dial - 1) % 100;
				if(dial == 0) cnt++;
			}
		}
		else{
			//dial = (dial + value) % 100;
			for(int i = 0; i < value; i++){
				dial = (dial + 1) % 100;
				if(dial == 0) cnt++;		
			}
		}
		//if(dial == 0) cnt++;	
	}
cout << "cnt: " << cnt << "\n";
return 0;
}

