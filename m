Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873909;
	b=XWw4Ty1/bg6gkEebVx6Twk7KkvE+PZzxe7iXyXAvB5y4VKP8NbUmfk3pw1ct01P1lCjr
	 JZPhsoNGoYdCWwgEBgcNsTDpZtM/oEkRlNuZZNkOCs8HO0fc6wm9GaUwTKbo3mfhKmuZM
	 f8zA8DoQ/8y1bUTkMpu07No1Uc1xroWWyXZdcADNxwTrDk9oBB7RyzsZFjVvLnRFO1i3V
	 IaMJAfWTyKLbnyj/Cp46rgUGcPIrXi1NCuaOvLIlMs8BMw1G2nmeoPp9+m6adGgAqV5//
	 278t0aDa1bqjGhYaK1FS//Q06OJJoKbZl75KEdd8ooRyIOoPyFdzjKEjiBKLRaVXF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=31AmJOLpY66BU2eVjKi6xosm9lHaUojOegx1vI4gc6g=;
	b=z7w2HlVlTHCMlWqhRMLadHHpQhwlkmshuz9BTBgdS/O7NsxpC5r2flI/YGrPvAaWfyM1
	 fvGP214J6wwoNlra88+j/pMa9gR5GO/+otWoZ5giP4Zo62nzyudd+OKn2Grv18fFjOKIo
	 JQxieYqz50WATc3icz9uuAtKzofV9XxfvlkZNwcts5k74DG/Cej7cenu7ThQUcIqkdSAU
	 7/X5AR7W+nSxoImYdsBfcuAzh1Mc0sgMjkJjTJgrmztNpzG/xetfRYrk9odI0kfRO0EoF
	 a67CwqkbYI6YcFf4uy7IdbkW2Zq9uLoDdUd6XaFnHmlLNp+NlCq/cXMYfq0eDEVZSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MD//igBA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5DA6073537;
	Mon, 21 Dec 2026 17:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD//igBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE081F000D9;
	Mon, 21 Dec 2026 17:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873908;
	bh=31AmJOLpY66BU2eVjKi6xosm9lHaUojOegx1vI4gc6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MD//igBAmIrzRd8Kw5A4NUYMvAD0KST3NosVrMW4jlPYqGX85+LojMuMKpXmzl2QX
	 BEUGMfm3dJpDUiXhwCzpiLrAMbu6DN8V/Hdy/J8nvdyNzajKGSJNRo2Awz1ohkMDW2
	 tGODsO55BVfVL6gGqmWJz0WMZJVAWlM2LLbQMi/B+Y4+hLg+4SAJVsCpeXMrvYJMiD
	 0I0uDYo7xEvbgbiUVHlNHoWKf2q5EZ0PKGClxErO+2BUY2aveKWFWtxHMq5M5K+IyB
	 c5HWJPcCcWH9lpoUN53TIlwdnqCkiYFc1N3ftllwiOUeingC89IYR8TCtopgq18TU+
	 dC8finODvEUKw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tinoy Thomas <yo@t69.dev>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	corentin.chary@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	acpi4asus-user@lists.sourceforge.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: asus-wmi: add tablet-mode switch quirk for ASUS ProArt PX13
Date: Mon, 21 Dec 2026 11:54:59 -0500
Message-ID: <20261221171316.1184659-384-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Tinoy Thomas <yo@t69.dev>

[ Upstream commit aa5e0d0fa3cce4e5e54e51b68676ce659a6fd156 ]

The ProArt PX13 (HN7306WV) is a 360-degree convertible. It exposes no
dedicated SW_TABLET_MODE input switch, but the firmware implements the
ASUS WMI lid-flip query (DSTS dev_id 0x00060062): it returns 0x10000
with the lid open and 0x10001 when the screen is folded back, and the
0xfa (NOTIFY_LID_FLIP) WMI event fires on every fold/unfold transition.

Add a DMI quirk selecting the lid-flip dev-id so the driver registers
SW_TABLET_MODE on the "Asus WMI hotkeys" input device and reports the
hinge state, matching the existing UX360 behavior.

Signed-off-by: Tinoy Thomas <yo@t69.dev>
Link: https://patch.msgid.link/20260805105618.30736-1-yo@t69.dev
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `aa5e0d0fa3cce` to the checked-out **Linux v7.3.6** tree
(`1a0388846138e`). On the ASUS ProArt PX13 HN7306WV, the current driver
maps a hinge transition to `KEY_PROG2` and exposes no tablet-mode switch
under the default configuration. The patch selects an existing, tested
path that reports the initial hinge position and subsequent transitions
through `SW_TABLET_MODE`. It applies cleanly, and the patched driver
object compiled against this checkout.

