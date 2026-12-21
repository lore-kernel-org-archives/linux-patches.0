Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874908;
	b=ynK04CiklsAevn+2GoViTYMeFdxK+wgOuJIdPBdoS8gAIZ+SWAWV0uTyLVkf49EvT1ob
	 iSYxC8liZaJW8qIO0pi+c5HKS6kUrvO6NRndIWjiXsKUOXnRY5D1PVFCGKoQVqpf60Pnv
	 +hDqiSsUevx9TUonuBKQeBlDRaTbpFt4k5fr5muFpRn8zqP/rWMFifcP6810cCuW+TgeN
	 8TPZoOwMVh0niT8j+Kfh4X32yPlZOV9snDisTgRtYSvAgjrMMD2lbvji3nwf+c7ansTFU
	 7gUKW/cxpE36zKmOQB/+ZGegTRrypmsUpAEwdCQvSn1YwLN2IvmlwUSNIceQTNqaW6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ir+40AgJIdryqMRLvBoaoGpSRzlSuZytanGu3FLxF38=;
	b=FF7HSQlQ3YR44OlAoIC9dNf5cmaj28usO6942NsMCXIKyC4yfpnsInsEpWY2i7S04/lC
	 vwbu1M7DCfsUIKVVn6/wiSgEJCkb1ubGm74Cr9BoDIRBaiZgZv/a60KlpmRh8+SLmJWvX
	 DPQez9uKeJ9TEo0/77U09FkPMhAEEgZFJDSU7uA0HEDICw1FwuPovuj9mn3V7j+1FrIJq
	 h1gnPeEAyUqT3ugA/KePijkhgiTDIel1OpqVwu4e3OR7ECHTvQTwNAVinrEo1G9CKuZXF
	 lxNUyI4uk7Ak1rlK7b0D/pwdyhKW5X+CMEsxKbbmmUuruX/tp2eCFdJJaPMA7+F1mGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQFNy+9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36E260C045F;
	Mon, 21 Dec 2026 17:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQFNy+9D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98DBF1F000DA;
	Mon, 21 Dec 2026 17:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874908;
	bh=ir+40AgJIdryqMRLvBoaoGpSRzlSuZytanGu3FLxF38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQFNy+9DL6FBvvVwX92gIN8O1bq38bSnAPwz9meIrgcgOvEngND5qNhSiJPCfXU43
	 5ov+aOhqZwQPp5gSLaMtoUV9aTJbdPsuzfN21OV8eR5uGWms0dzmScvNY38F1vFQVg
	 kG2yDuIhoDhL7b1IkMDRV0QnaF1802G/yOeYwwWfWoBOgs+dXn7aChC2smoB32L5qe
	 HthC9scr7wMqESd2Fn/IzePjQCVQiwdYri4XAvTyi+1EZL+fgQfi/O1tEV89QvK3Xd
	 wDgcUAKL4uA56cMWYtFgbtWEAlw0OLVfQmSHGPq5UeCQaeCJjMk/p5vClGWVZaB/jL
	 QNbMsEOH4iWKQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Muhammed Sariyildiz <asiyee994@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: multitouch: Preserve class quirks when inverting orientation
Date: Mon, 21 Dec 2026 12:04:06 -0500
Message-ID: <20261221171316.1184659-931-sashal@kernel.org>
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

From: Muhammed Sariyildiz <asiyee994@gmail.com>

[ Upstream commit 6f8fb7acb3848dcb094ab22053b4194e12dc8aee ]

When exactly one coordinate axis is inverted, mt_probe() replaces the
device class quirks with MT_QUIRK_ORIENTATION_INVERT. This drops all
quirks selected for the device class. Applications created later
inherit the truncated quirk mask, which can break device-specific
contact handling.

Add the orientation quirk instead of replacing the existing mask.

