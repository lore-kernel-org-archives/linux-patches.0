Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874469;
	b=sAPJBzX8x/UUQIKRnuTT9yBR+bmNBXYn0Ip8OjpNw+q2aUQTZ4K4clG+OW7aNwTuS7Ba
	 cqKBb/7rB/WwHTmKgYLP3yykrgjL5PxzmyrKhnokbbmTDtvm5euZEv1rx/eZPFR9MJz3+
	 p1Kcm6Fy37O0u/eW1uwjNXNpbUfblH5PhB4LJO09mApRuUv0embJU5KHICBkN5bkPmkok
	 QTw1xE17+ZENByY82PC5QE0CcGrRx1ydLh6OwZU13LVif2yBgfmoq9MCLKmXT6xzqlgZh
	 aPiSDdJyxFa9+4wyeGbjxaePITZdlO0MYUGuy86/Cq0V6UhvFlBFkrwIue/PO7KGWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MLjeA8B8vlj+HknBwy2GwMw+dyQgbAtxpwUwCwe/C4w=;
	b=APXuW1EKHBYhG2WKPxnp0jMf4pwD/rDADTxhympT8mLEvtUOJ86opbg977ccacrcj59S
	 h3HHZFIy3X08LiR/3xfPZSxqFNFj6diI7ms57XC7wse3TL8yBnEthbvuefcNfiGv5+ntT
	 4B2Q/XNk5RLN/lMkNnLYe4Kh07I3l3o9Eb2sJdYvRUOJ4zugrQp7+/kYCjj5zWOZCXXB7
	 5ZJmftZB1pXbKNOH2oVAsVI45Rd0ocXiU3i7dMF0l9GZLifUvrj1SWHU0FdNh+TCIQLo9
	 OZS/uINX6ky6XInEnbFduFx+xxbr6tx4iNDlgX7tazkN3pBG88XdNJ3PVaxQ/oMlXfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4snuzxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7BF60A8833;
	Mon, 21 Dec 2026 17:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4snuzxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBACB1F000DA;
	Mon, 21 Dec 2026 17:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874469;
	bh=MLjeA8B8vlj+HknBwy2GwMw+dyQgbAtxpwUwCwe/C4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B4snuzxsccS1n0lX3h8lqZlB7pRumNZpJQqfe5wissrnwrbLPcWfWE5Ya3KKLLueq
	 BGr/WfJwieSp3tQx9NCPabZtvNgoHsjdW3JkPLtpdj0fgXMwkTdtQ42VojbOTbuQ3n
	 x4pa2Rwi3QkEvJ2Ta1Y7HQQOYTGzV310fsc4nTgw2fVhwdrKVFMCMs+Fs+BAAU9uQf
	 STLRYvHBsZbqLDnDGy2IaivKcELog5+OqXrf8n8UtplvqQvlwMW5VLtWwZlJhOvFEW
	 nBfgjz90X8FsAYSzIOmMSzrZZ4z9zCM/foNYLcykgwq9mJ0w4Q0sAgeGauu1/t2MEF
	 U5wLuUBBzljjw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shuming Fan <shumingf@realtek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	yung-chuan.liao@linux.intel.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soundwire: intel_auxdevice: add rt766/rt767 codec to wake_capable_list
Date: Mon, 21 Dec 2026 11:59:58 -0500
Message-ID: <20261221171316.1184659-683-sashal@kernel.org>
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

From: Shuming Fan <shumingf@realtek.com>

[ Upstream commit 2e9eff8847a46530ab937696f340b9d5bea2e4ef ]

rt766/rt767 have wake capability. Add it to the wake_capable_list.

Signed-off-by: Shuming Fan <shumingf@realtek.com>
Link: https://patch.msgid.link/20260929-rt766-wake-v3-1-09c0b82c72a6@realtek.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2e9eff8847a4` to the checked-out v7.3.6 tree.** Its codec
driver already recognizes RT766 and RT767, but its Intel SoundWire
controller can enumerate either codec before the driver supplies its
wake capability. In that order, the controller skips the device-number
allocation and register programming needed to recognize the codec’s wake
signal. I verified that a three-way apply produces exactly the two
intended table entries, compiled the resulting driver object, and tested
the affected callbacks. Physical wake from either codec remains
unverified.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `soundwire: intel_auxdevice`, verb `add`.
  The stated intent is to identify RT766 and RT767 as wake-capable
  peripherals.
