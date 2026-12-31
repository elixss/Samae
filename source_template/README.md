# A source for Samae

A source is a folder on a web server. Build it from this template:

    cp -r source_template my_source          # then edit source.json and tweaks/
    python3 tools/make_source.py my_source -o public
    # put the folder "public" on an HTTPS web server (GitHub Pages works) and add its address in Samae's Tweak Sources screen

Each folder in `tweaks/` is one tweak: `package.json` (what the app shows, and the tweak's settings), `tweak.js`
(the tweak) and an optional `icon.png`. `source.json` and `icon.png` describe the source itself.

A source made this way runs through Samae Native Runtime. Installed scripts do not run until you start the
native runtime and tap **Inject** on its Log tab.

The source format, JavaScript API and this template are adapted from [JinSB](https://github.com/34306/jinsb)
by 34306, used with permission. The JavaScript API works on SpringBoard through the native hook runtime.

## tweak.js

A tweak is JavaScript. It runs in the app and works on SpringBoard's objects.

| | |
|---|---|
| `cls("Name")` | a class of SpringBoard, `null` if there is none |
| `obj.setAlpha_(0.5)` | a message; `_` stands for `:` (`setFrame_`, `insertSubview_atIndex_`), and a name's own underscores are kept (`sbh_removeGlass()`). `obj.call("setAlpha:", 0.5)` is the same |
| `views("Name")` | the views of that class in SpringBoard's windows |
| `hook("Name", "selector:", (self, orig, ...args) => {})` | replaces a method; `"+Name"` for a class method. Return a value if the method has one |
| `after(seconds, fn)`, `every(seconds, fn)` | timers; `every` returns a function that stops it |
| `pref("key")`, `onPrefs(fn)` | the settings of `package.json`, and a call when one changes |
| `onSwitch(on => {})` | the tweak was switched on or off in the app: put back what you changed, or apply it again |
| `whenGone(obj, "setHidden:", 0)` | a message SpringBoard sends by itself if the app goes away (whole-number argument) |
| `log(...)` | a line in the app's log |
| `device` | `{ model, system, width, height, scale, duo }` |

Values: strings, numbers, booleans, arrays and dictionaries are copied in both directions. Other objects stay
in SpringBoard and you hold a reference. A struct is a flat array of its numbers: a `CGRect` is
`[x, y, width, height]`, a `CGPoint` `[x, y]`, `UIEdgeInsets` `[top, left, bottom, right]`.

Limits: a hook runs when SpringBoard calls the method on its main thread, and it costs about a millisecond, so
do not hook methods that run thousands of times a second. Blocks cannot be passed to SpringBoard from a script.
A method can take at most 8 whole-number and 8 floating-point arguments. With the tweak switched off its hooks
stay but only pass the call on.

## package.json

`id` (letters, digits, `.`, `-`, `_`; it never changes), `name`, `version`, and optionally `author`,
`description`, `section`, `prefs`, and `only`: `"duo"` for a tweak made for the iPhone Duo, `"bar"` for one made
for every other device (the app offers it only there; without `only` it is for all). In a script, `device.duo`
says which kind it runs on. A setting is `{ "key", "title", "kind", "default" }` with `kind` one of
`switch`, `slider` (`min`, `max`, `step`), `text`, `choice` (`options`), `note` (only `title`).
