Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875068;
	b=1W/GYy5+Zlhu/VJ/0rbg/mFVaXj+3o1Du+QC6XW7O6wWMyYOLUjZ7phz+ygm3Us1c8Iq
	 z+vrL/eAKno/1MOYyYMy0rHoDBZ3rnUvdLq4mpVVVIpZ8vU2JdE+nDCUaO+CNUeHZvlUe
	 DM6cqEqnF/c36ZmvS7qmH26C7nvUmLYt6G7tna0A1uf/FO5OZLHVHnIEbmMf0u6V8X2+c
	 VpFTKIgzjye8olco2b79jujhWal5Q12zaQbYiewcm0i5f4UXy7BG5FBrc3NoxfpKjiyAO
	 0PkQb5zRYvpQy2XQil4BcSb4o45rZf07Qr/Gh1KotcEIlXkHVtK2yMAvCmWSSC/dgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=VQ7oWFPGltBrjbWZ+a0zasnrNB53dyeYejr/wYDxH/o=;
	b=EO1V44dg0XWiuJFm/HOlNqZBY6wO6GlS6LrjA+31S+s5EU/RL2DnPgOQI8qcxRERgrwv
	 m5zh5ktpudfGnBYKi7FjqB3n51mkfT/9ZnUZI8EhqQpzBE2xDWjKqlvpx4Lx5QnBNbqDY
	 7RqbTGQEpYbiMUH6+MlioImVLays0/GkcTt/3DfeV1Iv95B8MsjDdEKH5suu/bsFSpOe2
	 TpUJut+wSlvtnKkEx6hQmY+7i+tCBSN12hQA3GrKzk/4/8GlTfhx+YuAtwKF9KgIihmSj
	 wdWhZQ8EgEDSDEHNxMLy99Yz0zkf217tMNlybFY6Jdk8uR7F/sNo/HcAfD3UHGT0Ixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLak8b9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4106088A0D;
	Mon, 21 Dec 2026 17:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLak8b9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A897C1F000DA;
	Mon, 21 Dec 2026 17:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875068;
	bh=VQ7oWFPGltBrjbWZ+a0zasnrNB53dyeYejr/wYDxH/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mLak8b9YRWeEmN4i620+dMPTDuTdTlep5hnNYSOAwPESUpJVvsDqIw2OulbOxNuMI
	 W3DSb9bX/Zs1rw1G0aGXoIsrw30r8aU5t3oJfWnD7DdV3c6D6dMxhjcjq5LOxTD+l1
	 kZXTiYHw522yzprsckkUHgPJ4aDZkFdKjIi8lGhZY64TgX5syxyNKU3gbcLgRq993H
	 E8xgZZkMXO/xq2UIK3pTLGNmutiTOEvrUrnHzFVhyOdDDW1Siim1FXHQzbAy/AH3PS
	 NnSgH3jBT4QxBT33wqgGhtTd/m8W+0M6qsQx3m0flq6Ct/GHFqsYg6fVKr/9h4ZYJm
	 33NSni+iZcZTA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: DemonPlayer <a18165943161@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: apple: Add GANSS GS3104T PRO to the non-Apple keyboard list
Date: Mon, 21 Dec 2026 12:05:38 -0500
Message-ID: <20261221171316.1184659-1023-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: DemonPlayer <a18165943161@gmail.com>

[ Upstream commit 0eda44edbc17d4f821690d1dc7765f14a28e4550 ]

The GANSS GS3104T PRO is a tri-mode mechanical keyboard that reports
Apple's vendor and product IDs (05ac:024f) over USB, over its 2.4 GHz
receiver and over Bluetooth, so that macOS recognises it without a
vendor driver.  hid->name is built from the product string only and it
differs per connection mode:

  USB:        "HFD GS3104T PRO"   (iManufacturer is "HFD")
  2.4 GHz:    "GS3104T-PRO 2.4G"  (no iManufacturer)
  Bluetooth:  "GS3104T PRO"

All three descriptors carry the Apple Fn key usage (Usage Page 0xFF00,
Usage 0x03), so hid-apple claims the device in every mode and applies
the Apple function key layout: with the default fnmode=3,
hidinput_apple_event() resolves real_fnmode to 1 (fkeyslast), so the
F-row sends the media keys and Fn has to be held down to get F1-F12.
That is not the behaviour the keyboard has on other operating systems.

hid-apple already keeps a list of such keyboards and switches them to
the fnmode=2 (fkeysfirst) behaviour, but the match is a case-sensitive
strncmp() prefix test against hid->name and none of the three names
matches an existing entry: the "GANSS" one misses because the brand does
not appear in any of the descriptors, and "hfd.cn" does not match
either.  The non-Apple handling is thus never enabled and users have to
pass hid_apple.fnmode=2 on the kernel command line to get the expected
default.