Signed-off-by: Muhammed Sariyildiz <asiyee994@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6f8fb7acb384` to the checked-out v7.3.6 tree.** A device
that inverts exactly one axis loses the quirks its multitouch class
needs to interpret contacts. The one-line fix applies cleanly. A focused
test confirmed that it preserves the intended mask in all 140
combinations of the local driver’s 35 classes and four axis
configurations. [Local probe code](/home/sasha/linux-
cve/drivers/hid/hid-multitouch.c:2141) · [Focused test](/tmp/mt-
orientation-review.1npy4RJf/mask-test.c)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **HID: multitouch**, action **Preserve**. Add orientation
inversion to the selected device class’s quirk mask. |
| 1.2 | The complete trailers are `Signed-off-by: Muhammed Sariyildiz
<asiyee994@gmail.com>` and `Signed-off-by: Jiri Kosina
<jkosina@suse.com>`. There are no other trailers. |
| 1.3 | The author identifies the overwritten mask, its subsequent copy
into each HID application, and the resulting loss of device-specific
contact handling. The message names no affected model or kernel version
and supplies no crash trace or hardware test. |
| 1.4 | This is an explicit correctness fix. “Preserve” describes an
observable requirement for interpreting touch reports. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/hid/hid-multitouch.c`, one hunk in
`mt_probe()`, one insertion and one deletion. |
| 2.2 | Probe first copies `*mtclass` into the per-device state. With X
alone or Y alone inverted, `=` discards that copy’s quirk bits and
retains only `MT_QUIRK_ORIENTATION_INVERT`. The replacement `\|=` adds
the orientation bit to the copied mask. Neither-axis and both-axis
configurations skip the assignment. |
| 2.3 | **Logic error in bitmask composition.** For example, losing
`MT_QUIRK_CONTACT_CNT_ACCURATE` bypasses the guard that rejects slots
once the reported contact count has been reached. [Contact-count
guard](/home/sasha/linux-cve/drivers/hid/hid-multitouch.c:1140) |
| 2.4 | The fix modifies per-device state during initialization. It
changes one operator, uses the existing flag, and adds no allocation,
locking, or interface. Regression risk is very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identified `a2f416bf062a` (“HID: multitouch: Add quirks
for flipped axes”). Its diff introduced the exact assignment. Ancestry
checks place it after v6.2 and in v6.3-rc1, v6.3, and local `HEAD`. |
| 3.2 | There is no `Fixes:` trailer to follow. Inspection of the blame-
identified commit independently established the origin. |
| 3.3 | Recent file history includes `ef257b8be977`, which uses the
contact-count quirk to suppress ghost contacts, and `e8e60b6439ee`,
which fixes stale slots on zero-count frames. Both concern report
processing. Neither repairs the probe assignment. |
| 3.4 | The author-filtered upstream HID history returned only this
commit. The local HID maintainer entry names Jiri Kosina and Benjamin
Tissoires. Kosina signed and committed the change. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:11598) |
| 3.5 | The candidate references no prerequisite. The complete local
driver file matches the candidate’s parent byte for byte, including the
class copy, flag definition, and consumer. The fix stands alone. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `-a` found one
revision, v1, dated November 5, 2026. The retrieved thread contains an
author follow-up and Kosina’s acceptance. It contains no objection,
requested change, test result, or stable nomination. [Original
submission](https://lore.kernel.org/linux-
input/20261105174252.36714-1-asiyee994@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-
input/3o7p68o8-43s0-6rnr-r8n1-953824or254q@xreary.bet/) |
| 4.2 | `b4 dig -w` confirmed that both HID maintainers, `linux-input`,
and `linux-kernel` were recipients. Kosina replied. The retrieved thread
records no review from Tissoires. |
| 4.3 | There is no `Reported-by:` or `Link:` trailer. The original
thread identifies no affected user or hardware model. |
| 4.4 | The submission is a single `[PATCH]`. The revision and author
searches found no companion patch. |
| 4.5 | The stable-archive results contained older patches mentioning
the orientation flag. I found no discussion naming this candidate,
requesting it, or objecting to it. Direct web access and narrower
archive queries returned errors, so this finding is limited to the
records retrieved. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `mt_probe()` is the only modified function. |
| 5.2 | The multitouch driver registers it as `.probe`. On device
binding, `__hid_device_probe()` looks up the device quirks and calls the
matched driver’s probe. [HID core dispatch](/home/sasha/linux-
cve/drivers/hid/hid-core.c:2835) · [Driver callbacks](/home/sasha/linux-
cve/drivers/hid/hid-multitouch.c:2759) |
| 5.3 | After selecting the class and setting its mask, `mt_probe()`
calls `hid_parse()` and `hid_hw_start()`. During input mapping, report-
data lookup leads to `mt_find_application()` and then
`mt_allocate_application()`, which copies `td->mtclass.quirks` into the
application. [Application allocation](/home/sasha/linux-
cve/drivers/hid/hid-multitouch.c:649) |
| 5.4 | For a claimed multitouch input report, `mt_report()` calls
`mt_touch_report()`, which calls `mt_process_slot()`. That function uses
the inherited bits for contact-count filtering, duplicate suppression,
and hover handling before reporting slot state to the input layer. This
connects the probe error to userspace-visible touch events. [Report
dispatch](/home/sasha/linux-cve/drivers/hid/hid-multitouch.c:1770) ·
[Slot processing](/home/sasha/linux-cve/drivers/hid/hid-
multitouch.c:1123) |
| 5.5 | Nearby probe code adds independent HID quirks with `\|=`. The
other whole-mask assignment to `td->mtclass.quirks` is in the sysfs
setter, whose purpose is to install the supplied mask. The orientation
branch was the only assignment of this single flag to the whole class
mask. [Sysfs setter](/home/sasha/linux-cve/drivers/hid/hid-
multitouch.c:485) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `HEAD` is exactly `v7.3.6` at `1a0388846138`. The faulty
assignment is present at line 2158. The local `.config` disables
`CONFIG_HID_MULTITOUCH`; the source defect affects builds of this tree
that enable the driver. [Local assignment](/home/sasha/linux-
cve/drivers/hid/hid-multitouch.c:2158) |
| 6.2 | The driver blob at local `HEAD` and at the candidate’s parent is
`4e19a0c4d2381` in both cases. `git apply --check --index` succeeded. No
backport adjustment is needed. |
| 6.3 | The local orientation-related history and current source show no
equivalent repair. The later contact-count fixes still depend on the
class bit surviving probe. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, driver-specific.** `CONFIG_HID_MULTITOUCH` supplies
generic support for HID multitouch panels. The defect affects input
correctness on matching devices. [Kconfig](/home/sasha/linux-
cve/drivers/hid/Kconfig:820) |
| 7.2 | The last 20 local HID commits show active maintenance. The
driver’s own recent history includes contact handling, device quirks,
and timer teardown. Blame dates this particular defect to 2023. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users need a device bound to `hid-multitouch` with
exactly one HID inversion bit set. The I²C-HID driver reads
`touchscreen-inverted-x` and `touchscreen-inverted-y` independently,
providing a concrete path to this configuration. [Property
handling](/home/sasha/linux-cve/drivers/hid/i2c-hid/i2c-hid-of.c:128) |
| 8.2 | The mask loss occurs deterministically on every qualifying
probe. Ordinary touch reports then consume the incorrect state. No
timing race is required. A deployment count and a direct unprivileged
software trigger were not established. |
| 8.3 | **MEDIUM, functional input failure.** An application that relies
on the contact count can process slots beyond it. Commit `ef257b8be977`
documents hardware that leaves stale, active-looking contacts in those
slots. That corroborates the purpose of the guard. Whether that specific
device also uses single-axis inversion is unverified. |
| 8.4 | Benefit is meaningful for affected devices. Risk is very low.
The focused test verified the intended result for every local class mask
and both single-axis directions, as well as the two configurations that
skip the branch. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the faulty line in
this checkout, a verified path to contact reporting, a clean apply, and
a passing test of the exact changed logic. The limits are hardware
coverage and unknown prevalence. Neither is needed to establish that the
probe discards the class mask.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Patched driver object compiled.
All 140 focused mask cases passed. |
| Fixes a real user-facing bug | PASS | The lost bits control which
contacts produce input events. |
| Important issue | PASS | Incorrect touch reporting is a functional
hardware failure of medium severity. |
| Small and contained | PASS | One operator in one driver function. |
| No new feature or API | PASS | Preserves existing class and
orientation behavior. |
| Applies to this tree | PASS | Identical parent file and successful
indexed apply check. |

