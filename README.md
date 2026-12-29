# Neon Breaker — HTML5 Game

HTML5 Canvas আর Vanilla JavaScript দিয়ে তৈরি একটি নিয়ন ব্রেকআউট ভিডিও গেম।

## 🎮 খেলার নিয়ম

- **← →** বা **A / D** — প্যাডেল নাড়াও
- **মাউস / টাচ** — টেনে প্যাডেল নাড়াও
- **Space** — বল ছাড়ো / বিরতি
- **P** — বিরতি

সব ইট ভাঙলে পরের লেভেল, বল নিচে পড়লে একটা জীবন যাবে। লেভেল বাড়লে বলের গতি বাড়ে, আর ৩য় লেভেল থেকে উপরের সারির ইট দুইবার আঘাতে ভাঙে। সেরা স্কোর ব্রাউজারে সেভ থাকে।

## 🚀 লাইভ ডিপ্লয় (GitHub Actions)

এই রিপোতে `.github/workflows/pages.yml` আছে। `main` ব্রাঞ্চে push করলেই GitHub Actions স্বয়ংক্রিয়ভাবে গেমটা GitHub Pages-এ ডিপ্লয় করে দেয়:

1. `actions/checkout` — কোড নেয়
2. `actions/configure-pages` — Pages সেটআপ করে
3. `actions/upload-pages-artifact` — সাইট আপলোড করে
4. `actions/deploy-pages` — লাইভ করে

লাইভ ঠিকানা: `https://ariful47526islam.github.io/html5-neon-game-/`

## 🛠️ লোকালি চালানো

কোনো বিল্ড লাগবে না — `index.html` ব্রাউজারে খুললেই চলবে, অথবা:

```bash
python3 -m http.server 8000
# তারপর http://localhost:8000 খোলো
```
