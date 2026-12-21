Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874759;
	b=N1W31OcoGCAp01fhNoCl6s6vy2RtCBuwL0A7+cbkv4oFV3+AdOoYJ4QHgCOnZp9hDBiM
	 6AwCT9taJBlBc3y/8JWyTvJtc7/OlZka3KMqpucz6xjbN9g7M2PZ+xOd4jyzjTv18Keye
	 BR0lR8u6H4P8irGoX+i6+Dr3w7gWBGWc32zBjB07iKOiGoltTJweILRqntbWHZqpdFmaF
	 47AGyJ7QXSBZ5eZvUvisMVQB/EeX/QWXzp5joOBoySydUofTXBVWY/1cvtazuB1f+ECMH
	 Z6+9+DFbrxRNgWt+wSdcVd5Kf3awB6gWTtK2j2EJOMiapygilsy5ihwYs7KtoXDRPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zoQxXB/pi4KHON7VwN3Ie0ohX2d/rERLJH8jg451TtE=;
	b=Wa+yB+ds23k2M8C1NWMt2rKSlQJ6wstI061uKFJM4sq2W7aFepa20Q8/0H/fQEgGfEtG
	 9kyEyp+BW97GouarkYlW/765qdWQ5e074hB6ZQqD7Mqbuw32GwnJmcX7Nm8Mm2FkwBcfU
	 Q3lisgFdPPJF2rdnG2KebXtTnH9+4O3derfSVVh4KcXGHSFaQE+wZ93uxMB36zuxjh11g
	 rPymFXbalNhmDmZzgyd+rvG1sVhX5st2FBf9XS/9+fyydgjpj1olA1Rn1V0gNk78IrANL
	 LgZM/005+CUZ+LdnNCy04DK9Ay88j4P16tHuhjsZdM1NDyEH8vMd1AkucqCQmhsCwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6wr8bEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D94360B90B6;
	Mon, 21 Dec 2026 17:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6wr8bEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADEE81F000DC;
	Mon, 21 Dec 2026 17:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874758;
	bh=zoQxXB/pi4KHON7VwN3Ie0ohX2d/rERLJH8jg451TtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j6wr8bEzIvowjA2uwa2w+UHqV/QROt31wYoO59bJT3MUMAJtmnmdgb9QOGDd1YX/x
	 ehPPM543ftOlcoBmvCVqwBrjX1xJdThrSTOjHRvVnIpoL2TKb/ITfPiX+DW9zfkQwK
	 D0bRlkd1vuGY+w3DipMT0Q+5drpjQjAUpb9giVgWCoISNwncBmID/M2yxi99iVgtH0
	 ehLU+I6+8a2pfrEDveUmMc0gQnLmTmebbqasZlUceQhogTZpdB0ehuTTef94ZoTJsq
	 iMXyR2Tb/Uzpeeq9wkoPo6DTokYNiRYvswf2yKIndKHk4an0t/DWJ1WbhPDi/B8Efv
	 AODZweMoEGX1g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jiri Kosina <jkosina@suse.com>,
	synonym <20000l@pm.me>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: asus: add keyboard dock of the ASUS Transformer Book T302CHI device ID
Date: Mon, 21 Dec 2026 12:02:39 -0500
Message-ID: <20261221171316.1184659-844-sashal@kernel.org>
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

From: Jiri Kosina <jkosina@suse.com>

[ Upstream commit 428c3c7d838a5f55cca4bbd46119457549cad6d8 ]

synonym reports: "The dock (USB 0b05:182f) reports brightness on the ASUS
vendor usage page 0xff31, usages 0x10 and 0x20, which hid-asus already maps to
KEY_BRIGHTNESSDOWN / KEY_BRIGHTNESSUP. Because the device is not in
asus_devices[], it is claimed by hid-generic, which ignores the vendor page
entirely, so Fn+F5 and Fn+F6 produce no input events at all - not even a
scancode. Keys on the standard consumer page (volume) on the same device work
fine, which makes this look like a backlight or ACPI problem rather than a HID
one."

