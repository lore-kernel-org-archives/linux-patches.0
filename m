Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873769;
	b=MX8Ry7lQ0kOVzKlL5mJV8XqwabkHei+Bpp3ENkYZ679rcEyaSJrngHF5P2O4lCVhFPWZ
	 mfqLIBz5BuPt1Ybm5x1y3WFRlLksI0IcYrcASTYYX2luBWPJJW337H7Yaitnoqn2i9VV4
	 IcQEoft8ygyZnVMlQt77OjcLCQ3gGqEVwTzeM8d4rV0zS8GBBEGPamZC3VRsbLnHwAV6V
	 0cBdtEiId9pNhkFkvtcN9IGrhI3BH0bQHRzDAiuXIz6vgj23MolGYyq/DWX5R89hP4N7l
	 TfSf0aObQ/OB6RIen9WG0H4L4nyYZ6lt9eO6D8rIcTcgQo0KWaQHUczuj7WAgQQEMKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=hK1ePRvwmv2KmkplUYOKQd0qDvSwf2oVgeCOLt8NXww=;
	b=uHgfrnxqAqQZQIS+h0ONyuzXo+FKE7TmeSb+a83TkYWCOv2TI1FAb4Ge5A/JTB1lOJ+A
	 YWY2eW6CnCR55hfMLQIx7y0iBiqyMo7U0TUGqAv+MD0dr+G2ACtCS0+3db5aQunaPjrDS
	 pUwDk0aSN6/EhE2WOsouoegM7c9IGoRQeAUCfzjasVsclrvwv/0cvlDuWxu+mScQt/OOO
	 mjixx99nGAZQe8rlKRc/yhgKUpSJb26Y+4nymmvA6LPQLOM6/rtCmz+jyIAuceZCeuVaz
	 ZR0sp5JPeK2gFm/c1DdJCdyw36hbDu7hRL+R1b+UqMG0u7QOvYexpJgKbEdskpSc00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iebfJJuI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A22606F672;
	Mon, 21 Dec 2026 17:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iebfJJuI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1371F00AC4;
	Mon, 21 Dec 2026 17:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873768;
	bh=hK1ePRvwmv2KmkplUYOKQd0qDvSwf2oVgeCOLt8NXww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iebfJJuI4XPiR67F9zfZXbFYn1z2pt/t9thgICW+jZ8QY7g15u8aHetPW5bgsn8+A
	 ILB3OHkIgY+uQWEJwyZMgnCO1p72cDim+FzGLWebZgFdxHXoaOQ1d3/dqaW/kgbITc
	 DncFirmzcjKWVe0zhnBNTOcCe5Ifv0nZR4bB69PAxiEMQ6iavbMPh57LXeI5bhgrkG
	 yCwsIfq+cxnrZFfvpEmDXGIp3Ypoqk9qziymMclesqYH20GQD08tJ6UDWjHBDidlru
	 pUv1fa7oS3fwau49syOKl0TL81aIOdwo8E2kOYqW6Pl7yuvmgw0+wpntNQaoWvHRU5
	 HjMIJWruLqG1g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tianchu Chen <flynnnchen@tencent.com>,
	Brian Norris <briannorris@chromium.org>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	amitkarwar@gmail.com,
	ganapathi017@gmail.com,
	sharvari.harisangam@nxp.com,
	huxinming820@gmail.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mwifiex: bound SDIO fw dump count by memory table size
Date: Mon, 21 Dec 2026 11:53:47 -0500
Message-ID: <20261221171316.1184659-312-sashal@kernel.org>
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

From: Tianchu Chen <flynnnchen@tencent.com>

[ Upstream commit dbca9dfd3bfc6fd3592a0fee997bf418f805c321 ]

mwifiex_sdio_fw_dump() reads the number of memory regions (dump_num)
from a device register and uses it to index the static 15-entry
mem_type_mapping_tbl[] without any bounds check.  A bogus device can
report a dump_num larger than the table; each out-of-table loop
iteration then reads entry->mem_name and entry->done_flag and stores
a vmalloc pointer and a device-controlled size past the end of the
table, into adjacent .data (up to ~5.6KiB when dump_num is 255).

The dump path runs after command timeouts or firmware crashes, so a
bogus device can first force an error to trigger the dump and then
report a bogus dump_num.

