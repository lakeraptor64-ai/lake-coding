#include <iostream>
using namespace std;

int main() {
  long long numbers[] = {10, 25, 30, 15, 20};
  int count = 5;
  long long sum = 0;

  for (int i = 0; i < count; i++) {
    sum = sum + numbers[i];
  }

  cout << "Total Sum: "<< sum << endl;
  return 0;
}
