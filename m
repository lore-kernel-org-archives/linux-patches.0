Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875247;
	b=AHbZLX16w5syontkNHM3kNVNhXD5MEPT0N5wKoEBdHhvLeVfyyMgeQAtpwclC7F8OtnJ
	 /nm6a30BFJ/ferlm71dibdtIFYXOFkDWYQsg9vT8Gv2Ww+JZO/Y1MqNi3oP3nzsHS+gCC
	 G3Ut5/HhutCvD3xZqHgCiq7OPhCcvTfB51Cc0yYEVeprcm+oo4/Ut+k3B9rG5QqbjvEr0
	 3NGz7Pbb0sA5+VTa/OF62xr+QjBNF4oWKBuCbgzqSdxe63RunSI4YlRW0r4uD9O/sEyst
	 AqVQ+TXWeFkHzBddxYKawxW6xrAeKQw3sJbodW7+EtnOR72RPtxUJHt3wwR59wnCBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=N1kHLTR5kNqghX0AvkcF9mngqtI2gEuzmk3UJXf9RdM=;
	b=t57hEMDyHYIiADuA+wdxTyEeKRpbgrs8SyQKJvQBvLTzUeDyyxCZwU8UFXtCh67zznoe
	 If8jpDes3nDPHjUcdDP/jfNkIk9R7Bx9cRKuh7yE8l91Rm7mzWwZYXY+I4bitHOztgxDf
	 n7QTCk7NEPMskcIyBiiwNMoA952nF4Ck2a9/DzHpg6d0GJ6kbWpzH3e8X/ylUzxBQeO9q
	 BnSfNgTd3UeKZAyK5kktlbAgz3FMYYRa+Hg8zQc/UWkexD8Zd7ycareozCC2SQSFYSoov
	 r3xQaa/iCVr0QuXqrkp65yqU8EHE0N+t419/8Xwnhme0Gv2y23j5m2UxQ7yBy9f43RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8pTrRmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DA4608BA61;
	Mon, 21 Dec 2026 17:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8pTrRmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D311F000D9;
	Mon, 21 Dec 2026 17:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875247;
	bh=N1kHLTR5kNqghX0AvkcF9mngqtI2gEuzmk3UJXf9RdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8pTrRmO+jnWpETOoCJ/0cwqx6y+1nKhTh1lz2HN+uM6ft8XC0SkuoRpj1FVZzm2I
	 3e8Kyde1j36e9GelaBaoAck5WUi8/DQQHXq/sFuv9yFSmrbVlUpSp1ZnXc3RqLywaa
	 ul+oJ9NipgDKRZ0kvkjk3ZuUBEswAF44NTmrArzufxc4VucuoxT1wqkyvvYp3t+6W4
	 g7qEzUDyFoE2b8gB35zYVoV2tcvkL/0wWCcimO+uASTuZ63zSkfwg6z7E957yJDiBT
	 LBvYDXO2KrMDuqgzObUTqEau4Fg5qkIZXbI7ygF+5xQymkJFuiaJ3eaycULxNOb6eq
	 Y2OcF0VYQPWnA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Viktor Sharha <vsharha07@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: quirks: add ALWAYS_POLL quirk for Keychron Link receiver
Date: Mon, 21 Dec 2026 12:07:13 -0500
Message-ID: <20261221171316.1184659-1118-sashal@kernel.org>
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

From: Viktor Sharha <vsharha07@gmail.com>

[ Upstream commit 314f3a84a49480488e67fabbae70a2262ea2a33c ]

The Keychron Link 2.4 GHz receiver (3434:d030) exposes a joystick on an
interface of its own. Keychron's Hall-effect keyboards, such as the
K4 HE, send a burst of joystick reports on that interface every time
the user switches actuation profile, even when no profile uses the
joystick.

Desktop environments do not open joystick devices, so usbhid does not
poll that interface and the reports are never read. The receiver then
stops delivering keyboard input on its other interfaces until the host
re-enumerates it or the keyboard is switched to wired mode and back. A
key held during the switch also keeps auto-repeating, because its
release never arrives.

Holding the joystick device open, or booting with
usbhid.quirks=0x3434:0xd030:0x00000400, avoids the problem. Windows is
not affected, as it polls every HID interface.