Add the device ID.

Reported-by: synonym <20000l@pm.me>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# HID: asus: T302CHI keyboard dock device ID, for the local tree
(v7.3.6)

**Verdict: backport.** This adds a device ID to a driver this tree
already has, which is an allowed stable exception. Without it, the
brightness keys on this dock produce no input events at all. The patch
applies cleanly here.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `HID: asus`; verb "add"; it adds the
USB ID of the ASUS Transformer Book T302CHI keyboard dock (0b05:182f) to
`asus_devices[]`.

**1.2 Tags.** Record:
- Reported-by: synonym <20000l@pm.me>. One real user hit this on real
  hardware.
- Signed-off-by: Jiri Kosina (HID maintainer and author).
- On the list, Benjamin Tissoires (HID co-maintainer) gave an `Acked-
  by:`, but the commit doesn't carry it.
- No Fixes:, Cc: stable, Link:, Tested-by: or syzbot tags.

**1.3 Body.** Record: the dock sends brightness on ASUS vendor usage
page 0xff31, usages 0x10 and 0x20. hid-asus already maps those to
KEY_BRIGHTNESSDOWN and KEY_BRIGHTNESSUP. Because the ID is missing, hid-
generic claims the device and drops the vendor page, so Fn+F5 and Fn+F6
send no events, not even a scancode. Volume keys on the consumer page
still work, which makes it look like an ACPI or backlight problem. No
kernel version is mentioned.

**1.4 Hidden fix?** Record: it is a hardware-enablement fix, not a
disguised one. Two hotkeys on shipping hardware are dead.

## Phase 2: Diff

**2.1 Inventory.** Record:
- `drivers/hid/hid-ids.h`: +1 line, a new `#define` for 0x182f.
- `drivers/hid/hid-asus.c`: +2 lines, a new entry in the
  `asus_devices[]` ID table.
- No functions change. Single-driver, surgical.

**2.2 Flow.** Record: before, the dock's keyboard interface binds to
hid-generic and usage page 0xff31 is ignored. After, it binds to hid-
asus with no quirk flags, and `asus_input_mapping()` maps 0x10 and 0x20
to the brightness keys.

**2.3 Mechanism.** Record: category (h), a hardware ID addition. The
entry uses `HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, ...)`, the same form
as the existing T101HA entry. Only the generic-group keyboard interface
binds, and any multitouch-group interface stays with hid-multitouch.

**2.4 Quality.** Record: obviously correct. It is the same as the
existing T101HA entry (added in 0e1f37d120ec3, v5.0-rc1), which has run
since 2018. No other HID driver uses 0x182f (`git grep 182f
drivers/hid/` returns nothing), so it cannot steal a device from another
driver. The only regression risk is on this one device.

## Phase 3: Git history

**3.1 Blame.** Record: there is no buggy line; the ID is simply missing.
The table and vendor-page mapping it relies on have been in this tree
for years. The T101HA template entry came in with 0e1f37d120ec3
(v5.0-rc1).

**3.2 Fixes: tag.** Record: none, so nothing to follow.

**3.3 File history.** Record: recent hid-asus commits in this tree
include the worker teardown hardening, "do not send keyboard init
reports to touchpads" and "always fully initialize devices". The table
end (`... T101HA_KEYBOARD) }, { }`) matches upstream exactly. The patch
is standalone, not part of a series.

**3.4 Author.** Record: Jiri Kosina is the HID subsystem maintainer.

**3.5 Dependencies.** Record: none. It uses only `HID_DEVICE`,
`HID_GROUP_GENERIC` and `USB_VENDOR_ID_ASUSTEK`, all present here.

## Phase 4: Mailing list