Limit dump_num to the table size instead of aborting the dump. This
is not expected to change the behavior on normal devices.

Discovered by Atuin - Automated Vulnerability Discovery Engine.

Assisted-by: LLM
Signed-off-by: Tianchu Chen <flynnnchen@tencent.com>
Acked-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/33a45fd59b5569cbce79142d2e012e191989ec26@linux.dev
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: mwifiex: bound SDIO fw dump count by memory table size (upstream
dbca9dfd3bfc6), evaluated for v7.3.6

**Recommendation: backport.** The fix is a 3-line clamp that stops a
device-supplied count from writing past a 15-entry static table into the
driver's `.data`. The buggy loop has been there since v3.17, and the
patch applies to this tree without changes. The main point against:
Johannes Berg removed the author's `Fixes:` and `Cc: stable` tags when
he applied it, and the trigger needs a misbehaving SDIO device.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem: `wifi: mwifiex:` (SDIO). Verb: "bound".
  Intent: limit the device-reported number of dump regions to the size
  of the static table.
- **1.2 Tags.**
  - Committed version: `Assisted-by: LLM`, author SoB (Tianchu Chen,
    Tencent), `Acked-by: Brian Norris` (mwifiex reviewer), `Link:` to
    the v2 posting, SoB from Johannes Berg (wireless maintainer).
  - No Reported-by, Tested-by or syzbot. The bug was found by the
    "Atuin" automated vulnerability tool.
  - The submitted v1 and v2 both carried `Fixes: 54881c6b37c8d
    ("mwifiex: add firmware dump feature for SDIO")` and `Cc:
    stable@vger.kernel.org`. Both were removed when the patch was
    applied.
- **1.3 Body.**
  - `dump_num` is a `u8` read from a device register.
  - It indexes the 15-entry static `mem_type_mapping_tbl[]` with no
    bounds check.
  - Each iteration past the table reads `mem_name` and `done_flag`, and
    writes a vmalloc pointer and a device-controlled size into adjacent
    `.data` (about 5.6 KiB at `dump_num` = 255).
  - The dump runs after command timeouts or firmware crashes, so a bogus
    device can cause a timeout first and then report a bad count.
- **1.4 Hidden fix?** No. It openly fixes an out-of-bounds write.

## Phase 2: Diff

- **2.1 Scope.** One file,
  `drivers/net/wireless/marvell/mwifiex/sdio.c`, +3 lines in
  `mwifiex_sdio_fw_dump()`.
- **2.2 Flow.**
  - Before: the loop runs `dump_num` times (up to 255) over a 15-entry
    table.
  - After: `dump_num` is clamped to `ARRAY_SIZE(mem_type_mapping_tbl)`
    and the dump continues.
  - Only the firmware-dump error-recovery path is affected.
- **2.3 Bug type.** Out-of-bounds read and write on a static array,
  indexed by a value the device controls.
- **2.4 Quality.**
  - Obviously correct.
  - Devices reporting 15 or fewer regions behave exactly as before.
  - Devices reporting more used to corrupt memory and now dump only 15
    regions.
  - v1 aborted the dump instead; v2 switched to clamping, and Brian
    Norris called that "probably a better one".
  - Regression risk is effectively zero.

## Phase 3: Git history

- **3.1 Blame.** The `dump_num` read and the loop come from
  54881c6b37c8d (Amitkumar Karwar, 2014-06-19), first released in v3.17.
- **3.2 Fixes target.** 54881c6b37c8d is in this tree (`git merge-base
  --is-ancestor` succeeds). The table in this tree is the same 15
  entries (lines 500-516).
- **3.3 File history.** Recent changes to `sdio.c` in 7.3 are unrelated
  (host MLME, constify). Upstream after v7.3 the file has only this fix
  plus treewide kmalloc conversions. It is a standalone patch, not part
  of a series.
- **3.4 Author.** An outside contributor who sent several Atuin-found
  fixes in the same period (also libertas 076e00b142a25 and cw1200
  d4b21975f47b1).
- **3.5 Dependencies.** None. `ARRAY_SIZE` and the static table are
  already there.

## Phase 4: Mailing list

- **4.1 Revisions.** `b4 dig -a` found two:
  - v1 (2026-09-04) aborted the dump with an error message.
  - v2 (2026-09-23) clamps instead; this is the committed version.
  - Patchwork marked v1 "Changes Requested" without any comment on the
    list.
