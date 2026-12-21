Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873531;
	b=lrmXRYNIo/I42WVFXCgxEe1a9cUDgiobY4tDv5SSvQWprskJ9Z56T2AC8Mn6ePRSND7N
	 Cz/v0Od7IksWds/E21X79KA7IFyVdLu5GMeKQQPMNXMKowIafaywPbxuHuM+MY3XmaOkX
	 UNLODTmJg9Esqm0unkFxBYXLsG1i0f1+fUjAON1gB8TEH2dPQqhwVKL7M9qpDS327AFgi
	 311s1EIa5gmPjl9cBAwu+18v86QCWcaqWNHjZAhFdOMzZTJqx4a+ZBRF/WYeKt+f2xngx
	 vbaZS8rEDMAxlkzryHlJ9tEUBpYzO1hQBLHJ8S9AQsoKIfN+bozzUSYr4rZ0P1WlppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=LMq7Za5yWliEZbjja3fse7QI3mPx9szZU6Ada0/I1TI=;
	b=XsSqWxcDSsd+vVpRd5QO0J7PoKSBW42qHuxT1/06bx1ihSsAETJM86fO9JNB0Wq+sG9M
	 VoCGDIV9OSnBf7Vv8f0UARN33chlyUpiZ4Hx1UXJLBfTdaHZylutc0f1bvJT8FfdVpdLD
	 isls6CERNXHBJZW57gbYPM6vNbL7ZohmZMDvJI8Fpn2a32st8sLcqlH0RhP5kWn7jWher
	 yTKQlHA11eIOlVA1fozo4eiUoAt/uzJ8ya4xTeh+vsC5rdBJAOZ3pjQ6KBqapegar5oxN
	 frgbE0AQTmXUPS55rxrEcaMVjmverSj8b/LO/LmA7AP1hcLIUWT6SfSlXzUirhLBZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKD0Z8Er;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F4B607541B;
	Mon, 21 Dec 2026 17:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKD0Z8Er
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01301F000D9;
	Mon, 21 Dec 2026 17:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873530;
	bh=LMq7Za5yWliEZbjja3fse7QI3mPx9szZU6Ada0/I1TI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKD0Z8Er8RGgzChbsEzRH5e8B/sycL78DUA79fdHYRJkaTAPw5LGHtVPU494zaZ6O
	 8vAVXlYJot5WTy4L9GEM+STSlvFuhAAvNb8Hk5OBjHXCYMZUXQE+cauQdawZnWeoCP
	 R0fwjXxvaUPwMjqdHUc2CeffInBYc509xadwsQEnaWAFbVu+BVfHvEn4XiChJ3VLxy
	 Eu6jsxVl8Sbp2INxJv3m6E+mfa/NqsKOWwndY4EXDgTY01unyGqo/5aPM3VIfIO5Il
	 +t+fWU2cODTmgEwbrfzW+5u7hWiOI5XgEVBL06UO3ztxofk6wPPuJ0Wgt6bxEvy2nO
	 26xU18y3pr6SQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Ignacio=20Mart=C3=ADn=20Arano?= <arano.ignacio@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: apple: Add "F108Pro Dongle" to the list of non-apple keyboards
Date: Mon, 21 Dec 2026 11:51:35 -0500
Message-ID: <20261221171316.1184659-180-sashal@kernel.org>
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

From: Ignacio Martín Arano <arano.ignacio@gmail.com>

[ Upstream commit 994baf0611c267040f9332358fc07237c16cd778 ]

The 2.4 GHz dongle of the AULA F108 Pro keyboard reports itself as
"Apple, Inc. Aluminium Keyboard (ANSI)" (05ac:024f), so hid-apple binds
to it and, with the default fnmode, maps F1-F12 to their media
functions. The keyboard has no Fn key visible to the host (Fn is
handled in firmware), so the function keys become unreachable.

Add its product string to the list of non-Apple keyboards so that
fnmode=3 resolves to fkeysfirst, like it already does for the SONiX
keyboards sharing the same VID/PID.