**4.1 Submission.** Record:
- `b4 dig` matched by patch-id to
  `<o1392s9p-6rrq-3179-289p-447n1703pp1p@xreary.bet>`, which I fetched
  with lei. Jiri posted the patch as a reply to synonym's report thread
  "ASUS T302CHI keyboard dock (0b05:182f) missing from hid-asus,
  brightness keys dead" (2026-10-16).
- There was one revision only, and the posted diff is identical to the
  commit.

**4.2 Reviewers.** Record: the patch went to linux-input, Luke Jones
(hid-asus contributor) and Benjamin Tissoires. Benjamin replied
(`<atIq520WDeOgyAJD@beelink>`): "feel free to push it to for-7.4/hid-
asus with my: Acked-by". His only comment was about the missing title
and b4 formatting. There were no NAKs and no technical concerns.

**4.3 Bug report.** Record: the original report from synonym is not
indexed on lore (the lei search found only the pull request). Its
content is quoted in the commit message.

**4.4 Series.** Record: standalone. It was merged via "[GIT PULL] HID
for 7.4 merge window" (2026-10-21), and `git describe --contains` gives
`hid-for-linus-2026102101~12`.

**4.5 Stable list.** Record: a lei search for T302CHI on stable found no
prior discussion.

## Phase 5: Code semantics

**5.1 Functions.** Record: none modified; this is an ID table entry
only.

**5.2–5.4 Reachability.** Record:
- The entry takes effect at USB enumeration of the dock. `asus_probe()`
  runs with `quirks = 0`.
- None of the T100, T100CHI or Medion branches apply, and `drvdata->tp`
  stays NULL.
- `asus_kbd_init()` only runs if the descriptor has the specific report
  IDs; this is the same path T101HA has used for years.
- `asus_input_mapping()` (hid-asus.c:1259-1262) maps vendor usages 0x10
  and 0x20 to the brightness keys. Other vendor usages return -1, and
  standard pages fall through to the default mapping, so volume keys
  keep working.

