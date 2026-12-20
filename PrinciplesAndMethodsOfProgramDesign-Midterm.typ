#set text(lang: "zh", region: "cn")
#import "template.typ": *
#set text(font: (font-en, font-song))
#show strong: set text(font: (font-en, font-hei), weight: "regular")
#show emph: text.with(font: (font-en, font-kai), style: "normal")
#show: frame-style(styles.hint)
#show: ilm.with(
  title: [C++ 期中语法速查],
  author: "Closure",
  chapter-pagebreak: false,
  raw-text: (
    custom-font: ("JetBrains Mono", "Noto Sans SC"),
  ),
  figure-index: (enabled: true),
)
#set math.equation(numbering: none)

= 字符串 `std::string`

头文件：`#include <string>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `string s;` | 默认构造空字符串 |
  | `string s(n, c);` | `n` 个字符 `c` 构成的字符串 |
  | `s.length()` / `s.size()` | 返回字符个数（`size_t`） |
  | `s.empty()` | 是否为空 |
  | `s[i]` | 下标访问（不检查越界） |
  | `s.front()` / `s.back()` | 访问首/尾字符 |
  | `s.substr(pos, len)` | 从 `pos` 截取 `len` 个字符 |
  | `s.find(sub)` | 查找子串，返回起始下标；失败返回 `string::npos` |
  | `s.find(sub, pos)` | 从 `pos` 开始查找 |
  | `s.rfind(sub)` | 从末尾反向查找 |
  | `s.append(str)` / `s += str` | 末尾追加 |
  | `s.insert(pos, str)` | 在 `pos` 处插入 |
  | `s.erase(pos, len)` | 从 `pos` 删除 `len` 个字符 |
  | `s.replace(pos, len, str)` | 替换指定范围为 `str` |
  | `s.clear()` | 清空字符串 |
  | `s1 + s2` | 拼接，返回新字符串 |
  | `stoi(s)` / `stol(s)` / `stod(s)` | 字符串转 int / long / double |
  | `to_string(val)` | 数值转字符串 |
]

= I/O 输入输出

=== 标准 I/O `<iostream>`

头文件：`#include <iostream>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `cin >> var;` | 跳过前导空白（空格/`\t`/`\n`），读取到下一个空白为止；*不消耗*结尾的空白（留在缓冲区） |
  | `getline(cin, s)` | 从当前位置读到 `\n`（*含*行内空格），*消耗并丢弃* `\n`，不存入 `s` |
  | `cin.ignore()` | 从缓冲区丢弃 1 个字符（通常用来吃掉 `>>` 残留的 `\n`） |
]

#warning[`>>` 读完后*不消耗*结尾空白；`getline` 读完后*消耗* `\n`。混用时务必在两者之间插入 `cin.ignore()`。]

=== 文件 I/O `<fstream>`

头文件：`#include <fstream>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `ifstream fin("file.txt");` | 打开文件（只读） |
  | `ofstream fout("file.txt");` | 创建/覆盖文件（只写） |
  | `fstream f("file.txt", mode);` | 指定模式打开 |
  | `fin.close();` | 关闭流 |
  | `ios::in` | 读模式标志 |
  | `ios::out` | 写模式标志 |
  | `ios::app` | 追加写（不覆盖）标志 |
]

= 向量 `std::vector`

头文件：`#include <vector>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `vector<T> v;` | 空向量 |
  | `vector<T> v(n);` | 大小为 `n`，值默认初始化 |
  | `vector<T> v(n, val);` | 大小为 `n`，全为 `val` |
  | `vector<T> v = {1, 2, 3};` | 初始化列表构造 |
  | `v.push_back(val)` | 末尾插入（拷贝/移动构造） |
  | `v.emplace_back(args...)` | 末尾原地构造，避免额外拷贝 |
  | `v.emplace(it, args...)` | 在迭代器 `it` 前原地构造 |
  | `v.pop_back()` | 删除最后一个（不返回值） |
  | `v.size()` | 当前元素个数 |
  | `v.empty()` | 是否为空 |
  | `v.clear()` | 清空所有元素 |
  | `v[i]` | 下标访问（不检查越界） |
  | `v.front()` / `v.back()` | 访问首/尾元素 |
  | `v.insert(it, val)` | 在迭代器 `it` 前插入 |
  | `v.erase(it)` | 删除迭代器 `it` 处元素 |
  | `v.erase(it1, it2)` | 删除 `[it1, it2)` 范围 |
  | `v.begin()` / `v.end()` | 首/尾迭代器 |
]

