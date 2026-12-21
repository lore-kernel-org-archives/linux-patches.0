Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874642;
	b=CzadTZabe9dCpwN6bT3CnZIeGnUPJqwO2CMQnL9yuL7KjsDkrUOCJ+k399OWta2ZZfhS
	 RBdXBuPYXhuMFERAABwP8BPEujSv12HfJd+zcvHQk7NmeUCgNATuLKUySqsSfBkR4TTeV
	 SyUJhm4vawCyUtXlji9cXeSRW6F5FpGENmYIhRtU3WlXhVq84HBJblWAPLuy7ooMPeRRk
	 VHvNWHSV4Bdhms6qtQiRmr4TNCN3ETZSjqx+8vNeB5tGXcSnJb9ri7X+ZeoRPVjz84X1X
	 gqrH+XL/HW8dOk7uBUA5+bOyfKD4I4vcNmq8+8VRCO2/mgKhl9W1EjyieaUFFcGT/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qB8ueWkUNInxPSVXQwoor3ZsRiCGsr9RkJNkcM9uJMY=;
	b=ozdK9H6mG588WyjeduO9pSblIxNBIcoHQLfhK7/gNrKG2kc2vozZwy2lJnt5u7VFOr1k
	 TkzkYU50pca8NLuFaBH5jmT3By0Vfi+SjltpARAisKa3YUa6E+CIQXTw6dkgS/Tjsl0Uz
	 RVdl9A1mPGwtW4WTKO/0y47hYmiVfpYTDyn23bMzG0uCM1MBLS4npmpEI5jpgGrEIuwu2
	 VlMUh0sxv6gwE7VLtPUJvToaBteUxXUJ9ZsdlKsti/32ySNXVJ97e66cdhkgytWUEy6Zt
	 OLE1lu3iCKX8voUd7d+3uWbMYtf57nlkTGbbyclLvFs8vc5ooHXoNoFYjuA9VMolLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIvBDbAF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34896135D3A;
	Mon, 21 Dec 2026 17:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIvBDbAF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E881F000E8;
	Mon, 21 Dec 2026 17:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874641;
	bh=qB8ueWkUNInxPSVXQwoor3ZsRiCGsr9RkJNkcM9uJMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GIvBDbAFymIUpYEUOmCPRpT+rcNLjyRQq420L4QGCVn3azTw/sDX+SsH66wQP39pI
	 GCFbYJtVluLMIyD1AOMLOFiBNDl1MPo81WeaQGK3m3x2Xcz1AGU+pfWYQHMoV9yaBd
	 bwJtOGh5cw7DcpKOYDHhQKQMk1PsA62aRg2m7bR/8ts/4tKWRJ48qkD6w9Lw5VubBI
	 9m9Cd9IIldhhxv7/m0H4QO8O1F6ZojkKPO061yTOZuXs+FGbo06GJLdfHcjR6Mf7bD
	 jLBUYOvCxJNTia4xOuWTbM8EqC6O2cFd3Dcwy9vbOw16kUIbJlZ1xM28XbTHLiEEzQ
	 RNsaaW55M/ZHg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Faiz Nabi Kuchay <fkuchay@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	andersson@kernel.org,
	yung-chuan.liao@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soundwire: qcom: cache SCP_ADDRPAGE1/2 to preserve MBQ atomicity
Date: Mon, 21 Dec 2026 12:01:35 -0500
Message-ID: <20261221171316.1184659-780-sashal@kernel.org>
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

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

[ Upstream commit eb9ea1a0fa28abe7a511cb67363a0cc835a02f04 ]

qcom_swrm_xfer_msg() reprograms SCP_ADDRPAGE1/2 before every paged
transfer, even when the paging window hasn't changed. Besides the
wasted bus transactions, this breaks the atomicity that SoundWire
Classic Multi-Byte Quantity (MBQ) writes rely on: the kernel's MBQ
regmap emits an MBQ pair as two sdw_write_no_pm() calls to bit-13
aliases sharing the same page, and the intervening PAGE writes
invalidate the MBQ high-byte staging on Peripherals that observe
them.  On WCD9378 FU42 Q7.8 Channel Volume this drops the MSB byte
silently.