- **4.2 Review.**
  - On v1, Brian Norris wrote: "I'm not sure if we're in the business of
    distrusting SDIO registers, but sure? Acked-by". He also pointed out
    that the per-region size register can drive very large allocations.
  - On v2 he gave an `Acked-by` and preferred the clamp.
  - Neither version received a NAK.
- **4.3 Bug report.** None. The issue was found by a tool.
- **4.4 Related patches.**
  - The libertas and cw1200 siblings from the same author also had
    `Fixes:` and `Cc: stable` removed by Johannes. I confirmed this on
    the lore posting for libertas.
  - Johannes kept `Cc: stable` on 8 of 113 wireless commits he applied
    after v7.3, including 3 that went through wireless-next during the
    merge window. So the removal was a choice about these patches, not
    his routine for wireless-next.
  - I found no message from him explaining why.
- **4.5 Stable list.** No discussion of this patch found on lore.

## Phase 5: Code semantics

- **5.1 Function modified:** `mwifiex_sdio_fw_dump()`.
- **5.2 Callers.**
  - `mwifiex_sdio_device_dump_work()` (when `fw_dump_enh` is not set),
    run from `mwifiex_sdio_work()`.
  - That work is queued by `mwifiex_sdio_device_dump()`
    (`if_ops.device_dump`).
  - `device_dump` is called from the command-timeout path in
    `cmdevt.c:1015`, just before the card reset. `sdio.c:950` also sets
    the same dump bit.
- **5.3 Callees.** `sdio_readb()`, `mwifiex_sdio_rdwr_firmware()` and
  `vmalloc()`. The pointer and size are stored into the (out-of-bounds)
  table entry.
- **5.4 Reachability.** Not reachable from userspace. It needs the SDIO
  device to time out or crash and then report a count over 15. Only
  chips with `can_dump_fw = true` take this path; six of the ten chip
  descriptors in `sdio.c` have it.
- **5.5 Similar patterns.** `mwifiex_pcie_fw_dump()`
  (`pcie.c:2712-2723`) has the same unbounded `fw_dump_num` loop, and it
  is still unfixed upstream. That is a separate gap and does not affect
  this decision.

## Phase 6: This tree (v7.3.6)

- **6.1** The buggy code is present, identical to the upstream pre-
  image. The blob hash `f039d6f19183a` matches the patch's `index` line.
- **6.2** `git apply --check` succeeds; it applies cleanly.
- **6.3** No related fix is in `stable/linux-7.3.y`. 7.3.y is the newest
  stable branch (7.4 is not released), so no newer tree is waiting on
  it.

## Phase 7: Subsystem

- **7.1** The mwifiex SDIO driver (Marvell/NXP 88W87xx/89xx), used on
  embedded and ARM boards and Chromebooks. Criticality: important, but
  limited to users of this driver.
- **7.2** Moderately active: host MLME additions, plus a series of
  input-validation fixes in this cycle.

## Phase 8: Impact and risk

- **8.1 Who is affected:** users of mwifiex SDIO hardware on the
  non-`fw_dump_enh` dump path.
- **8.2 Trigger:** a firmware timeout or crash, followed by the device
  reporting a dump count above 15. That needs malicious or seriously
  broken hardware or firmware. Unprivileged users cannot trigger it.
- **8.3 Severity when triggered:** up to about 5.6 KiB of the module's
  `.data` overwritten with kernel pointers and device-chosen values.
  That is memory corruption, which can lead to a crash or worse.
  **HIGH** when hit, but rare.
- **8.4 Risk vs benefit:** the benefit is moderate (closes an OOB write;
  precedent: 7.3.y already carries 40bd161aa1544, "mm81x: validate YAPS
  receive framing", which also validates device-controlled register
  counts). The risk is close to nil: 3 lines with no behavior change for
  real devices. The balance favours backporting.

## Phase 9: Synthesis

**For:**
- Real out-of-bounds write into kernel `.data`.
- Trivial, obviously correct clamp; acked by the mwifiex reviewer.
- The author nominated it for stable.
- Bug dates to v3.17 and exists here; clean apply with no dependencies.

**Against:**
- The maintainer removed the `Fixes:` and `Cc: stable` tags, and did the
  same on two sibling patches.