Add all three names to non_apple_keyboards[].

Signed-off-by: DemonPlayer <a18165943161@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This adds a hardware quirk-table entry to a driver that is already in
this tree, and it applies cleanly to v7.3.6. Earlier additions to the
same list were taken into 6.12.y and 6.18.y, so it should be backported.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `HID: apple`; verb "Add"; it puts
  the GANSS GS3104T PRO on the non-Apple keyboard list so the F-row
  works as F1-F12 by default.
- **1.2 Tags.** Record: only two Signed-off-by lines (the author,
  DemonPlayer, and the HID maintainer Jiri Kosina). There is no Fixes:,
  Reported-by:, Tested-by:, Reviewed-by: or Link:.
- **1.3 Body.** Record: the keyboard reports Apple's vendor and product
  IDs (05ac:024f) over USB, its 2.4 GHz receiver and Bluetooth. All
  three HID descriptors carry the Apple Fn usage, so hid-apple claims
  it. With the default `fnmode=3`, `real_fnmode` resolves to 1, so the
  F-row sends media keys and F1-F12 need Fn held down. None of the three
  device names matches an existing list entry by case-sensitive prefix.
  Today users work around it with `hid_apple.fnmode=2` on the kernel
  command line.
- **1.4 Hidden fix?** Record: yes. Functionally this is a hardware quirk
  that corrects wrong default key behaviour on a device the driver
  already claims.

## Phase 2: Diff

- **2.1 Inventory.** Record: one file, three lines added to
  `non_apple_keyboards[]` in `drivers/hid/hid-apple.c`. No function
  changes. It is a data-table change only.
- **2.2 Flow.** Record: before, `apple_is_non_apple_keyboard()` returns
  false for this device. After, it returns true,
  `apple_input_configured()` sets `APPLE_IS_NON_APPLE`, and
  `hidinput_apple_event()` picks `real_fnmode = 2` instead of 1.
- **2.3 Category.** Record: (h) hardware workaround, a quirk-table
  entry.
- **2.4 Quality.** Record: obviously correct. All three strings are
  specific model names, so an Apple keyboard name would not prefix-match
  them. The only effect is the default fnmode on this one device; the
  user's `fnmode` parameter still overrides it. Regression risk is
  essentially zero.

## Phase 3: Git history

- **3.1 Blame.** Record: the list and the strncmp prefix match have
  existed for several releases. The tail entries came from
  `7c698de0dc5da` (EPOMAKER TH87) and `d1637ff7848a7` (Endorfy Thock,
  merged for 7.3).
- **3.2 Fixes: tag.** Record: none, so there is nothing to follow.
- **3.3 File history.** Record: the file has had a steady run of similar
  "add X to non-apple list" commits. This one is standalone, not part of
  a series.
- **3.4 Author.** Record: a one-off contributor. Jiri Kosina, the HID
  maintainer, applied it.
- **3.5 Dependencies.** Record: none. The array context matches this
  tree line for line.

## Phase 4: Mailing list

- **4.1 Original submission.** Record: `b4 dig -a` finds a single v1,
  `20261003161508.22671-1-a18165943161@gmail.com`, dated 2026-10-04. The
  applied version is that v1.
- **4.2 Reviewers.** Record: Jiri Kosina replied "Applied to
  hid.git#for-7.3/upstream-fixes". He put it in the current-cycle fixes
  branch, not the next-release feature branch, so he treated it as a
  fix.
- **4.3 Bug report.** Record: there is no separate report. The details
  in the commit message (per-mode names, the descriptor usage, the
  fnmode behaviour) come from the author's own hardware.
- **4.4 Series.** Record: standalone patch.
- **4.5 Stable history.** Record: no stable-specific discussion found.
  Precedent: the EPOMAKER TH87, SONiX KN85 and SONiX AK870 PRO entries
  were all backported to stable-push/linux-6.12.y, and TH87 and KN85
  also to 6.18.y.

## Phase 5: Code semantics

- **5.1 Functions.** Record: no function is modified. Only the table
  that `apple_is_non_apple_keyboard()` reads changes.
- **5.2 Callers.** Record: `apple_input_configured()` calls it once per
  input when the device is configured (line 775).
- **5.3 Callees.** Record: `strncmp()` over the table.
- **5.4 Reachability.** Record: triggered by plugging in or pairing the
  keyboard. Every key press then goes through `hidinput_apple_event()`,
  where the flag decides the fnmode.