Per SDCA v1.1 sections 12.2.5 and 12.2.8.2.1, MBQ pairs are expected
to be atomic on the wire.  Cache the last-programmed page values per
Slave, skip the FIFO write when they match, and invalidate on
re-attach since SCP_ADDRPAGE1/2 reset to defaults on re-enumeration.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Faiz Nabi Kuchay <fkuchay@oss.qualcomm.com>
Link: https://patch.msgid.link/20260902112838.1369446-1-srinivas.kandagatla@oss.qualcomm.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Qualcomm SoundWire paging path in this 7.3.6 tree rewrites
`SCP_ADDRPAGE1/2` on every paged transfer. That inserts bus writes
between the two halves of a Multi-Byte Quantity (MBQ) update and drops
the high byte. The cache fix is already the form Vinod Koul applied
upstream, and it applies cleanly here.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Record: [soundwire: qcom] [cache] [keep SCP_ADDRPAGE1/2
programmed only when the page changes, so MBQ pairs stay atomic on the
wire]

**Step 1.2:** Record: Tags present:
- Signed-off-by: Srinivas Kandagatla
  <srinivas.kandagatla@oss.qualcomm.com> (author; Qualcomm SoundWire
  maintainer)
- Cc: Faiz Nabi Kuchay <fkuchay@oss.qualcomm.com>
- Link: https://patch.msgid.link/20260902112838.1369446-1-
  srinivas.kandagatla@oss.qualcomm.com
- Signed-off-by: Vinod Koul <vkoul@kernel.org> (SoundWire maintainer,
  applied the patch)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable. Absence of Fixes/Cc stable is expected for this review.

**Step 1.3:** Record: `qcom_swrm_xfer_msg()` programs `SCP_ADDRPAGE1`
and `SCP_ADDRPAGE2` before every paged message. The MBQ regmap sends one
logical multi-byte write as two `sdw_write_no_pm()` calls to the same
page (the data register and its bit-13 alias). The page writes that the
second call emits land between those two bytes. Peripherals that treat
an MBQ pair as atomic drop the staged high byte. On WCD9378 function
unit 42, control Q7.8 Channel Volume, the MSB disappears with no error.
SDCA v1.1 §§12.2.5 and 12.2.8.2.1 require that pair to be atomic on the
wire. The fix caches the last page per slave, skips the FIFO write when
it matches, and clears the cache on re-attach because those registers
return to their defaults on re-enumeration.

**Step 1.4:** Record: This is an explicit protocol bug fix, not a
cleanup. The "wasted bus transactions" sentence is secondary. The
failure is a silent wrong register value.

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** Record: `drivers/soundwire/qcom.c` only. Lore patch:
+28/−10. Functions touched: `qcom_swrm_ctrl` (two `s16` cache arrays),
`qcom_swrm_set_slave_dev_num()`, `qcom_swrm_xfer_msg()`,
`qcom_swrm_probe()`. Single-file surgical change.

**Step 2.2:** Record:
- Struct: add `page1_cache[]` / `page2_cache[]`, indexed like the
  existing `status[]` (`SDW_MAX_DEVICES + 1`), sentinel −1 = unknown.
- Probe: after `devm_kzalloc()`, `memset` both arrays to `0xff` so each
  `s16` is −1. `kzalloc` would leave 0, which is a valid page and would
  skip the first program of page 0.
- `qcom_swrm_xfer_msg()`: when `msg->page` is set, write `SCP_ADDRPAGE1`
  only if `page1_cache[dev_num] != addr_page1`, then store the new
  value; same for page 2. A failed FIFO write returns before the cache
  update.
- `qcom_swrm_set_slave_dev_num()`: on `SDW_SLAVE_ATTACHED`, set both
  cache slots for that device number to −1.

**Step 2.3:** Record: Logic/correctness fix on the bus command path. MBQ
high and low bytes share page bits. `SDW_SDCA_MBQ_CTL(reg)` is `reg |
BIT(13)`. Page 1 is bits 30:23 and page 2 is bits 22:15
(`SDW_SCP_ADDRPAGE1_MASK` / `SDW_SCP_ADDRPAGE2_MASK`), so bit 13 does
not change the page. Both `sdw_write_no_pm()` calls still set
`msg->page`. Today each call pushes both page registers onto the command
FIFO before the payload, so the second call's page writes sit between
the MSB and the LSB. Skipping them when the page is unchanged leaves the
pair as two data bytes back to back.

