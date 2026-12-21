Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873419;
	b=BkQGbv1C73S1dws2ZCThuX2fFd9qKA14PTevZobqwaOtKcWrtomDmpM6yMylaIS1WvdG
	 5gJSsJ9cM8tgUwkC+XQn98WtlMH1gGVHbO5t9QtP+pdp0EeF75mwxjoAW5u9VlOzigqeF
	 UV3pTHVBZzKDhMlRo47OnlX10/Wkxv6UieXYiQcEp5Hz6ojqkgvAE82CXUfSdLM+0HLdE
	 0kIAcqwW9bwCvNw4BwmuI7K2qBaGePX7oJcBk/AFYrk6LkhovvL3OY+wUkJKBZ2YaJfzW
	 ObBS/HglGJbWSq+ogamBW6Ehaz6cWSdlJcStv7ZAxLlV3ZG7ijK/UlXROEiv00enAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=K9zaZyLEK5VdDIpKH/iEQ3sAw3dDECVfjAFCmY584Bc=;
	b=l2hvCpUZiIzMa4XxsQPxOFhj26axMCzRIh7+wHjli3oC6h4difxYK770u4XCSomeTy7B
	 dN/ikCRYQMLjSMcnbEV2qaDmRpnnJ9y/xpelrHRCS/MbMRHq71l3xnYz7DEi1oVTN0GB/
	 aMdbVjRMJJYvC7aCPRiHq41NaH9U/mmzBSneXNVPKXefk7Y11HtfKh8YKOq6D0Zv+4zXq
	 9W/jgZHH4npRGrOYKq5/lUR/OGcDf1/XnyEv1qmr3X/moMpIsS8rDkzw/UNRSsBGS4bwX
	 /qa79tEz1G3mQEX5lLLU+ju53EBtaoTjK3X9g4Pzf5BGcR48Ks190Sj1midDn3SZM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rf7IEhDB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ACA60A6F4F;
	Mon, 21 Dec 2026 17:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rf7IEhDB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484B91F000D9;
	Mon, 21 Dec 2026 17:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873419;
	bh=K9zaZyLEK5VdDIpKH/iEQ3sAw3dDECVfjAFCmY584Bc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rf7IEhDBWnymDQ9Zw6K4yZNlYHGi4BNLpbWXmQ1+Gn3mgSs1t9VSiTpOO1Avfdagl
	 PLK8RzPO5759RUURZ/DQ53PYI2OUxiX4agQVGGqkczVHzfLWN/UROGkENPkDmOkJvW
	 uo18/44P/2rzi496DFtl2MiMNdiJ9u9hH6iNiFuYNjIM+EUWcdsbpbSxKPpsQW4V1B
	 NtcV87ZKyiDnPQAkrJ2s4wiCSIvK/dviIKnAzAqzsoX5cDOI/7lzBXfgcwmLz0vHLj
	 UWVqOph5rZ7J+wwx3tVlXNSAuuC6f7bKq0uIEzDVAlmOIZ32CMcpQGCQWsU8IBhyCd
	 5aEUnW0wSqi7w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lukasz Leczkowski <lukileczo@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] HID: quirks: add ALWAYS_POLL for ASUS ProArt MD301 mouse
Date: Mon, 21 Dec 2026 11:50:33 -0500
Message-ID: <20261221171316.1184659-118-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lukasz Leczkowski <lukileczo@gmail.com>

[ Upstream commit 21eeb98663bd36ace9c646771484be3f049c9f02 ]

In mouse firmware version 0.00.31 and receiver 0.00.20, the receiver
of the ASUS ProArt MD301 mouse (0b05:1cd3) delays button events
by up to ~500 ms.

The receiver exposes five HID interfaces. Besides the keyboard and mouse
interfaces, interface 4 (vendor usage page 0xffc1) carries a copy of
every button and wheel event as a 64-byte vendor report. As this
interface has no input handlers, usbhid does not poll its interrupt-IN
endpoint unless userspace opens the hidraw node. The firmware appears to
hold back the mouse report on interface 1 until the vendor report has
been read or some timeout expires.

Add HID_QUIRK_ALWAYS_POLL for the receiver so that all of its endpoints
are polled continuously.