- **1.2 Record:** The complete trailers are `Signed-off-by: Shuming Fan
  <shumingf@realtek.com>`, the `Link:` to the v3 submission, and
  `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailers. [Original submission](https://patch.msgid.link/20260929-
  rt766-wake-v3-1-09c0b82c72a6@realtek.com)
- **1.3 Record:** The author states that both codecs support wake. The
  message gives no affected version, user report, test result, or
  observed failure. The enumeration-order explanation comes from the
  code and the commit that introduced the table.
- **1.4 Record:** This is a hardware-correctness fix expressed as an ID
  addition. The table determines how the controller assigns numbers and
  configures wake routing. [Upstream commit](https://code.googlesource.c
  om/linux/torvalds/linux/%2B/2e9eff8847a46530ab937696f340b9d5bea2e4ef)

## Phase 2 — Diff

- **2.1 Record:** One file, one hunk, two insertions, zero deletions.
  Only the initializer for `wake_capable_list[]` in
  `drivers/soundwire/intel_auxdevice.c` changes. No function body
  changes.
- **2.2 Record:** Before the patch, both Realtek IDs miss the lookup.
  Afterward, manufacturer `0x025d` with part `0x766` or `0x767` matches.
  When `slave->prop.wake_capable` is already true, the existing code
  already takes the wake-capable path.
- **2.3 Record:** The defect is hardware misclassification during
  enumeration. Peripheral properties start zeroed, and `sdw_bus_probe()`
  reads the codec properties after the driver’s probe succeeds. If
  enumeration comes first, the table is what tells Intel to reserve a
  system-unique number and program the controller. The core retains that
  number for subsequent assignments. [Probe ordering](/home/sasha/linux-
  cve/drivers/soundwire/bus_type.c:119) · [Device-number
  assignment](/home/sasha/linux-cve/drivers/soundwire/bus.c:752)
- **2.4 Record:** The two pairs agree with the existing codec driver’s
  IDs. The lookup compares both fields, and allocation, programming, and
  release use the same wake-capability test. The principal resource
  constraint is the existing pool of six wake-capable numbers. [Codec
  IDs](/home/sasha/linux-cve/sound/soc/codecs/rt766-sdca-sdw.c:234) ·
  [Pool definition](/home/sasha/linux-
  cve/include/linux/soundwire/sdw_intel.h:454)

## Phase 3 — Git history

- **3.1 Record:** Blame identifies `e66f91a2d10b` as the origin of the
  table and lookup, first present in the v6.6 development cycle. Its
  message explicitly documents enumeration preceding codec probe and the
  need for a system-unique HDaudio address. The relevant omission for
  these two codecs dates to their driver support in `b50ecf5873df`,
  present by v7.3-rc1.
- **3.2 Record:** There is no `Fixes:` target to follow. Ancestry checks
  independently confirmed that the allocator, codec driver, and
  subsequent codec ID update `60e73c07b3fc` are present in this
  checkout.
- **3.3 Record:** Recent history includes equivalent table additions for
  RT721 (`8168dba757c0`) and CS42L44 (`d08e4d919739`). Upstream RT718
  and TI codec additions account for the differing patch context.
- **3.4 Record:** Shuming Fan authored the local RT766/RT767 driver and
  its additional device IDs. His SoundWire history also includes stream
  and debugfs changes. `MAINTAINERS` lists Vinod Koul and Bard Liao as
  the SoundWire maintainers. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:25714)
- **3.5 Record:** The candidate introduces no symbol or executable-code
  dependency. The existing allocator, assignment callback, and release
  callback are sufficient. The earlier series’ ASoC changes are
  addressed below.

## Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` identified v1 on September 23, v2 on
  September 24, and standalone v3 on September 29. Mark Brown asked for
  threading and a cover letter on v1. Vinod Koul confirmed application
  of v3. The retrieved threads contain no technical objection, hardware
  test report, or stable nomination. A newer-revision check found no
  later submission. The v3 email contains a stray v4 changelog template,
  whose alternate message ID returned 404. [v1
  discussion](https://lore.kernel.org/r/arPHDk4C5U4xAonI@sirena.co.uk) ·
  [v3 maintainer reply](https://lore.kernel.org/r/179101569832.158974.16
  885332546336665063.b4-ty@kernel.org)
- **4.2 Record:** `b4 dig -w` confirmed that v3 went to Vinod Koul and
  copied the Linux sound and kernel lists, Oder Chiou, and other Realtek
  recipients. Koul’s reply confirms upstream acceptance. It contains no
  independent testing endorsement.
- **4.3 Record:** The commit links to the submission. I found no
  separate RT766/RT767 wake-failure report, reproduction, or affected-
  user count.
- **4.4 Record:** In v2 this was patch 1/3. Patch 2 added generic ASoC
  machine-driver codec information and routes. Patch 3 changed codec
  initialization. Brown took patches 2 and 3 separately. The local tree
  lacks those upstream commits and the generic RT766/RT767 route
  entries. Intel bus numbering operates independently of those routes,
  so this candidate fixes enumeration on its own. Full generic sound-
  card setup is a separate matter. [v2 cover letter and discussion](http
  s://lore.kernel.org/r/20260924-rt766-v2-0-e0b63606a5e8@realtek.com)
- **4.5 Record:** Direct stable-archive queries returned HTTP 403. Two
  archive mirrors returned no matches for `rt766`. I could not establish
  a stable-specific discussion or objection.

## Phase 5 — Code semantics

- **5.1 Record:** The changed object is `wake_capable_list[]`. Its only
  lookup function is `is_wake_capable()`.
- **5.2 Record:** The lookup has three callers.
  `intel_get_device_num_ida()` selects the allocator,
  `generic_new_peripheral_assigned()` validates the assigned number and
  conditionally programs the controller, and
  `intel_put_device_num_ida()` releases the number during removal.
  [Intel callbacks](/home/sasha/linux-
  cve/drivers/soundwire/intel_auxdevice.c:127)
- **5.3 Record:** On a wake match, `ida_alloc_range()` reserves a
  system-unique number from 6 through 11. On ACE2.x,
  `intel_program_sdi()` sets the corresponding bit in the link’s
  `LSDIID` register. Lunar Lake’s low-power wake check examines exactly
  bits 6 through 11 of HDaudio `STATESTS`. [SDI
  programming](/home/sasha/linux-
  cve/drivers/soundwire/intel_ace2x.c:1118) · [Wake-status
  filter](/home/sasha/linux-cve/sound/soc/sof/intel/lnl.c:136)
- **5.4 Record:** The verified path is Cadence status work →
  `sdw_handle_slave_status()` → `sdw_program_device_num()` →
  `sdw_assign_device_num()` → Intel allocation and assignment callbacks.
  This is normal hardware enumeration. It requires no userspace syscall.
  On ACE2.x, SOF starts the bus during DSP probe, before its machine
  check. [Status handling](/home/sasha/linux-
  cve/drivers/soundwire/bus.c:1916) · [Intel startup](/home/sasha/linux-
  cve/sound/soc/sof/intel/hda.c:923) · [SOF probe
  ordering](/home/sasha/linux-cve/sound/soc/sof/core.c:375)
- **5.5 Record:** RT721 and multiple Cirrus codecs use the same table
  mechanism. The RT766/RT767 codec match table already contains both
  manufacturer/part pairs for SoundWire device versions 3 and 4.

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138e`. Both IDs are present in the codec driver and absent
  from the local Intel wake table. [Local wake table](/home/sasha/linux-
  cve/drivers/soundwire/intel_auxdevice.c:53)
- **6.2 Record:** Plain `git apply --check` failed because neighboring
  RT718 and TI entries differ. An isolated `git apply --3way --index`
  succeeded without conflict. Its output was byte-for-byte identical to
  the reviewed two-line backport and compiled successfully.
- **6.3 Record:** A path-limited history search and direct inspection
  found no equivalent local ID fix. The property-based path covers the
  case where probing has already established wake capability. The early-
  enumeration case remains exposed.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, platform-specific. This is Intel
  SoundWire peripheral enumeration and HDaudio wake routing.
- **7.2 Record:** The last 20 local SoundWire changes show active
  maintenance in enumeration, clock handling, bus validation, Intel
  controller code, and hardware quirks. The wake table itself is an
  established mechanism.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems that enumerate an
  RT766 or RT767 through the Intel SoundWire driver. The verified
  register-level wake example is Lunar Lake.
- **8.2 Record:** The trigger is device-number assignment while
  `slave->prop.wake_capable` is false. Probe ordering can produce that
  state. I found no field data on its frequency or evidence of a direct
  unprivileged software trigger.
- **8.3 Record:** **MEDIUM**, functional loss. The controller can skip
  the routing needed to recognize a low-power codec wake. The verified
  failure is the omitted programming. A missed headset event on a
  particular machine was not documented.
- **8.4 Record:** **Favorable benefit-to-risk ratio.** The fix gives two
  supported codecs the routing their hardware requires. Effects on
  allocation are confined to the existing six-slot wake pool. A full
  pool can return `-ENOSPC`, but I found no affected topology reporting
  exhaustion. [Allocator behavior](/home/sasha/linux-cve/lib/idr.c:368)

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting is the exact local ID match,
  the documented probe-order problem, the verified wake-register path,
  the successful three-way apply, and the passing object build and
  callback tests. Limitations are the finite ID pool, absent generic
  machine routes, and lack of a physical wake test or field report.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Exact codec IDs verified,
  driver object compiled, lookup and callback tests passed. Test
  coverage was software-only. |
  | Real bug affecting users | PASS | Early enumeration skips wake
  routing for hardware the codec driver recognizes. |
  | Important issue | PASS | Loss of peripheral wake is a functional
  hardware issue covered by the stable quirk rule. |
  | Small and contained | PASS | Two initializer entries in one file. |
  | No new feature or API | PASS | Both IDs select an existing
  controller behavior. |
  | Applies to this tree | PASS | Verified clean three-way application
  with exactly two insertions. |

- **9.3 Record:** The applicable exception is a hardware-specific
  device-ID addition to an existing driver’s quirk table.
- **9.4 Record:** The existing codec support and independently reachable
  bus-level fix justify the backport to v7.3.6.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited Git history. `git show`
confirmed the author, message, trailers, and commit identity. |
| 2 | Inspected the full diff, `--numstat`, local codec IDs, lookup,
allocation, release, and assignment code. Confirmed one hunk and
`+2/−0`. |
| 3 | Ran line-limited blame, file and author histories,
function/subject searches, `git show` on the introducing and related
commits, and targeted ancestry checks. These established when the
allocator and codec support appeared and which prerequisites are local.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved the v1 and v2
mailboxes, and checked for newer revisions. Initial archive fetches
returned 503. The retry recovered the matched thread. Read the replies
and cover letter, followed the commit link, and searched for bug and
stable discussion. The canonical stable search remained inaccessible. |
| 5 | Traced callers and callees in the SoundWire core, codec probe,
Intel controller, SOF startup, and Lunar Lake wake handler. Checked the
register writer, status mask, pool constants, and analogous entries. |
| 6 | Checked `HEAD`, Makefile version, relevant file contents and
history, plain application, reduced-context application, and isolated
three-way application. Compared the two successful outputs byte-for-
byte. Kbuild produced an x86-64 `intel_auxdevice.o`. The checkout’s
source file was untouched. |
| 7 | Checked SoundWire and Realtek entries in `MAINTAINERS`, Intel
driver Kconfig, and the last 20 path-limited SoundWire commits. |
| 8 | Compiled the actual lookup before and after the change. Across all
65,536 Realtek part IDs, only `0x766` and `0x767` changed. For those
parts, every manufacturer ID was checked. All 12 before/after callback
cases passed for the two codecs and an unlisted control, with the wake
property both set and clear. ID allocation, release, and register
programming used test doubles. |
| 9 | Compared the evidence against the checkout’s stable rules.
Physical wake behavior, field incidence, and the number of affected
machines remain unverified. |

**YES**

 drivers/soundwire/intel_auxdevice.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soundwire/intel_auxdevice.c b/drivers/soundwire/intel_auxdevice.c
index ece5fba7c6b76..608c3d792be76 100644
--- a/drivers/soundwire/intel_auxdevice.c
+++ b/drivers/soundwire/intel_auxdevice.c
@@ -73,6 +73,8 @@ static struct wake_capable_part wake_capable_list[] = {
 	{0x025d, 0x717},
 	{0x025d, 0x721},
 	{0x025d, 0x722},
+	{0x025d, 0x766},
+	{0x025d, 0x767},
 	{0x04b3, 0x9356},
 	{0x0102, 0x5572},
 	{0x0102, 0x5682},
-- 
2.53.0