**Step 2.4:** Record: The fix matches the failure. Cache is updated only
after a successful FIFO write, so a failed page-2 program is retried and
a successful page-1 program is not repeated. `addr_page1`/`addr_page2`
are `u8`; the `s16` sentinel −1 matches no page value. Scope is the
paged branch only. Non-paged transfers never read the cache. Regression
risk is low: a stale cache would mis-direct later paged accesses, and
the only invalidation is re-attach. That matches the author's reset
claim, and the attach path is the one this driver already uses to assign
device numbers.

## PHASE 3: GIT HISTORY

**Step 3.1:** Record: `git blame` on `qcom_swrm_xfer_msg()` lines
978–990 attributes the unconditional page writes to `999f80904763f`
("soundwire: qcom: add SCP address paging support", Jorijn van der
Graaf, committed 2026-07-14). The function itself dates to
`02efb49aa805c` (2020). The bug appeared with paging support, which is
in this tree (`git merge-base --is-ancestor` exit 0). `name-rev` places
that commit in `next-20260715`, and it is contained in v7.3
(2026-10-18).

**Step 3.2:** Record: No Fixes: tag. The introducing commit is
`999f80904763f`. Its message says pages are programmed on every paged
message "rather than cached per device" and calls a cache a possible
follow-up. It also says no mainline peripheral on a Qualcomm bus set
`paging_support` yet, and names WCD9378 as the first user, verified on a
Fairphone 6. That follow-up is this patch, and it is a correctness fix,
not only a traffic cut.

**Step 3.3:** Record: Recent history of `drivers/soundwire/qcom.c` is
unrelated (mclk property, dynamic `sruntime`, port-exhaustion fix, v3.1
support). No "patch X/Y". Standalone.

**Step 3.4:** Record: Srinivas Kandagatla wrote `qcom_swrm_xfer_msg()`
and is the Qualcomm SoundWire author. Nearby commits from him on this
driver are controller fixes and version support. Vinod Koul applied this
patch.

**Step 3.5:** Record: Depends only on the paging block from
`999f80904763f`, which is already in this checkout. `msg->page`,
`addr_page1`, and `addr_page2` exist. No other commit is required.
Upstream commit `eb9ea1a0fa28` is not an ancestor of HEAD.

## PHASE 4: MAILING LIST

**Step 4.1:** Record: Lore thread https://lore.kernel.org/all/2026090211
2838.1369446-1-srinivas.kandagatla@oss.qualcomm.com/ (linux-sound,
2026-09-02). One revision. The author noted the same reprogram-every-
time pattern in the Cadence and AMD masters and deferred a core-wide
cache. Vinod Koul replied "Applied, thanks!" and recorded commit
`eb9ea1a0fa28abe7a511cb67363a0cc835a02f04`. No NAK, no requested
changes, no Cc: stable from reviewers.

**Step 4.2:** Record: To: Vinod Koul. Cc: Srini, Yung-Chuan Liao,
Pierre-Louis Bossart, linux-arm-msm, linux-sound, linux-kernel, Faiz
Nabi Kuchay. The SoundWire maintainer both received and applied it.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The
reproduction is in the commit text: WCD9378 FU42 Q7.8 Channel Volume
loses its MSB.

**Step 4.4:** Record: Single patch, not a series. The Cadence/AMD remark
is explicitly out of scope.

**Step 4.5:** Record: The thread has no stable discussion. No reason is
given for keeping it out of stable.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Record: `qcom_swrm_xfer_msg`,
`qcom_swrm_set_slave_dev_num`, `qcom_swrm_probe`.

**Step 5.2:** Record: `qcom_swrm_xfer_msg` is `sdw_master_ops.xfer_msg`.
Callers reach it through `sdw_transfer()` / `sdw_transfer_unlocked()` in
`drivers/soundwire/bus.c`. Normal slave I/O, including
`sdw_write_no_pm()`, takes `bus->msg_lock` first.
`qcom_swrm_set_slave_dev_num()` runs from `qcom_swrm_enumerate()`, which
the IRQ handler calls on `NEW_SLAVE_ATTACHED` and
`CHANGE_ENUM_SLAVE_STATUS`.