- **5.5 Similar patterns.** Record: 16 entries of the same kind already
  exist.

## Phase 6: Local tree

- **6.1 Buggy code present?** Record: yes. `git describe` gives v7.3.6,
  and the list at `drivers/hid/hid-apple.c:359-376` has no GS3104T
  entry. `git merge-base --is-ancestor` confirms the upstream commit
  `0eda44edbc17d` (found in linux-next) is not in this tree.
- **6.2 Backport difficulty.** Record: `git apply --check` of the
  upstream patch succeeds, so it is a clean apply.
- **6.3 Related fixes.** Record: none. `git grep GS3104T` under
  drivers/hid finds nothing.

## Phase 7: Subsystem

- **7.1 Criticality.** Record: HID / hid-apple, a peripheral driver. It
  affects owners of this keyboard.
- **7.2 Activity.** Record: actively maintained, with frequent device-
  list additions.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: owners of the GANSS GS3104T PRO in
  any of its three connection modes.
- **8.2 Trigger.** Record: every boot or connect, deterministically. No
  special conditions are needed.
- **8.3 Severity.** Record: wrong default key mapping, with F1-F12
  unusable without Fn. This is a functional hardware usability problem,
  MEDIUM. It is not a crash.
- **8.4 Risk/benefit.** Record: real benefit for this hardware's users,
  near-zero risk from three static strings. The ratio is clearly
  favourable.

## Phase 9: Synthesis

- **9.1 Evidence.**
  - **For:** it is a hardware quirk-table entry, an explicit stable
    exception, for a driver already in this tree. It applies cleanly.
    The maintainer queued it as a current-cycle fix, and identical list
    additions went to 6.12.y and 6.18.y.
  - **Against:** the severity is a usability issue rather than a crash,
    and a kernel-parameter workaround exists.
  - **Unresolved:** there is no independent Tested-by.
- **9.2 Stable rules checklist.**
  1. Obviously correct: PASS.
  2. Real bug affecting users: PASS (wrong F-key behaviour on real
     hardware).
  3. Important issue: PASS under the hardware-quirk exception.
  4. Small: PASS (+3 lines).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS (clean).
- **9.3 Exception category.** Record: hardware quirk / workaround (a
  device-match table entry).
- **9.4 Decision.** Backport.

## Verification

- [Phase 1] Read the full upstream message via `git show 0eda44edbc17d`.
  The only tags are SoBs from the author and Jiri Kosina.
- [Phase 2] Read `hidinput_apple_event()` and `apple_input_configured()`
  in this tree. Confirmed that the `APPLE_IS_NON_APPLE` flag leads to
  `real_fnmode = 2` when `fnmode == 3`.
- [Phase 3] `git log -- drivers/hid/hid-apple.c` shows a steady series
  of earlier non-Apple list additions, including `7c698de0dc5da` and
  `d1637ff7848a7`.
- [Phase 4] `b4 dig -a` found a single v1 at
  `20261003161508.22671-1-a18165943161@gmail.com`. The saved thread
  shows Jiri Kosina applying it to `for-7.3/upstream-fixes`.
- [Phase 4] Stable precedent: TH87 and KN85 are in stable-
  push/linux-6.12.y and 6.18.y, and AK870 PRO is in 6.12.y.
- [Phase 6] `git describe HEAD` gives v7.3.6. `merge-base --is-ancestor`
  gives NOT_IN_TREE. `git apply --check` succeeds. `git grep GS3104T`
  returns nothing.
- UNVERIFIED: the descriptor details and per-mode names come from the
  commit message. I have no independent test on the hardware.

**YES**

 drivers/hid/hid-apple.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-apple.c b/drivers/hid/hid-apple.c
index f6134c5820ffd..75092eea4fd0d 100644
--- a/drivers/hid/hid-apple.c
+++ b/drivers/hid/hid-apple.c
@@ -373,6 +373,9 @@ static const struct apple_non_apple_keyboard non_apple_keyboards[] = {
 	{ "2.4G Wireless Receiver" },	/* EPOMAKER TH87 dongle */
 	{ "Thock TKL Wireless" },	/* ENDORFY THOCK TKL BT mode */
 	{ "USB Dongle" },		/* ENDORFY THOCK TKL dongle */
+	{ "HFD GS3104T PRO" },		/* GANSS GS3104T PRO USB mode */
+	{ "GS3104T-PRO 2.4G" },		/* GANSS GS3104T PRO 2.4G dongle */
+	{ "GS3104T PRO" },		/* GANSS GS3104T PRO Bluetooth */
 };
 
 static bool apple_is_non_apple_keyboard(struct hid_device *hdev)
-- 
2.53.0