- Only reachable with a misbehaving SDIO device. The reviewer doubted
  that SDIO registers need to be treated as untrusted.
- No real-world report.

**Unresolved:** why Johannes removed the stable tags. I found no stated
reason.

**Stable rules:**
1. Obviously correct: PASS (simple clamp, reviewed and acked).
2. Real bug: PASS (out-of-bounds index on a device-controlled count,
   confirmed in this tree's code).
3. Important: PASS, marginally (memory corruption, but only with bad
   hardware).
4. Small: PASS (+3 lines).
5. No new features: PASS.
6. Applies here: PASS (clean `git apply --check`).

**Exception category:** none applies.

**Decision:** the change cannot regress real hardware and closes a
memory-corruption path present since v3.17. The removed tags argue for
caution, but they don't outweigh a risk-free fix for an out-of-bounds
write.

## Verification

- [Phase 1] `git show dbca9dfd3bfc6`: tags as listed; no `Fixes:` or
  `Cc: stable` in the committed version.
- [Phase 2] Read `mwifiex_sdio_fw_dump()` in this tree
  (`sdio.c:2760-2880`): `u8 dump_num` from `sdio_readb()`, loop indexes
  `mem_type_mapping_tbl[idx]`, writes `entry->mem_ptr` and
  `entry->mem_size`. The table has 15 entries (lines 500-516).
- [Phase 3] `git blame -L 2790,2802`: lines from 54881c6b37c8d (2014).
  `git describe --contains` places it in the v3.17 merge window. `merge-
  base --is-ancestor` confirms it is in HEAD.
- [Phase 3] `git log` on `sdio.c` (HEAD and v7.3..origin/master): no
  prerequisites.
- [Phase 4] `b4 dig -a`: v1 and v2 found. The thread mbox shows v2 with
  `Fixes:` + `Cc: stable` and Brian Norris's Acked-by.
- [Phase 4] `lei q` on the v1 msgid: v1 aborted the dump; Brian's
  "distrusting SDIO registers" comment and Acked-by.
- [Phase 4] `lei q` on the libertas sibling: its submission had `Cc:
  stable`; the committed 076e00b142a25 does not.
- [Phase 4] Counted Johannes-applied wireless commits after v7.3: 113
  total, 8 with `Cc: stable`, 3 of those merged by v7.4-rc1.
- [Phase 4] `lei q` for the subject or SHA after 2026-09-01: no stable-
  list thread. `grep` in `~/vulns/cve/published`: no CVE.
- [Phase 5] `grep` callers: `device_dump` is called from `cmdevt.c:1015`
  (command timeout), leading to `mwifiex_sdio_device_dump` and then
  `mwifiex_sdio_fw_dump`. Counted `can_dump_fw = true` entries.
- [Phase 5] `pcie.c:2712-2723`: the same unbounded pattern exists on the
  PCIe path.
- [Phase 6] `git describe HEAD` = v7.3.6. Blob `f039d6f19183a` matches
  the patch pre-image. `git apply --check` is clean. Not in
  `stable/linux-7.3.y`. The fix is in v7.4-rc1.
- UNVERIFIED: the exact layout of what follows `mem_type_mapping_tbl` in
  `.data` (it depends on the compiler), and Johannes's reason for
  removing the stable tags.

**YES**

 drivers/net/wireless/marvell/mwifiex/sdio.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/sdio.c b/drivers/net/wireless/marvell/mwifiex/sdio.c
index f039d6f19183a..c15d6e1dd8f63 100644
--- a/drivers/net/wireless/marvell/mwifiex/sdio.c
+++ b/drivers/net/wireless/marvell/mwifiex/sdio.c
@@ -2795,6 +2795,9 @@ static void mwifiex_sdio_fw_dump(struct mwifiex_adapter *adapter)
 		mwifiex_dbg(adapter, ERROR, "SDIO read memory length err\n");
 		goto done;
 	}
+	/* Limit the dump count to the memory table size */
+	if (dump_num > ARRAY_SIZE(mem_type_mapping_tbl))
+		dump_num = ARRAY_SIZE(mem_type_mapping_tbl);
 
 	/* Read the length of every memory which will dump */
 	for (idx = 0; idx < dump_num; idx++) {
-- 
2.53.0