**9.3 Record:** This corrects the handling of existing hardware quirks.
It qualifies as a driver correctness fix on its own merits. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10)

**9.4 Record:** The local tree benefits from the upstream change as
written.

### Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and read the full commit message and trailers.
- **Phase 2.** Checked `git show --numstat -p`, the surrounding probe
  code, and the orientation flag definition. Confirmed one changed line
  and one modified function.
- **Phase 3.** Ran line-limited blame, inspected the introducing diff,
  checked release and `HEAD` ancestry with `git merge-base --is-
  ancestor`, and searched path-limited file, function, and author
  history. Confirmed the candidate is in upstream mainline history.
- **Phase 4.** Ran `b4 dig` in match, revision, recipient, and mbox
  modes. Read the matched submission and replies. Direct browser and
  HTTP archive access failed; `b4` and its archive backend supplied the
  thread. The broader stable search returned older symbol references and
  no exact candidate subject or SHA.
- **Phase 5.** Used `git grep`, `rg`, and source inspection to trace HID
  probe dispatch, application allocation, report dispatch, slot
  filtering, and input-event emission. Compared other quirk assignments
  in the driver.
- **Phase 6.** Checked the exact tag, Makefile version, local
  configuration, driver blob IDs, recent file history, worktree state,
  and indexed apply check. The tracked driver was unchanged by the
  review.