The issue was analysed with the help of Claude Code (Claude Opus 5.5),
which captured the raw HID reports, identified the unpolled vendor
interface and drafted this patch.

Tested on 7.3.0 with this patch applied;
clicks are delivered immediately and double-clicks work again.

Signed-off-by: Lukasz Leczkowski <lukileczo@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `21eeb98663bd` to the checked-out v7.3.6 tree.** The author
measured button delays of up to roughly 500 ms and confirmed that the
patch restored immediate clicks and working double-clicks on the
affected receiver. The two-line change enables polling support already
present in v7.3.6. I verified that the upstream commit applies cleanly
and that the patched HID quirks table compiles with the intended USB ID
and flag. [Original hardware
report](https://lore.kernel.org/all/20261113-hid-
next-v1-1-864859cc8fb4@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `HID: quirks:` is the subsystem prefix. The verb is
`add`. The intent is to enable `HID_QUIRK_ALWAYS_POLL` for the ASUS
ProArt MD301 receiver. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Lukasz
Leczkowski <lukileczo@gmail.com>` and `Signed-off-by: Jiri Kosina
<jkosina@suse.com>`. The hardware test appears in the body. There are no
other trailers. |
| 1.3 Bug and evidence | With mouse firmware `0.00.31` and receiver
firmware `0.00.20`, the author reports five HID interfaces. Interface 4
carries a 64-byte vendor copy of button and wheel events on usage page
`0xffc1`. It has no input handler. The author observed delayed button
events and inferred that the receiver holds the interface 1 mouse report
until the vendor report is read or a timeout expires. The author credits
Claude Code with capture analysis and drafting, and reports successful
hardware testing on patched 7.3.0. |
| 1.4 Hidden fix | The word `add` describes the table edit. The commit
explicitly documents the functional defect and the before-and-after
result for mouse clicks. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/hid/hid-ids.h` gains one line.
`drivers/hid/hid-quirks.c` gains one line. Total **+2/−0**, with no
function changes. |
| 2.2 Hunk behavior | The header names product `0x1cd3`. The table adds
an exact USB match for ASUS `0x0b05` and that product. On the normal
device-start path, each matching HID interface can now start its
interrupt-IN transfer before an input or hidraw client opens it. |
| 2.3 Mechanism | This is a firmware workaround. Polling drains the
vendor report even when nobody consumes it in userspace. The existing
completion handler resubmits the transfer after a successful read even
on an unopened interface. |
| 2.4 Quality and risk | The ID matches the tested receiver, and the
existing flag implements the required behavior. The match covers every
firmware revision sharing that USB ID. The concrete trade-off is
continued interrupt-IN polling on the receiver’s active interfaces. Its
power cost was not measured. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame traces the polling path to
`0b750b3baa2d`, first released in v3.18. The neighboring Apple quirk and
ASUS header definitions belong to other products. No kernel commit
introducing the MD301 firmware behavior, or first affected kernel
release, was established. The author tested the issue on 7.3.0. |
| 3.2 Fixes target | No `Fixes:` trailer supplies an introducing commit
to follow. |
| 3.3 File history | Local history includes comparable additions for the
Anne Pro 2 (`eea6b9207e9a`) and ADATA XPG wireless mouse and receiver
(`fa9fdeea1b7d`). The candidate is self-contained. |
| 3.4 Author | Author-filtered HID history found this patch at the
candidate revision and no earlier HID commit by Lukasz Leczkowski in the
histories checked. Local `MAINTAINERS` lists signatory Jiri Kosina as a
HID maintainer. |
| 3.5 Prerequisites | The USB match macro, ASUS vendor ID, static quirk
lookup, polling flag, and USB transport implementation are present
locally. The one new product constant is defined in the patch itself. |

### Phase 4 — Mailing list and report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the commit by patch ID.
It found one revision, v1, submitted November 13. The recovered thread
contains the patch and Kosina’s November 19 acceptance. Neither message
raises an objection, requests a revision, or nominates it for stable.
[Submission](https://lore.kernel.org/all/20261113-hid-
next-v1-1-864859cc8fb4@gmail.com/) · [Maintainer reply](https://lore.ker
nel.org/all/000rp3s0-5s4r-84o1-918s-6r4rns491q2p@xreary.bet/) |
| 4.2 Recipients | `b4 dig -w` identified both HID maintainers, Jiri
Kosina and Benjamin Tissoires, plus `linux-input` and `linux-kernel`.
Kosina replied. The thread contains no independent `Reviewed-by` or
`Tested-by`. |
| 4.3 Bug report | The submission itself contains the hardware report
and test. I found one first-hand account. The number of other affected
users is unknown. |
| 4.4 Series | `b4 dig -a`, the saved thread, and the author/subject
search identify one standalone patch. No companion change surfaced. |
| 4.5 Stable discussion | Searches for the product name and ID found no
stable-specific discussion. The direct archive page was inaccessible, so
this finding is limited to the searchable archive results and recovered
thread. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The behavioral change comes from the new
`hid_quirks[]` entry. |
| 5.2 Callers | `hid_gets_squirk()` matches the static table through
`hid_match_id()`. `hid_lookup_quirk()` uses that result in the absence
of a dynamic override. HID device registration, HID driver probe, and
USB HID descriptor parsing call the lookup. |
| 5.3 Callees | `usbhid_start()` sets `HID_IN_POLLING` and calls
`hid_start_in()`, which submits the input URB. On successful completion,
`hid_irq_in()` skips report delivery for an unopened interface and still
resubmits the URB. `usbhid_close()` preserves polling for a quirked
interface, and `usbhid_stop()` tears it down. |
| 5.4 Reachability | `usbhid_probe()` creates a HID device per bound USB
interface using the receiver’s vendor and product IDs. HID probe reaches
`hid_hw_start()` and the USB transport’s `usbhid_start()`. Separately,
the first `hidraw_open()` reaches `hid_hw_open()` and `usbhid_open()`,
explaining why opening the vendor node affected the original symptom.
Ordinary physical mouse use reaches the affected behavior without a
privileged operation. |
| 5.5 Similar patterns | The local table uses this flag for both the
ADATA XPG wireless mouse and its receiver. Its introducing commit also
documents incorrect input-event delivery. [Local quirk
table](/home/sasha/linux-cve/drivers/hid/hid-quirks.c:31) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile agrees. The default polling path is
present, and searches of HID, USB core, and mouse drivers found no MD301
name or product ID. [Local polling path](/home/sasha/linux-
cve/drivers/hid/usbhid/hid-core.c:1194) |
| 6.2 Application | The upstream commit’s normal diff passed `git apply
--check --index` on both files. The supplied 20-line-context rendering
fails a strict check because unrelated T302CHI and ATK definitions are
absent from the header. The same rendering passes with `-C3`. **No code
adjustment or prerequisite backport is needed.** I also compiled the
patched `hid-quirks.o` against the configured v7.3.6 tree. |
| 6.3 Related fixes | Local commit `5226d19421d2` changes open-time
behavior for interfaces with an empty input-report list. It leaves the
start-time quirk path intact and does not address the reported vendor
interface, which carries input reports. The local source and path-
limited history searches found no equivalent MD301 fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The table lives in
HID core, but the new entry selects one USB vendor/product pair. |
| 7.2 Activity | The latest 20 local `drivers/hid/` commits include
November driver fixes, teardown changes, and device additions. The
polling mechanism itself dates to 2014. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of receiver `0b05:1cd3` with the USB HID
transport. The hardware evidence covers the firmware pair in the
submission. |
| 8.2 Trigger | An ordinary button press while the vendor interface is
unopened. The author observed delays up to about half a second. The
proportion of clicks affected was not reported. |
| 8.3 Severity | **MEDIUM.** Button latency interferes with an ordinary
input operation and breaks double-clicking. The author verified recovery
of both behaviors. |
| 8.4 Risk versus benefit | **High benefit for affected users, low
regression risk.** The patch restores a basic mouse function through an
exact device match and an established polling path. Remaining
uncertainty concerns power consumption and untested firmware sharing the
ID. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the hardware test, the
matching local driver behavior, the exact device match, the clean
application, and the successful object build. The cost is extra polling
for the matching receiver. Firmware internals, power use, other firmware
revisions, and runtime behavior on this exact checkout were not
independently verified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact ID and flag verified in
the compiled table. The author tested the affected hardware. |
| Fixes a real user-visible bug | PASS | Delayed clicks and broken
double-clicks, with recovery reported after patching. |
| Important issue | PASS | Ordinary mouse input is impaired. The local
stable rules explicitly recognize hardware quirks. |
| Small and contained | PASS | Two insertions across a private ID header
and one table. |
| No new feature or API | PASS | Reuses an existing USB HID quirk. |
| Applies to the local tree | PASS | Upstream diff passed the index
check, and the patched object compiled. |

**9.3 Record:** This qualifies as a device-specific hardware workaround
in an existing driver. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** The hardware test establishes the user benefit, and the
local code and build checks establish that v7.3.6 can take the fix as
written.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited Git history. Read the
commit object, author, committer, full message, and parsed trailers.
Confirmed the two sign-offs, firmware versions, symptom, and author-
reported test. |
| 2 | Inspected `git show --numstat --patch`, both hunks, the USB ID
macro, and the flag definition. Confirmed +1/+1 across the two files.
`git diff --check` passed. |
| 3 | Blamed the header, quirk table, and transport code. A pattern-
based blame missed the line and was repeated successfully with numeric
ranges. Inspected `0b750b3baa2d` and verified its ancestry against
v3.17, v3.18, and `HEAD`. Checked path-limited file, subject, and author
histories and the local HID maintainer entry. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes. Read
both archived messages. Direct web access failed, but `b4` recovered the
full original thread. After initializing the `b4` search configuration,
product and author searches succeeded. Stable-specific archive queries
returned no matches through the available index. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace ID matching, probe, startup, open, completion, close, and stop.
Checked the sibling mouse entry and its commit message. [HID
lookup](/home/sasha/linux-cve/drivers/hid/hid-quirks.c:1349) · [USB
completion handler](/home/sasha/linux-cve/drivers/hid/usbhid/hid-
core.c:274) |
| 6 | Verified `HEAD`, version, relevant file status, and local history.
Compared the transport code with the author’s test baseline. Checked
normal and extended-context diffs. Applied the patch to temporary copies
of the exact `HEAD` files and built the object. `readelf` and a direct
table decode confirmed one matching entry with bus `0x3`, vendor
`0x0b05`, product `0x1cd3`, and quirk `0x400`. The direct decode
succeeded after the optional Python ELF library proved unavailable. |
| 7 | Read the HID `MAINTAINERS` entry, USB HID Kconfig and Makefile,
and the latest 20 local HID commits. Confirmed the subsystem ownership,
configuration, and recent activity. |
| 8 | Cross-checked the reported trigger and outcome against the local
open and polling paths. No matching receiver appeared in the available
USB inventory, so I could not repeat the hardware test on v7.3.6. Power
draw and the firmware’s internal timeout remain unverified. |
| 9 | Read the checkout’s stable rules and confirmed the candidate is an
ancestor of `origin/master`. Applied the six criteria to the checked-out
v7.3.6 tree. |

**YES**

 drivers/hid/hid-ids.h    | 1 +
 drivers/hid/hid-quirks.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 988a0e8e5dcad..97b972accac18 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -236,6 +236,7 @@
 #define USB_DEVICE_ID_ASUSTEK_FX503VD_KEYBOARD	0x1869
 #define USB_DEVICE_ID_ASUSTEK_XGM_2022	0x1970
 #define USB_DEVICE_ID_ASUSTEK_XGM_2023	0x1a9a
+#define USB_DEVICE_ID_ASUSTEK_MD301_DONGLE	0x1cd3
 
 #define USB_VENDOR_ID_ATEN		0x0557
 #define USB_DEVICE_ID_ATEN_UC100KM	0x2004
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a62b7..952e1aec1ab69 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -37,6 +37,7 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ALPS, USB_DEVICE_ID_IBM_GAMEPAD), HID_QUIRK_BADPAD },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AMI, USB_DEVICE_ID_AMI_VIRT_KEYBOARD_AND_MOUSE), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_APPLE, USB_DEVICE_ID_APPLE_ALU_REVB_ANSI), HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_MD301_DONGLE), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATEN, USB_DEVICE_ID_ATEN_2PORTKVM), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATEN, USB_DEVICE_ID_ATEN_4PORTKVMC), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATEN, USB_DEVICE_ID_ATEN_4PORTKVM), HID_QUIRK_NOGET },
-- 
2.53.0

