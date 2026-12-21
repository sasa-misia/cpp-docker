// Smallest program that proves the compiler, Boost and the debugger work.
#include <boost/version.hpp>
#include <iostream>
#include <map>
#include <string>

int main() {
    // set a breakpoint on the loop: the map is readable in the Variables panel
    const std::map<std::string, long> versions{{"C++", __cplusplus}, {"Boost", BOOST_VERSION}};
    for (const auto& [name, version] : versions) {
        std::cout << name << ": " << version << '\n';
    }
}
