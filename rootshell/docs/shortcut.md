# iLoader X Shortcuts

Two Shortcuts, made once in the **Shortcuts** app:

- **iLoader X** on the Home Screen: one tap starts iLoader X and opens the store in Safari.
- **Refresh all**: one tap refreshes every app iLoader X installed, without opening the store.

Both use rootshell's **Open Local Shell** action.

## iLoader X on the Home Screen

1. Open **Shortcuts** and tap **+**.
2. Add the action **Open Local Shell** (rootshell).
   - **Directory**: leave it empty.
   - **Command**: `iloaderx`
3. Name the Shortcut **iLoader X**.
4. Tap the Shortcut's **ⓘ** › **Add to Home Screen**.

Optional, fewer taps: add **Connect LocalDevVPN** (LocalDevVPN) as the first action, then **Wait** 1 second.
LocalDevVPN is then connected before iLoader X starts, and you do not have to open LocalDevVPN first.

## Refresh all

Free Apple ID apps last 7 days. This Shortcut renews them all in one tap, and keeps their data.

1. Open **Shortcuts** and tap **+**.
2. Add these three actions, in this order:
   1. **Connect LocalDevVPN** (LocalDevVPN)
   2. **Wait**: 1 second (LocalDevVPN needs a moment to connect)
   3. **Open Local Shell** (rootshell). **Directory**: empty. **Command**: `iloaderx refresh`
3. Name the Shortcut **Refresh all**. Add it to the Home Screen too, or run it from the Shortcuts widget.

The rootshell tab shows each step, and a notification says how it went: "3 apps refreshed for 7 more days", or what
went wrong. When iLoader X is already running, that iLoader X does the refresh and the tab shows its steps.

Good to know:

- Refresh needs Wi-Fi with LocalDevVPN connected, as installing does: on mobile data the device's services do not
  answer through LocalDevVPN. Joined Wi-Fi after iLoader X started? **Try again** checks again.
- An app signed with iLoader X's current certificate only gets new profiles: nothing is downloaded, signed or
  uploaded, and it takes seconds. Others are signed and installed again over themselves, still keeping their data.
- When Apple asks something only you can answer (a certificate to revoke, an App ID to reuse), the refresh
  stops and tells you. Open iLoader X and tap **Refresh all** in My Apps.
- You can also type `iloaderx refresh` in any rootshell tab.

## How the Shortcuts behave

- **Open Local Shell** opens a new rootshell tab every time and types the command in it. Only you can close a tab:
  iLoader X cannot, and rootshell has no way yet to reuse one.
- Tap **iLoader X** while iLoader X runs: Safari shows the store again, and no second iLoader X starts. That new
  tab only opened Safari: close it.
- iLoader X quits by itself after 3 minutes without use, or with **⏻** on its page. **Refresh all** ends when the
  refresh does. The tab then shows a prompt and can be closed.

Safari opens by itself only with **rootshell › Settings › Terminal › Open Links from Programs** on. Without it,
touch and hold **Open iLoader X** in the tab and tap **Open Link**.
