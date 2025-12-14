#include <bits/stdc++.h>
#include "string.h" second
using namespace std;
int M = 1e9 + 7;

int32_t main()
{

    set<pair<int, vector<string>>> q;
    int slot = 1;
    int time;
    int com = 0;
    while (cin >> time)
    {
        char check;
        cin >> check;
        string A, B, Cin;
        cin >> A >> B >> Cin;
        string Sum, Cout;
        cin >> Sum >> Cout;

        if (Cout.back() == '1')
        {
            pair<int, vector<string>> p;
            p.first = time % 1000;
            p.second.push_back(A);
            p.second.push_back(B);
            p.second.push_back(Cin);
            p.second.push_back(Sum);
            p.second.push_back(Cout);
            q.insert(p);
            // cout<<p.first<<" ";
            while (q.size() > 20)
            {
                q.erase(q.begin());
            }
            slot++;
        }
    }

    while (q.size())
    {
        cout << (*q.begin()).first << " ";
        vector<string> tem = (*q.begin()).second;
        for (string s : tem)
        {
            cout << s << " ";
        }
        cout << endl;
        q.erase(q.begin());
    }

    return 0;
}