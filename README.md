# Empratore — محرر عظام UMA (IPA)

تطبيق iOS يعرض محرر العظام ثلاثي الأبعاد الأصلي (HTML/JS + Three.js)
داخل `WKWebView`، مع مكتبة Three.js مضمّنة محلياً فالتطبيق — يخدم بلا إنترنت.

## Build (GitHub Actions)

ارفع محتوى هاد المجلد إلى جذر Repo GitHub، وActions غادي يبني
`Empratore.ipa` غير الموقّع — حمّلو ووقّعو بـESign وثبّتو فالآيفون.

## بنية المشروع

```
Empratore/App/WebView.swift            — WKWebView كيحمّل index.html المحلي
Empratore/App/EmpratoreApp.swift
Empratore/Resources/index.html         — الكود الأصلي (نفس الواجهة والمنطق)
Empratore/Resources/three.min.js       — Three.js r128 مضمّن محلياً
project.yml                            — XcodeGen
.github/workflows/build-ipa.yml        — macos-15 + xcodebuild + packaging
```