Link: https://github.com/Keychron/qmk_firmware/issues/532
Signed-off-by: Viktor Sharha <vsharha07@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `314f3a84a494` to the checked-out **Linux 7.3.6** tree. A K4 HE
owner reproduced complete loss of wireless keyboard input on Linux 7.3
and restored it by enabling the exact quirk this patch sets. The local
driver implements that quirk, the receiver has no matching entry, and
both patch hunks apply cleanly. [Hardware
report](https://github.com/Keychron/qmk_firmware/issues/532) · [Local
polling implementation](/home/sasha/linux-cve/drivers/hid/usbhid/hid-
core.c:1194)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `HID: quirks`. Action `add`. The patch enables
`ALWAYS_POLL` for the Keychron Link receiver. |
| 1.2 Tags | `Signed-off-by: Viktor Sharha <vsharha07@gmail.com>` and
`Signed-off-by: Jiri Kosina <jkosina@suse.com>`. No `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailer. The sole
`Link` trailer points to [Keychron issue
532](https://github.com/Keychron/qmk_firmware/issues/532). |
| 1.3 Body | Switching actuation profiles sends joystick reports even
with no joystick mapping. When that interface is unopened, keyboard
reports stop arriving. A held key can repeat because its release never
arrives. The author reports recovery by switching to wired mode and
back, and prevention by opening the joystick or setting the quirk. The
commit gives no kernel version or stack trace. [Original submission](htt
ps://lore.kernel.org/all/20261028232945.20169-1-vsharha07@gmail.com/) |
| 1.4 Hidden fix | The subject describes a table addition. Its purpose
is explicit in the body: preserve keyboard input during a normal
hardware operation. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/hid/hid-ids.h` gains three lines, including
one blank line. `drivers/hid/hid-quirks.c` gains two. Total **+5/−0**,
confined to HID. No function changes. |
| 2.2 Before and after | The header hunk names vendor `0x3434` and
product `0xd030`. The table hunk makes that USB pair select
`HID_QUIRK_ALWAYS_POLL` during device setup. Previously the joystick
interface followed normal open-driven polling. |
| 2.3 Mechanism | Hardware interoperability. Scheduling interrupt-IN
transfers allows the host to consume pending joystick reports while the
interface has no listener. The reporter verified that doing so preserves
keyboard input. The precise reason the receiver blocks its sibling
interface is an inference about its firmware. [Hardware
report](https://github.com/Keychron/qmk_firmware/issues/532) |
| 2.4 Quality | The exact USB ID bounds the change. The flag applies to
the receiver’s matching HID interfaces, so an otherwise idle endpoint
can remain polled while active. That is the behavior exercised by the
boot-parameter test. [USB match definition](/home/sasha/linux-
cve/include/linux/hid.h:818) · [Quirk lookup](/home/sasha/linux-
cve/drivers/hid/hid-quirks.c:1349) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both target hunks are insertions. Blame identifies
neighboring entries, including `2884e21b1861` for the AULA receiver.
`0b750b3baa2d` introduced the polling workaround, first present in the
v3.18 release. Neither commit dates the Keychron failure. Its first
affected kernel is unknown. |
| 3.2 Fixes target | No `Fixes` trailer or identified kernel regression
to trace. The report establishes affected hardware on Linux 7.3. |
| 3.3 File history | Local precedents include the AULA receiver
(`2884e21b1861`), SDINNOVATION keyboard (`cdb669a3b8f8`) and Anne Pro 2
(`eea6b9207e9a`). Each has its own match. No companion change is needed
for Keychron. |
| 3.4 Author | The path-limited author search found this patch alone in
the candidate’s `drivers/hid/` history and no match in local `HEAD`.
Sharha also filed the hardware report. Kosina, the second signatory, is
a listed HID maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:11598) |
| 3.5 Prerequisites | The table, USB match macro, quirk bit and polling
implementation all exist locally. The submission is standalone. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID and
found one revision, v1, posted October 28. The retrieved thread contains
the patch and Kosina’s November 19 acceptance. It contains no objection,
change request or stable nomination. [Patch thread](https://lore.kernel.
org/all/20261028232945.20169-1-vsharha07@gmail.com/T/) |
| 4.2 Recipients | `b4 dig -w` identified Sharha, HID maintainers Jiri
Kosina and Benjamin Tissoires, `linux-input`, and `linux-kernel`. Kosina
replied. [Original submission](https://lists.openwall.net/linux-
kernel/2026/10/28/2669) |
| 4.3 Bug report | One firsthand reporter documented the K4 HE on
CachyOS Linux 7.3 with KDE Plasma, using official keyboard firmware
1.1.1 and 1.2.0. Both holding the joystick open and setting
`usbhid.quirks=0x3434:0xd030:0x00000400` restored reliable profile
switching. Those are two tests by the same person. [Keychron issue
532](https://github.com/Keychron/qmk_firmware/issues/532) |
| 4.4 Series | The revision search and author search found one
unnumbered patch. The receiver-and-joystick search returned the
submission and maintainer reply. |
| 4.5 Stable discussion | The stable archive search for `"Keychron Link"
OR "3434:d030"` returned no results. The verdict rests on the hardware
test and local code. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The patch modifies only ID definitions and
`hid_quirks[]`. Its direct consumer is `hid_gets_squirk()`. [Table
lookup](/home/sasha/linux-cve/drivers/hid/hid-quirks.c:1363) |
| 5.2 Callers | `usbhid_probe()` creates a HID device per matching USB
interface and copies the receiver’s VID/PID. `hid_add_device()` and
`__hid_device_probe()` look up quirks. This makes the new row effective
during enumeration and binding. [USB probe](/home/sasha/linux-
cve/drivers/hid/usbhid/hid-core.c:1371) · [HID probe](/home/sasha/linux-
cve/drivers/hid/hid-core.c:2835) |
| 5.3 Callees | `hid_generic_probe()` calls `hid_hw_start()`, which
dispatches to `usbhid_start()`. With the quirk set, it marks input
polling active and calls `hid_start_in()` to submit the interrupt-IN
transfer. When the interface is unopened, `hid_irq_in()` skips input-
event delivery and resubmits the successful transfer. `usbhid_close()`
preserves quirked polling. [Start](/home/sasha/linux-
cve/drivers/hid/usbhid/hid-core.c:1194) ·
[Completion](/home/sasha/linux-cve/drivers/hid/usbhid/hid-core.c:274) ·
[Close](/home/sasha/linux-cve/drivers/hid/usbhid/hid-core.c:748) |
| 5.4 Reachability | The physical profile switch reaches the failure
during ordinary keyboard use. The alternative joystick-open workaround
also agrees with the local call chain: `joydev_open()` →
`input_open_device()` → input device open → `hidinput_open()` →
`hid_hw_open()` → `usbhid_open()`. [Joystick open](/home/sasha/linux-
cve/drivers/input/joydev.c:257) · [USB HID open](/home/sasha/linux-
cve/drivers/hid/usbhid/hid-core.c:682) |
| 5.5 Similar patterns | The adjacent AULA wireless keyboard receiver
uses the same two-line table pattern and flag. [Local quirk
table](/home/sasha/linux-cve/drivers/hid/hid-quirks.c:117) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. The local open-driven path is
present, and the quirk table has no entry for `3434:d030`. |
| 6.2 Backport difficulty | `git apply --check` passed for both the
ordinary upstream diff and the supplied 20-line-context form. Only line
offsets differed. No adjustment is required. |
| 6.3 Equivalent fix | Searches by receiver name, numeric IDs and local
file history found no equivalent quirk. The upstream candidate is not an
ancestor of local `HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in scope. The USB HID driver serves
keyboards generally, but this change selects one receiver ID. Loss of
the affected keyboard’s input is significant to its user. |
| 7.2 Activity | The latest 20 local `drivers/hid/` commits include
November keyboard, mouse, controller and transport fixes. The always-
poll implementation predates this recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the matching USB receiver with `usbhid`.
Direct hardware evidence covers the K4 HE in 2.4 GHz mode. [Hardware
report](https://github.com/Keychron/qmk_firmware/issues/532) |
| 8.2 Trigger | The reporter observed the failure on every profile
switch with the joystick interface unopened. A person using the keyboard
can trigger it without kernel privileges. |
| 8.3 Severity | **HIGH for the affected device.** Keyboard input stops,
and a missed release can leave a key repeating. The documented impact is
loss of keyboard control until recovery. |
| 8.4 Trade-off | **High benefit, low regression risk.** The fix
restores the keyboard after a routine user action. Its cost is polling
otherwise idle interfaces on this receiver. The exact setting has
hardware-test evidence. Its power impact was not measured. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** Evidence for backporting includes a same-series hardware
report, two successful workaround tests, a verified local polling path,
an exact USB match, maintainer acceptance, and a clean apply. The trade-
off is extra polling on that receiver. The first affected kernel,
internal receiver firmware behavior, and power cost remain unverified. I
did not run a local build or a patched 7.3.6 hardware test.

**9.2 Record:** The six requested criteria evaluate as follows. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The reporter tested the exact ID
and flag. Local static and parameter lookup feed that same bit to
`usbhid_start()`. |
| Real user bug | PASS | A K4 HE owner reproduced input loss and
verified recovery. |
| Important issue | PASS | Normal profile switching can disable the
wireless keyboard. |
| Small and contained | PASS | Five inserted lines in two HID files. |
| No new feature or API | PASS | The change selects an existing quirk. |
| Applies to this tree | PASS | Both patch-context checks succeeded
against 7.3.6. |

**9.3 Record:** This qualifies as a device-specific hardware workaround
in an existing driver.

**9.4 Record:** The tested workaround directly addresses the failure
observed on this kernel series, and the checkout can take it without
prerequisites or edits.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, project-memory location, `HEAD`,
release description and Makefile. No matching memory index was present.
A path-limited subject search located the candidate on `origin/master`.
`git show` confirmed its subject, body, author and three trailers. |
| 2 | Inspected the complete upstream diff, blob IDs, statistics and
both local insertion sites. Confirmed two ID definitions, one quirk
entry and no function edits. |
| 3 | Blamed both insertion neighborhoods and the USB HID start/open
code. Read the original quirk and AULA commits. Ancestry checks
established the polling implementation’s release boundary and presence
in `HEAD`. Path-limited file, author and function-history searches plus
`MAINTAINERS` established the precedents and roles above. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`, then read both messages in
the saved mailbox. Read the linked hardware report. Direct lore web
requests failed, but the mailbox fetch succeeded. Public-inbox POST
searches returned the original thread and reported no matching stable-
list messages. |
| 5 | Used `git grep`, `rg` and source reads to follow ID matching,
static and parameter lookup, USB probe, generic HID start, joystick
open, interrupt completion, close and stop. Confirmed
`HID_QUIRK_ALWAYS_POLL` is `BIT(10)`, equal to the tested `0x400`. [Flag
definition](/home/sasha/linux-cve/include/linux/hid.h:406) |
| 6 | Checked the target files against `HEAD`, searched the local source
and history for an equivalent match, checked candidate ancestry, and ran
both apply checks. Both hunks passed without modifying the checkout. |
| 7 | Read HID and USB HID `MAINTAINERS` and Kconfig entries and
inspected the latest 20 local HID commits. |
| 8 | Compared the reporter’s trigger, recovery and test results with
the local polling and completion paths. Severity, benefit and risk are
assessments of those observations. |
| 9 | Checked the six criteria against the local stable rules, upstream
diff, hardware report and apply results. Firmware internals, first
affected release, power consumption and independent execution on patched
7.3.6 remain unverified. |

**YES**

 drivers/hid/hid-ids.h    | 3 +++
 drivers/hid/hid-quirks.c | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 97b972accac18..a60351d7475cf 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -798,6 +798,9 @@
 #define USB_VENDOR_ID_KENSINGTON	0x047d
 #define USB_DEVICE_ID_KS_SLIMBLADE	0x2041
 
+#define USB_VENDOR_ID_KEYCHRON		0x3434
+#define USB_DEVICE_ID_KEYCHRON_LINK	0xd030
+
 #define USB_VENDOR_ID_KWORLD		0x1b80
 #define USB_DEVICE_ID_KWORLD_RADIO_FM700	0xd700
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 952e1aec1ab69..dbc40bb9c3adf 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -117,6 +117,8 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_INNOMEDIA, USB_DEVICE_ID_INNEX_GENESIS_ATARI), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_JESS, USB_DEVICE_ID_AULA_MINI_60_HE_PRO),
 		HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_KEYCHRON, USB_DEVICE_ID_KEYCHRON_LINK),
+		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_KYE, USB_DEVICE_ID_PIXART_USB_OPTICAL_MOUSE_ID2), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_KYE, USB_DEVICE_ID_KYE_EASYPEN_M406), HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_KYE, USB_DEVICE_ID_KYE_EASYPEN_M506), HID_QUIRK_MULTI_INPUT },
-- 
2.53.0