Signed-off-by: Ignacio Martín Arano <arano.ignacio@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `994baf0611c2` to the checked-out v7.3.6 tree.** The AULA
F108 Pro dongle shares an Apple USB ID, and the local driver translates
all twelve function keys when the host sees no Fn press. The one-line
quirk applies cleanly. A before-and-after test of the local driver logic
confirmed that it restores F1–F12 in automatic mode while preserving the
tested Apple, SONiX, and explicit-mode behavior. [Upstream commit](https
://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux.git/+
/994baf0611c267040f9332358fc07237c16cd778)

### Phase 1 — Commit message

- **1.1 Record:** `HID: apple:`, verb `Add`. The patch identifies the
  F108 Pro receiver by name so the driver chooses the correct default
  function-key mapping.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ignacio
  Martín Arano <arano.ignacio@gmail.com>` and `Signed-off-by: Jiri
  Kosina <jkosina@suse.com>`. There are no other trailers.
- **1.3 Record:** The author reports that the 2.4 GHz receiver presents
  USB ID `05ac:024f`, which binds to `hid-apple`. The keyboard handles
  Fn in firmware. With the default mapping, ordinary F-key presses
  become brightness, media, or other special-key events, and the user
  cannot obtain F1–F12. The message gives no affected-version range.
- **1.4 Record:** The subject describes a table addition. Its purpose is
  to restore a whole row of existing keys on supported hardware.
  [Original submission](https://lore.kernel.org/linux-
  input/20261023004419.53935-1-arano.ignacio@gmail.com/)

### Phase 2 — Diff and correctness

- **2.1 Record:** `drivers/hid/hid-apple.c` changes by **+1/−0**. The
  only edit is an initializer in `non_apple_keyboards[]`. No function
  changes.
- **2.2 Record:** Before the patch, `F108Pro Dongle` misses every table
  entry. Afterward, input configuration sets `APPLE_IS_NON_APPLE`. For
  this USB ID, automatic `fnmode=3` then resolves to mode 2 instead of
  mode 1.
- **2.3 Record:** This is a hardware-identification quirk. With Fn
  translation active and no Fn press reported, mode 1 translates an
  F-key press to its special function. Mode 2 passes the F-key through.
  [Mode selection](/home/sasha/linux-cve/drivers/hid/hid-apple.c:438) ·
  [Translation decision](/home/sasha/linux-cve/drivers/hid/hid-
  apple.c:545)
- **2.4 Record:** The fix reuses the existing matcher and event logic.
  The concrete regression risk is name overlap: the driver compares a
  **prefix**, so another `hid-apple` device whose name starts with
  `F108Pro Dongle` would also receive the quirk. Sharing `05ac:024f`
  alone is insufficient. [Name matcher](/home/sasha/linux-
  cve/drivers/hid/hid-apple.c:378)

### Phase 3 — Git history

- **3.1 Record:** Blame and release-tag ancestry date the USB ID binding
  to `4a4c879904aa` in v3.1, automatic mode to `fa33382c7f74` in v5.19,
  and the general non-Apple name table to `a0a05054583f` in v6.0. All
  three are ancestors of local `HEAD`. These dates establish the
  mechanism’s history. The first release on which someone used this
  specific dongle is unknown.
- **3.2 Record:** There is no `Fixes:` target to follow.
- **3.3 Record:** Local history contains equivalent entries for the
  SONiX KN85 (`7273acfd0aef`), EPOMAKER TH87 (`7c698de0dc5d`), and
  Endorfy Thock (`d1637ff7848a`). The AULA edit is standalone.
- **3.4 Record:** The author-filtered HID history through the candidate
  returned only this patch for Arano’s email. `MAINTAINERS` lists
  committer Jiri Kosina as a HID maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:11598)
- **3.5 Record:** The local tree has the name matcher, quirk bit, and
  mode-selection branch. The intervening upstream GANSS and T2 changes
  are unnecessary for this hunk.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  `-a` found one revision, v1. The saved thread contains the patch and
  Kosina’s acceptance reply. It contains no objection, requested
  revision, test result, or stable nomination. [Discussion
  thread](https://lore-kernel.gnuweeb.org/linux-
  input/oo5oq66r-7r2q-qp3n-r834-q53388q09o13%40xreary.bet/T/)
- **4.2 Record:** `b4 dig -w` identified HID maintainers Jiri Kosina and
  Benjamin Tissoires, the `linux-input` and `linux-kernel` lists, and
  the author. Kosina replied. The thread records no review from
  Tissoires.
- **4.3 Record:** The submission describes the symptom directly. A
  separate firsthand account includes kernel logs showing the exact HID
  name `F108Pro Dongle`, ID `05AC:024F`, and Apple driver binding. It
  also reports F-row problems. Those logs corroborate the identity used
  by the patch. The number of affected users is unknown. [Device report
  and logs](https://dumpthecore.com/blog/reverse-engineering-
  aula-f108pro-linux-fkeys/)
- **4.4 Record:** The submission is a single unnumbered patch. The
  thread and revision search identified no companion patch.
- **4.5 Record:** The searchable stable-list mirror returned no results
  for `F108Pro`. Direct access to lore returned HTTP 403, so the thread
  findings use the `b4` mbox and the archive mirror.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The changed object is `non_apple_keyboards[]`. Its
  sole direct consumer is `apple_is_non_apple_keyboard()`.
- **5.2 Record:** `apple_input_configured()` calls the matcher during
  HID input setup. On the event path, HID core calls `apple_event()`,
  which calls `hidinput_apple_event()` when `APPLE_HAS_FN` is active.
  [Configuration callback](/home/sasha/linux-cve/drivers/hid/hid-
  apple.c:765) · [Event callback](/home/sasha/linux-cve/drivers/hid/hid-
  apple.c:616)
- **5.3 Record:** The matcher uses `strncmp()` on `hdev->name`. The
  event handler uses `apple_find_translation()` and emits a changed key
  through `input_event_with_scancode()`. An untranslated key proceeds
  through normal HID input processing. [HID event
  dispatch](/home/sasha/linux-cve/drivers/hid/hid-core.c:1562)
- **5.4 Record:** An ordinary physical keypress reaches this code
  through USB HID report processing. One distinction matters: the driver
  clears `APPLE_HAS_FN` on interfaces whose descriptor lacks a
  recognized Fn usage. The fix affects interfaces that retain
  translation but receive no Fn press. The device logs show that only
  some interfaces reported the missing-usage diagnostic. [Fn
  detection](/home/sasha/linux-cve/drivers/hid/hid-apple.c:726) ·
  [Device logs](https://dumpthecore.com/blog/reverse-engineering-
  aula-f108pro-linux-fkeys/)
- **5.5 Record:** The existing SONiX entries use the same name table and
  mode-selection path. [Local quirk table](/home/sasha/linux-
  cve/drivers/hid/hid-apple.c:359)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. This checkout binds the reported USB ID with
  `APPLE_HAS_FN` and lacks the AULA name. [USB ID
  entry](/home/sasha/linux-cve/drivers/hid/hid-apple.c:1072)
- **6.2 Record:** `git apply --check --verbose` passed against the local
  file. Applying the upstream diff to a temporary copy of that file also
  succeeded. No backport adjustment is needed.
- **6.3 Record:** A local HID source search and a path-limited driver-
  history search found no AULA-specific alternative fix. The before-
  patch test confirmed the incorrect automatic mapping.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL.** The affected code is the Apple HID
  keyboard driver, built under `CONFIG_HID_APPLE`.
  [Kconfig](/home/sasha/linux-cve/drivers/hid/Kconfig:138) · [Build
  rule](/home/sasha/linux-cve/drivers/hid/Makefile:31)
- **7.2 Record:** HID is actively maintained. The latest 20 local
  `drivers/hid/` commits include driver fixes and device support. The
  Apple driver’s own history contains several comparable model-specific
  quirks.

### Phase 8 — Impact and risk

- **8.1 Record:** The documented affected population is users of the
  AULA F108 Pro through its 2.4 GHz receiver with `hid-apple` active.
- **8.2 Record:** The trigger is pressing an F-key in default automatic
  mode on the affected keyboard interface. An ordinary user encounters
  it during typing. It requires neither administrative access nor
  special timing.
- **8.3 Record:** **MEDIUM severity.** Losing all twelve function keys
  is a substantial input failure for the affected user. In the local
  test, both press and release events followed the incorrect mapping
  before the fix.
- **8.4 Record:** **High benefit for affected users, very low regression
  risk.** The patch restores all twelve keys automatically. The tests
  also covered an Apple-name control, a known SONiX name, explicit modes
  1 and 2, and an interface with Fn translation disabled.

### Phase 9 — Stable rules and decision

- **9.1 Record:** The evidence for backporting is the reported hardware
  failure, corroborating device identity, matching local code,
  successful before-and-after test, and clean application. The residual
  concerns are prefix overlap and the lack of an end-to-end test on
  physical hardware.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Compiled local configuration
and event logic passed before-and-after tests for all twelve keys. |
| Real user-visible bug | **PASS** | The submission reports inaccessible
F-keys, and device logs corroborate the driver binding and name. |
| Important issue | **PASS** | Loss of a full function row qualifies
under the documented hardware-quirk rule. |
| Small and contained | **PASS** | One initializer in one driver, +1/−0.
|
| No new feature or API | **PASS** | The entry selects an existing per-
device behavior. |
| Applies to this tree | **PASS** | The unmodified upstream hunk applies
to v7.3.6. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  workaround in an existing driver**.
- **9.4 Record:** Backport the upstream hunk unchanged to the checked-
  out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the non-merge commit by subject and driver path. Read its
full message, author, committer, and two trailers. |
| 2 | Inspected `git show --numstat` and the complete hunk.
`checkpatch.pl` reported zero errors and zero warnings. |
| 3 | Ran line-limited `git blame`, inspected the historical commits,
checked release and `HEAD` ancestry with `git merge-base --is-ancestor`,
and searched path-limited file, function, and author history. These
identified the binding, prerequisites, precedents, and maintainer role
recorded above. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both mbox messages,
checked the stable archive mirror, and inspected the firsthand device
logs. Direct lore access failed, but the original messages were
available through `b4`. |
| 5 | With semcode unavailable, used `git grep`, `rg`, and source reads
to trace configuration, Fn detection, USB report delivery, event
translation, and generic input fallback. |
| 6 | Checked the tag, Makefile version, commit ancestry, local source,
and file history. Verified clean application against the checkout and
applied the patch to a temporary copy. |
| 7 | Read `MAINTAINERS`, Kconfig, the HID Makefile, and the latest 20
path-limited HID commits. |
| 8 | Compiled a temporary userspace harness from the local driver’s
actual table, matcher, configuration callback, and event handlers. After
correcting a harness include-path error, both builds passed all six
scenarios. Only the AULA automatic-mode case with active Fn translation
changed. |
| 9 | Read the checkout’s stable rules, confirmed the candidate is in
upstream history, and evaluated the six criteria against the local
results. **Unverified:** physical-device operation with this patched
kernel, the first affected AULA release, and the installed population. |

**YES**

 drivers/hid/hid-apple.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-apple.c b/drivers/hid/hid-apple.c
index 75092eea4fd0d..80212fb4c9c15 100644
--- a/drivers/hid/hid-apple.c
+++ b/drivers/hid/hid-apple.c
@@ -357,6 +357,7 @@ static const struct apple_key_translation swapped_fn_leftctrl_keys[] = {
 };
 
 static const struct apple_non_apple_keyboard non_apple_keyboards[] = {
+	{ "F108Pro Dongle" },		/* AULA F108 Pro 2.4G dongle */
 	{ "SONiX KN85 Keyboard" },
 	{ "SONiX USB DEVICE" },
 	{ "SONiX AK870 PRO" },
-- 
2.53.0