- **Phase 7.** Read HID Kconfig and `MAINTAINERS`, and inspected the
  last 20 local subsystem and driver commits.
- **Phase 8.** Traced the I²C inversion properties through HID quirk
  lookup. Compiled a temporary C test using the original and patched
  branch, the application-mask copy, and the contact-count guard. Across
  35 classes, all **70 single-axis cases** recovered their class bits
  and all **70 zero- or two-axis cases** matched their prior result. In
  **36 single-axis cases** whose class specified accurate contact
  counts, the guard again rejected an excess slot. [Test
  source](/tmp/mt-orientation-review.1npy4RJf/mask-test.c)
- **Phase 9.** Read the checkout’s stable rules and compiled the patched
  driver as an isolated x86-64 object with the local kernel build
  system. **Unverified:** end-to-end behavior on physical hardware, the
  affected installed population, and any stable discussion outside the
  retrieved records. `/dev/uhid` was unavailable for a virtual-device
  run.

**YES**

 drivers/hid/hid-multitouch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 4e19a0c4d2381..94e83fce90dc2 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -2155,7 +2155,7 @@ static int mt_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	if (hdev->quirks & (HID_QUIRK_X_INVERT | HID_QUIRK_Y_INVERT) &&
 	    !((hdev->quirks & HID_QUIRK_X_INVERT)
 	      && (hdev->quirks & HID_QUIRK_Y_INVERT)))
-		td->mtclass.quirks = MT_QUIRK_ORIENTATION_INVERT;
+		td->mtclass.quirks |= MT_QUIRK_ORIENTATION_INVERT;
 
 	/* This allows the driver to correctly support devices
 	 * that emit events over several HID messages.
-- 
2.53.0