The one concrete regression concern is the panel backlight. The new
quirk also clears a flag set by the default quirk, which can suppress a
firmware call at probe. The code change is verified. Its physical effect
on the PX13 remains unverified.

### Phase 1. Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `platform/x86: asus-wmi`. Action `add`. The
stated intent is to select the existing lid-flip switch for the PX13. |
| 1.2 Tags | `Signed-off-by: Tinoy Thomas <yo@t69.dev>` · `Link:
https://patch.msgid.link/20260805105618.30736-1-yo@t69.dev` · `Reviewed-
by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>` · `Signed-off-by:
Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>`. These are the complete
trailers. |
| 1.3 Body | The author reports that WMI device `0x00060062` returns
`0x10000` open and `0x10001` folded, and that event `0xfa` fires in both
directions. With no dedicated switch, userspace lacks the hinge state.
The message gives a model and observed readings, with no affected kernel
release or crash report. |
| 1.4 Hidden fix | This is a hardware reporting fix described as an
addition. A momentary key event cannot tell an input consumer whether
the machine is currently folded, particularly if it was already folded
at probe. |

### Phase 2. Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/platform/x86/asus-nb-wmi.c`, **13 additions,
0 deletions**, two data hunks. No function body changes. |
| 2.2 Before and after | Hunk 1 adds `quirk_asus_proart_px13` with
`.tablet_switch_mode = asus_wmi_lid_flip_devid`. Hunk 2 adds a DMI entry
before the table terminator. Vendor must contain `ASUSTeK COMPUTER INC.`
and product must contain `HN7306WV`. On a match, normal probe selects
the new entry in place of `quirk_asus_unknown`. |
| 2.3 Mechanism | The default mode is `asus_wmi_no_tablet_switch`.
Selecting lid-flip mode enables the existing device query, initial
switch report, and `0xfa` event handler. The handler consumes that event
before the generic keymap reaches `KEY_PROG2`. |
| 2.4 Quality and risk | The device ID, event, and switch polarity agree
with the reported hardware readings. One other field matters:
`quirk_asus_unknown` and the UX360 quirk set
`wmi_backlight_set_devstate` to true. The new PX13 entry leaves it
false. If ACPI selects a non-vendor backlight, probe therefore skips
`asus_wmi_set_devstate(ASUS_WMI_DEVID_BACKLIGHT, 2, NULL)` on the
matched machine. [Default quirk](/home/sasha/linux-
cve/drivers/platform/x86/asus-nb-wmi.c:91) · [Backlight
branch](/home/sasha/linux-cve/drivers/platform/x86/asus-wmi.c:5302) |

### Phase 3. Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `ea856ec266c1` introduced the UX360 lid-flip
implementation in v5.11. `00aa846955fb` introduced the current enum
representation in v6.1. Both are ancestors of local `HEAD`. These date
the infrastructure. An omitted PX13 table entry has no identifiable
introducing line or first affected release. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. The original UX360
commit explains why an allowlist is necessary: the firmware device ID
also appears on laptops without a convertible hinge. |
| 3.3 Related history | `73fcbad69111` selected the same lid-flip path
for the TP200s. The recent PX13 commit `6303451189a6` maps the separate
ProArt button, event `0x8b`. It does not handle the hinge. |
| 3.4 Author | Path-limited author history found this candidate on its
upstream ancestry and no Tinoy Thomas commits under
`drivers/platform/x86` at local `HEAD`. `MAINTAINERS` lists Ilpo
Järvinen, the reviewer, as an x86 platform-driver maintainer. |
| 3.5 Prerequisites | The DMI callback, enum, firmware ID, notification
handler, and input switch all exist locally. The candidate introduces no
helper or dependency on a companion patch. |