**5.5 Similar patterns.** Record: T101HA (0x183d) is the precedent,
added for the same reason ("brightness up and down are not working with
hid-generic").

## Phase 6: Local tree (v7.3.6)

**6.1 Code present?** Record: yes. The `asus_devices[]` table, the
T101HA entry and the 0xff31 brightness mapping are all present.

**6.2 Apply.** Record: `git apply --check` on the upstream patch
succeeds. hid-asus.c applies at a 26-line offset and hid-ids.h applies
cleanly.

**6.3 Related fixes.** Record: none. 0x182f appears nowhere in
drivers/hid in this tree. Nothing in linux-next refers to the commit
with a Fixes: tag or a revert.

## Phase 7: Subsystem

**7.1 Criticality.** Record: `drivers/hid/hid-asus.c`, peripheral,
affecting T302CHI owners only.

**7.2 Activity.** Record: hid-asus is actively developed, but this entry
is unaffected by that churn.

## Phase 8: Impact and risk

**8.1 Who is affected.** Record: only owners of the T302CHI dock (USB
0b05:182f).

**8.2 Trigger.** Record: every use of the dock. Fn+F5 and Fn+F6 never
work, on every boot.

**8.3 Severity.** Record: MEDIUM. Hardware functionality is lost (no
keyboard brightness control), but nothing crashes.

**8.4 Risk vs benefit.** Record:
- Benefit: real hardware gets working brightness keys.
- Risk: very low. It is 3 added lines in a table, limited to one VID:PID
  and the generic HID group, using a driver path T101HA has exercised
  for 7 years.

## Phase 9: Synthesis

**9.1 Evidence.**
- For:
  - It is a pure device ID addition to an existing driver.
  - A real user reported it.
  - It was written by the HID maintainer and acked by the co-maintainer.
  - It is the same shape as a long-standing entry.
  - It applies cleanly.
- Against: none of substance.
- Unresolved: I could not see the original report on lore, and I did not
  do a compile test. The change is a table entry using macros already
  used in the same table.

**9.2 Stable rules.**
1. Obviously correct: PASS. It is the same as the T101HA entry, and a
   maintainer acked it.
2. Fixes a real bug: PASS. The brightness keys emit nothing, as reported
   by a user.
3. Important issue: PASS under the device-ID/quirk exception. It is a
   hardware enablement fix, not a crash.
4. Small and contained: PASS, +3 lines in 2 files.
5. No new features or APIs: PASS. A device ID for an existing driver is
   allowed.
6. Applies to the local tree: PASS. `git apply --check` succeeds.

**9.3 Exception category.** Record: device ID added to an existing
driver.

**9.4 Decision.** Backport. This is a standard device-ID addition that
makes the brightness hotkeys work on the T302CHI dock. It reuses an
existing, proven binding pattern and is tiny.

## Verification
- [Phase 1] Parsed tags: Reported-by: synonym and the Kosina SoB only;
  no Fixes:, Link: or syzbot.
- [Phase 2] Diff: +1 `#define` (0x182f) and +2 table lines using
  `HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, ...)`.
- [Phase 3] `git describe HEAD` / Makefile: tree is v7.3.6.
- [Phase 3] `git show 0e1f37d120ec3`: T101HA entry added in v5.0-rc1 for
  the same vendor-page brightness reason.
- [Phase 3] `git log -- drivers/hid/hid-asus.c`: no prerequisite found.
  `git diff HEAD 428c3c7d838a5~1` shows only unrelated differences
  (kzalloc_obj, worker teardown, touchpad init guard).
- [Phase 3] Found the upstream commit 428c3c7d838a5 in linux-next/master
  and linus-next/master (`merge-base --is-ancestor` passes); `describe
  --contains` gives `hid-for-linus-2026102101~12`.
- [Phase 4] `b4 dig -c 428c3c7d838a5 -w` found the message-ids; I
  fetched both with `lei q --no-save`. Benjamin Tissoires acked the
  patch with no technical objection.
- [Phase 4] lei search: it appears in "[GIT PULL] HID for 7.4 merge
  window"; there is no stable-list discussion and the original report
  isn't indexed.
- [Phase 5] Read `asus_probe()` (hid-asus.c:1412+): with quirks 0, no
  quirk branches apply and tp is NULL, the same as T101HA.
- [Phase 5] Read `asus_input_mapping()` (hid-asus.c:1259-1262): 0xff31
  usages 0x10 and 0x20 map to KEY_BRIGHTNESSDOWN and KEY_BRIGHTNESSUP.
- [Phase 6] `git grep 182f drivers/hid/`: no existing user of this ID.
- [Phase 6] `git apply --check` of the upstream patch: succeeds (hid-
  asus.c at +26 offset).
- [Phase 6] No later linux-next commit references 428c3c7d838a (no
  follow-up fix or revert).
- UNVERIFIED: the original user report text on lore; no compile test was
  run.

**YES**

 drivers/hid/hid-asus.c | 2 ++
 drivers/hid/hid-ids.h  | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e6218abdac49c..844f6e4b839a6 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -1776,6 +1776,8 @@ static const struct hid_device_id asus_devices[] = {
 	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD },
 	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
 		USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_T101HA_KEYBOARD) },
+	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
+		USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_T302CHI_KEYBOARD) },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, asus_devices);
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 8d3ae72466dca..b2a95fa5a06df 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -218,6 +218,7 @@
 #define USB_DEVICE_ID_ASUSTEK_T100TAF_KEYBOARD	0x1807
 #define USB_DEVICE_ID_ASUSTEK_T100CHI_KEYBOARD	0x8502
 #define USB_DEVICE_ID_ASUSTEK_T101HA_KEYBOARD	0x183d
+#define USB_DEVICE_ID_ASUSTEK_T302CHI_KEYBOARD	0x182f
 #define USB_DEVICE_ID_ASUSTEK_T304_KEYBOARD	0x184a
 #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
 #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
-- 
2.53.0