= 无序映射 `std::unordered_map`

头文件：`#include <unordered_map>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `unordered_map<K,V> m;` | 空哈希表 |
  | `unordered_map<K,V> m = {{k1,v1}, {k2,v2}};` | 初始化列表构造 |
  | `m[key] = val;` | 插入或修改；key 不存在时插入默认值 |
  | `m.count(key)` | 检查 key 是否存在（返回 0 或 1） |
  | `m.find(key)` | 返回迭代器；不存在返回 `m.end()` |
  | `m.insert({key, val})` | 插入键值对（已存在则不覆盖） |
  | `m.emplace(key, val)` | 原地构造键值对插入（已存在则不覆盖） |
  | `m.erase(key)` | 删除指定 key |
  | `m.erase(it)` | 删除迭代器处元素 |
  | `m.size()` | 元素个数 |
  | `m.empty()` | 是否为空 |
  | `m.clear()` | 清空 |
  | `it->first` / `it->second` | 迭代器访问 key / value |
]

= 无序集合 `std::unordered_set`

头文件：`#include <unordered_set>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `unordered_set<T> s;` | 空哈希集合 |
  | `unordered_set<T> s = {v1, v2, v3};` | 初始化列表构造 |
  | `s.insert(val)` | 插入元素（重复则忽略） |
  | `s.emplace(args...)` | 原地构造并插入（重复则忽略） |
  | `s.count(val)` | 检查是否存在（返回 0 或 1） |
  | `s.find(val)` | 返回迭代器；不存在返回 `s.end()` |
  | `s.erase(val)` | 删除元素 |
  | `s.erase(it)` | 删除迭代器处元素 |
  | `s.size()` | 元素个数 |
  | `s.empty()` | 是否为空 |
  | `s.clear()` | 清空 |
]

= 栈 `std::stack`

头文件：`#include <stack>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `stack<T> st;` | 空栈（默认底层 `deque`） |
  | `st.push(val)` | 压栈（顶部插入，拷贝/移动构造） |
  | `st.emplace(args...)` | 顶部原地构造压栈 |
  | `st.top()` | 查看栈顶（不删除） |
  | `st.pop()` | 删除栈顶（返回 `void`） |
  | `st.size()` | 元素个数 |
  | `st.empty()` | 是否为空 |
]


= 队列 `std::queue`

头文件：`#include <queue>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `queue<T> q;` | 空队列（默认底层 `deque`） |
  | `q.push(val)` | 入队（队尾插入，拷贝/移动构造） |
  | `q.emplace(args...)` | 队尾原地构造入队 |
  | `q.front()` | 查看队头（不删除） |
  | `q.back()` | 查看队尾（不删除） |
  | `q.pop()` | 删除队头（返回 `void`） |
  | `q.size()` | 元素个数 |
  | `q.empty()` | 是否为空 |
]

= 遍历语法参考

```cpp
// 范围 for（推荐，C++11）
for (const auto& item : container) { /* 使用 item */ }

// 传统迭代器
for (auto it = v.begin(); it != v.end(); ++it) { /* 使用 *it */ }

// map / unordered_map 遍历（pair）
for (const auto& p : m) {
    // p.first = key, p.second = value
}

// 仅遍历 stack/queue：循环 top()/front() + pop()
while (!st.empty()) {
    auto val = st.top(); st.pop();
}
```

= 常用算法 `<algorithm>`

头文件：`#include <algorithm>`

#three-line-table[
  | *语法* | *说明* |
  | :----- | :----- |
  | `sort(begin, end)` | 升序排序（`vector`/数组） |
  | `sort(begin, end, cmp)` | 自定义比较函数排序 |
  | `reverse(begin, end)` | 就地翻转 |
  | `find(begin, end, val)` | 线性搜索，返回迭代器 |
  | `count(begin, end, val)` | 统计元素出现次数 |
  | `min(a, b)`/ `min({a, b, c})` | 返回较小值 |
  | `max(a, b)`/ `max({a, b, c})` | 返回较大值 |
  | `min_element(begin, end)` | 返回最小元素迭代器 |
  | `max_element(begin, end)` | 返回最大元素迭代器 |
  | `accumulate(begin, end, init)` | 求和（需 `#include <numeric>`） |
]