### Phase 4. Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` found the August 5 submission by
author and subject after its patch-ID query returned a server error.
`-a` found v1 only. The retrieved thread contains the submission and
Ilpo’s September 16 reply, with no objection, requested change, or
stable nomination in either message. [Original
submission](https://patch.msgid.link/20260805105618.30736-1-yo@t69.dev)
· [Maintainer reply](https://lore.kernel.org/all/178951448930.41627.6418
065202371869211.b4-ty@b4/) |
| 4.2 Recipients and review | `b4 dig -w` and the original headers
agree: the patch went to `platform-driver-x86@vger.kernel.org`, with the
author on Cc. Ilpo replied and supplied the review recorded in Git.
[Subsystem maintainers](/home/sasha/linux-cve/MAINTAINERS:29629) |
| 4.3 Hardware report | The Linux submitter supplied the raw DSTS
readings. Independently, an HN7306WV owner reported WMI event 250
(`0xfa`) on transitions under Windows. Their attached scans show device
`00060062` changing from `0` to `1`. This corroborates the firmware
behavior. The number of affected Linux users and an independent on-
device test of the patched kernel remain unknown. [Owner’s report and
scans](https://github.com/seerge/g-helper/issues/4001) |
| 4.4 Series | The maintainer’s reply identifies the patch as `[1/1]`.
The diff and revision search agree that it stands alone. |
| 4.5 Stable discussion | Direct stable-list searches returned HTTP 403.
Searches through b4’s configured archive returned 404. No separate
stable-list discussion could be verified. |

### Phase 5. Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The two changed objects are the quirk
definition and the `asus_quirks[]` table. |
| 5.2 Callers | `asus_nb_wmi_init()` registers the driver.
`asus_wmi_probe()` calls `asus_wmi_add()`, which invokes
`asus_nb_wmi_quirks()` through `detect_quirks`, then calls
`asus_wmi_input_init()`. The existing `tablet_mode_sw` override still
takes precedence over the DMI selection. [Quirk
selection](/home/sasha/linux-cve/drivers/platform/x86/asus-nb-wmi.c:568)
|
| 5.3 Callees | `asus_wmi_tablet_sw_init()` queries the device, checks
the result, enables `EV_SW/SW_TABLET_MODE`, reports the initial state,
and records the device and event IDs. The state helper checks presence
and reads bit 0. A failed query does not register the switch. [State
decoding](/home/sasha/linux-cve/drivers/platform/x86/asus-wmi.c:629) ·
[Switch initialization](/home/sasha/linux-cve/drivers/platform/x86/asus-
wmi.c:715) |
| 5.4 Reachability | A physical fold invokes `asus_wmi_notify()` →
`asus_wmi_handle_event_code()` → `asus_wmi_tablet_mode_get_state()` →
`input_report_switch()` and `input_sync()`. Resume and hibernation
restore also refresh the state. Userspace receives the switch through
the existing `Asus WMI hotkeys` input device. [Event
dispatch](/home/sasha/linux-cve/drivers/platform/x86/asus-wmi.c:4740) |
| 5.5 Similar patterns | The local UX360 and E205SA entries select the
same device ID and event. Keyboard-dock models use a separate, inverted
path. The PX13 selects the non-inverted path, consistent with its folded
reading of `1`. [Existing model entries](/home/sasha/linux-
cve/drivers/platform/x86/asus-nb-wmi.c:473) |

### Phase 6. Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` and the Makefile identify
**v7.3.6**. Its ASUS notebook DMI table has no HN7306WV entry. A source-
based matching check selected the default quirk for a representative
PX13 DMI string and the new quirk after the patch. |
| 6.2 Backport difficulty | **Clean apply.** The local driver file and
the candidate’s parent have the identical Git blob `aeb461b1644dd`. `git
apply --check --verbose` passed. An isolated copy of the patched source
compiled as an x86-64 driver object against the checkout’s prepared
headers. |
| 6.3 Equivalent fixes | Local source and path-limited history show the
ProArt key mapping and the manual tablet-mode override. Neither provides
automatic PX13 hinge detection. |

### Phase 7. Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The change is in the ASUS x86
notebook platform driver. Its DMI selection limits the behavior change
to matching machines. |
| 7.2 Activity | The latest 20 commits under `drivers/platform/x86`
include fixes across several drivers. The ASUS notebook file’s own
recent history includes model quirks and key mappings. The lid-flip
implementation predates that recent activity. |

### Phase 8. Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | HN7306WV systems using `CONFIG_ASUS_NB_WMI`, which
depends on `CONFIG_ASUS_WMI`, under the default tablet-mode setting.
[Driver configuration](/home/sasha/linux-
cve/drivers/platform/x86/Kconfig:301) |
| 8.2 Trigger | The omission is visible at input-device registration and
on ordinary fold/unfold transitions. A person physically moving the
hinge needs no kernel privilege. The traced trigger is a firmware
notification. |
| 8.3 Severity | **MEDIUM functional impact.** Input consumers lack a
reliable current tablet/laptop state on this convertible. The evidence
establishes an input-reporting failure, with no reported crash,
corruption, or security impact. |
| 8.4 Trade-off | **High benefit for affected machines, low overall
regression risk.** The patch enables initial and ongoing state reporting
with a narrow model match. The specific residual risk is the conditional
panel-backlight call identified in step 2.4. |

### Phase 9. Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** observed firmware behavior, independently
corroborated polarity and event, established local implementation,
maintainer review, clean application, and passing build and focused
checks. **Against:** the extra backlight flag change. **Unresolved:**
its physical effect, end-to-end testing on a PX13 running patched
v7.3.6, the first affected PX13 release, and separate stable-list
discussion. |
| 9.2 Rules | **1. Correct and tested — PASS** for the hinge mapping,
with firmware evidence, compilation, DMI checks, and a host-side test of
the driver helpers. **2. Real user-visible bug — PASS. 3. Important
issue — PASS** as a hardware quirk correcting a missing input state.
**4. Small and contained — PASS**, 13 added lines in one file. **5. No
new API or feature infrastructure — PASS**, the switch and handler
already exist. **6. Applies locally — PASS**, verified directly. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | **Hardware-specific quirk for an existing driver.**
The local stable rules explicitly include hardware quirks. |
| 9.4 Decision | Backport to the checked-out v7.3.6 tree. The verified
hinge-reporting benefit outweighs the model-specific backlight
uncertainty. |

### Verification

- **Phase 1** — Located the candidate by subject in path-limited
  history. `git show -s --format=fuller` verified the author, committer,
  body, dates, and four trailers.
- **Phase 2** — `git show --numstat` and the diff verified both hunks
  and the line count. Read the default, UX360, and candidate
  initializers, the DMI matching implementation, the keymap, and the
  backlight flag consumer.
- **Phase 3** — Range-limited `git blame`, `git show`, path-limited file
  and author logs, and `git merge-base --is-ancestor` verified the
  historical commits, release boundaries, local prerequisites, and
  upstream ancestry.
- **Phase 4** — Ran `b4 dig -c`, `-a`, and `-w`. Retrieved and decoded
  the two-message thread mbox when the web view failed. Checked the
  independent owner report and downloaded both firmware scans directly.
  Archive errors limited the broader stable-list search.
- **Phase 5** — Semcode was unavailable. Traced registration, quirk
  selection, input setup, notification, resume, and restore directly in
  source. A host-side test compiled the checkout’s state-decoding and
  switch helpers with stubbed WMI and input endpoints. It passed initial
  open, folded, reopened, saved event `0xfa`, and missing-presence
  cases.
- **Phase 6** — Verified the release with Git and the Makefile, compared
  the file blobs, ran the patch application check, and compiled the
  patched object. DMI fixtures covered the target, a different product
  suffix, a different vendor, and the existing UX360 case. The reviewed
  source files matched `HEAD` afterward.
- **Phase 7** — Read both relevant `MAINTAINERS` entries and the latest
  20 path-limited subsystem and driver-file commits.
- **Phase 8** — Checked Kconfig, the default module parameter, the
  existing input ABI, the firmware constants, and event dispatch. The
  host identifies as Lenovo, so neither physical hinge operation nor
  panel-backlight behavior was tested locally on a PX13.
- **Phase 9** — Checked the local `stable-kernel-rules.rst` against the
  diff, hardware evidence, build, and test results. The initial sandbox
  mount failed because `/tmp` had exhausted its inodes. The checkout
  checks and isolated tests subsequently completed.

**YES**

 drivers/platform/x86/asus-nb-wmi.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/platform/x86/asus-nb-wmi.c b/drivers/platform/x86/asus-nb-wmi.c
index aeb461b1644dd..5f8cdd92aa59d 100644
--- a/drivers/platform/x86/asus-nb-wmi.c
+++ b/drivers/platform/x86/asus-nb-wmi.c
@@ -137,6 +137,10 @@ static struct quirk_entry quirk_asus_use_lid_flip_devid = {
 	.tablet_switch_mode = asus_wmi_lid_flip_devid,
 };
 
+static struct quirk_entry quirk_asus_proart_px13 = {
+	.tablet_switch_mode = asus_wmi_lid_flip_devid,
+};
+
 static struct quirk_entry quirk_asus_tablet_mode = {
 	.wmi_backlight_set_devstate = true,
 	.tablet_switch_mode = asus_wmi_lid_flip_rog_devid,
@@ -562,6 +566,15 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_z13,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ProArt PX13",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HN7306WV"),
+		},
+		.driver_data = &quirk_asus_proart_px13,
+	},
 	{},
 };
 
-- 
2.53.0