**Step 5.3:** Record: The paged branch calls
`qcom_swrm_cmd_fifo_wr_cmd()` (`u8` data, device number,
`SDW_SCP_ADDRPAGE1` 0x48 / `SDW_SCP_ADDRPAGE2` 0x49). MBQ regmap
(`regmap_sdw_mbq_write_impl`) issues two separate `sdw_write_no_pm()`
calls, so each takes and drops `msg_lock`. The page commands of the
second call are what break the pair. The cache removes those commands
when the page is unchanged. It does not add a lock across the pair; the
breakage fixed here is the controller's own inserted writes, which
happen on every MBQ update, not only under concurrency.

**Step 5.4:** Record: Reachable from any slave register write whose
address is paged. `sdw_fill_msg()` sets `msg->page` for addresses at or
above `SDW_REG_OPTIONAL_PAGE` (0x10000) when `paging_support` is set.
SDCA space extends to `SDW_SDCA_MAX_REGISTER` (0x47FFFFFF). Userspace
volume and mixer controls on such a codec hit this on every MBQ write.
In this tree, no Qualcomm codec driver sets `paging_support`
(`wcd937x`/`wcd938x`/`wcd939x` use `devm_regmap_init_sdw` and do not).
Paging-capable MBQ codecs that do exist (Realtek SDCA, es9356, and
others) are not wired to `qcom,soundwire` in `arch/arm64/boot/dts/qcom`.
The reported WCD9378 driver is not in this tree. The controller path is
live; the in-tree board DTs do not exercise it. Downstream Qualcomm
codec drivers on this controller do.

**Step 5.5:** Record: Cadence (`cdns_program_scp_addr`) and AMD
(`amd_program_scp_addr`) also program the page on every paged message.
This patch does not change them. Group device numbers 12–14 are not used
as transfer targets anywhere in the tree. `sdw_fill_msg()` rejects
paging for device 0 and 15. Slave numbers used here are
1..`SDW_MAX_DEVICES` (11), which fits `page1_cache[SDW_MAX_DEVICES +
1]`.

## PHASE 6: THIS TREE

**Step 6.1:** Record: Tree is Linux 7.3.6 (`Makefile`
VERSION/PATCHLEVEL/SUBLEVEL, `git describe` → `v7.3.6`, HEAD
`1a0388846138e`, 2026-11-23). The buggy block is present at
`drivers/soundwire/qcom.c` lines 978–990. Introduced 2026-07-14, inside
the 7.3 series (v7.3 tagged 2026-10-18). `page1_cache` is absent.

**Step 6.2:** Record: Clean apply. The blob of
`drivers/soundwire/qcom.c` at HEAD is
`55678a30cd4a1eeea7439ee403d236f0f74eb109`, the patch's preimage. `git
apply --check` on the lore mbox succeeded.

**Step 6.3:** Record: `git log --grep` on this file finds no earlier
page-cache or MBQ-atomicity fix. Upstream `eb9ea1a0fa28` is not in HEAD.

## PHASE 7: SUBSYSTEM

**Step 7.1:** Record: `drivers/soundwire/` — Qualcomm SoundWire master.
Criticality IMPORTANT for Snapdragon audio (every recent qcom
laptop/phone with this controller), PERIPHERAL relative to the whole
kernel. The bug is confined to paged transactions.

**Step 7.2:** Record: The file is actively maintained through 2026 (v3.1
support, paging, port allocation fixes). Paging itself is new in this
series, which is why the MBQ interaction showed up now.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Record: Driver-specific. Qualcomm SoundWire masters, and
only slaves that both advertise paging and issue MBQ (or any other back-
to-back paged pair that must be atomic). Current in-tree qcom codecs do
not set `paging_support`, so their traffic does not enter the changed
branch.

**Step 8.2:** Record: Every MBQ write to a paged register. That is the
normal path for an SDCA volume/gain control, not an error path. An
unprivileged user who can change the mixer can hit it. It is not timing-
dependent: the page writes are inserted on every second half of the
pair.

**Step 8.3:** Record: Silent wrong peripheral register value (high byte
discarded). No oops, hang, or host-memory corruption. For a channel-
volume control that is a mis-programmed gain. Severity HIGH for machines
that actually do paged MBQ on this controller, and not user-visible on
the in-tree qcom codecs that never page.

**Step 8.4:** Record: Benefit is high on the paging path this series
just added: volume and other multi-byte SDCA controls keep both bytes.
Benefit is nil for non-paging codecs, and their behavior stays the same
because `msg->page` stays false. Risk is low: about 20 lines, no new
API, no lock-order change, error returns unchanged, clean apply onto
this exact file. A stale cache after a reset that did not go through
`qcom_swrm_set_slave_dev_num()` would be worse than the original bug.
The attach IRQ and the `clock_stop_not_supported` resume path both run
`qcom_swrm_enumerate()` (resume waits on `ctrl->enumeration`, which that
function completes). Clock-stop that keeps the slave context leaves the
page registers intact, so the cache stays valid.

## PHASE 9: SYNTHESIS

**Step 9.1:** Record:
- For: reproduced silent MSB loss; mechanism matches
  `regmap_sdw_mbq_write_impl()` plus `qcom_swrm_xfer_msg()`; small;
  maintainer-applied; paging support that introduced it is in 7.3.6;
  patch applies with no fuzz; non-paging codecs do not execute the new
  branch.
- Against: no in-tree qcom codec sets `paging_support`, and WCD9378
  itself is not in this tree, so a stock 7.3.6 userspace on in-tree DTs
  does not hit it. No Fixes: or stable tag (not a reason to reject).
  Cadence/AMD are left unchanged on purpose.
- Unresolved: none that affect the verdict. The SDCA section citations
  were not re-read from the MIPI PDF; the kernel MBQ sequence and the
  qcom page writes were.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. The control flow is local and
   matches the stated wire sequence. The author hit it on WCD9378
   volume. Vinod Koul applied it unchanged.
2. Fixes a real bug that affects users? PASS. Paged MBQ writes on this
   controller lose the high byte. The paging feature those writes need
   was merged into this tree for that class of codec.
3. Important? PASS. Silent corruption of codec control values (channel
   volume), not a crash. Serious for any device that uses the path;
   harmless when paging is off.
4. Small and contained? PASS. One file, +28/−10.
5. No new features or APIs? PASS. Same `xfer_msg` behavior, fewer FIFO
   commands when the page is unchanged.
6. Applies to this tree? PASS. `git apply --check` succeeded; preimage
   blob matches.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a contained correctness fix.

**Step 9.4:** Backport it to this 7.3.6 tree. The broken page
reprogramming is already shipped here, the repair does not depend on
anything missing, and devices that never page keep the old command
stream.

## Verification

- [Phase 1] Parsed the supplied message and the lore original: subject,
  SOB Kandagatla, Cc Kuchay, Link msgid
  `20260902112838.1369446-1-srinivas.kandagatla@oss.qualcomm.com`, SOB
  Vinod Koul. No Fixes/Reported-by/Cc stable.
- [Phase 2] Diff is one file. Confirmed `SDW_SDCA_MBQ_CTL` is `reg |
  BIT(13)` (`sdw_registers.h:352`), page masks are bits 30:23 and 22:15,
  and `regmap_sdw_mbq_write_impl()` is two `sdw_write_no_pm()` calls
  (`regmap-sdw-mbq.c:82-91`). Current `qcom_swrm_xfer_msg()` always
  writes both page registers when `msg->page` is set (lines 978–990).
- [Phase 3] `git blame -L 972,990 -- drivers/soundwire/qcom.c` →
  `999f80904763f`. `git merge-base --is-ancestor 999f80904763f HEAD`
  exit 0. `git merge-base --is-ancestor eb9ea1a0fa28 HEAD` exit 1. `git
  show 999f80904763f` describes the uncached page program and names
  WCD9378 as not yet in mainline.
- [Phase 4] `curl` of the lore raw message and `t.mbox.gz`: single v1,
  Vinod Koul "Applied" as `eb9ea1a0fa28`. No other replies.
- [Phase 5] `xfer_msg` is the only qcom master op (`qcom.c:1148`).
  `sdw_transfer()` holds `msg_lock` (`bus.c:298`). `paging_support`
  grep: set by non-qcom codecs and by DisCo `mipi-sdw-paging-supported`;
  not set in `wcd937x-sdw.c`, `wcd938x-sdw.c`, or `wcd939x-sdw.c`. No
  `wcd9378` / `WCD9378` driver in the tree. `SDW_MAX_DEVICES` is 11.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile `VERSION = 7`,
  `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `git rev-parse
  HEAD:drivers/soundwire/qcom.c` → `55678a30cd4a1…`, matching the patch
  index. `git apply --check` on the mbox printed `Checking patch
  drivers/soundwire/qcom.c` and exited 0.
- [Phase 7] Subsystem path `drivers/soundwire/qcom.c`; recent log
  includes paging, v3.1, and port fixes.
- [Phase 8] Failure mode taken from the commit and matched to the two-
  write MBQ sequence. Attach invalidation is in the enumerate path used
  by the slave-status IRQ (`qcom.c:745-754`) and by the reset resume
  path that waits on `enumeration`.
- UNVERIFIED: MIPI SDCA PDF text for §§12.2.5 and 12.2.8.2.1 was not
  fetched. The kernel sequence that inserts page writes between the MBQ
  bytes was verified in-tree.

**YES**

 drivers/soundwire/qcom.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index c5e48e8a84429..3ee64a7496364 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -221,6 +221,9 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
+	s16 page1_cache[SDW_MAX_DEVICES + 1];
+	s16 page2_cache[SDW_MAX_DEVICES + 1];
 };
 
 struct qcom_swrm_data {
@@ -630,6 +633,10 @@ static void qcom_swrm_set_slave_dev_num(struct sdw_bus *bus,
 		mutex_lock(&bus->bus_lock);
 		set_bit(devnum, bus->assigned);
 		mutex_unlock(&bus->bus_lock);
+
+		/* Re-attach resets SCP_ADDRPAGE1/2 to defaults; invalidate. */
+		ctrl->page1_cache[devnum] = -1;
+		ctrl->page2_cache[devnum] = -1;
 	}
 }
 
@@ -976,17 +983,25 @@ static enum sdw_command_response qcom_swrm_xfer_msg(struct sdw_bus *bus,
 	int ret, i, len;
 
 	if (msg->page) {
-		ret = qcom_swrm_cmd_fifo_wr_cmd(ctrl, msg->addr_page1,
-						msg->dev_num,
-						SDW_SCP_ADDRPAGE1);
-		if (ret)
-			return ret;
+		if (ctrl->page1_cache[msg->dev_num] != msg->addr_page1) {
+			ret = qcom_swrm_cmd_fifo_wr_cmd(ctrl, msg->addr_page1,
+							msg->dev_num,
+							SDW_SCP_ADDRPAGE1);
+			if (ret)
+				return ret;
 
-		ret = qcom_swrm_cmd_fifo_wr_cmd(ctrl, msg->addr_page2,
-						msg->dev_num,
-						SDW_SCP_ADDRPAGE2);
-		if (ret)
-			return ret;
+			ctrl->page1_cache[msg->dev_num] = msg->addr_page1;
+		}
+
+		if (ctrl->page2_cache[msg->dev_num] != msg->addr_page2) {
+			ret = qcom_swrm_cmd_fifo_wr_cmd(ctrl, msg->addr_page2,
+							msg->dev_num,
+							SDW_SCP_ADDRPAGE2);
+			if (ret)
+				return ret;
+
+			ctrl->page2_cache[msg->dev_num] = msg->addr_page2;
+		}
 	}
 
 	if (msg->flags == SDW_MSG_FLAG_READ) {
@@ -1561,6 +1576,9 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	if (!ctrl)
 		return -ENOMEM;
 
+	memset(ctrl->page1_cache, 0xff, sizeof(ctrl->page1_cache));
+	memset(ctrl->page2_cache, 0xff, sizeof(ctrl->page2_cache));
+
 	data = of_device_get_match_data(dev);
 	ctrl->max_reg = data->max_reg;
 	ctrl->reg_layout = data->reg_layout;
-- 
2.53.0

