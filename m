Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874501;
	b=NxLfoalnyPTmwm1tGr0zwyivwm6uCES6LJPCjlODDGYd07dSWrF34QRc76TVPg+5hTYn
	 YAR5cmv6AelVbZcieTmhCwvU1lDzxAJHuVGGlrKJT4SG2Vkugxkd4C89tD+1W1/slQPi1
	 p0fGxxcKt17HipPXE+gEPysl/MZN/mRFadvugoz/DS9hiDdlg0Lvapaomcg1x3BzfMvW2
	 m3r3p4VZmvtBeSsmqiytdth1rg1BityPGOIw9Cp0MEeZHkT4rpQQCNhzZYR+zTZpMQ49Q
	 2gXjogZnuK8FhGnyY7jvjni37qjyMmKidbW1KynPDoTlcVIaMHJSvd0qOMxKBZlqgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7neKFrUU786J5m7C6nD6QeIsyh+RE39JmrOMA/kHXo4=;
	b=dpJ5Emw+8gxFqapsUQ3M7xkGtstwN1r3pkXUv5VtYEaGAbP41VA8KN9pWvOfhbhf9wWy
	 QxFJZ/b6XEaKrXZpCZeTgYSjdyzd71y4qKUAeKg7YW7EOVRWyyPK7GR10ka8XEmYCmjep
	 orRCIUN0/v0/XHiLywp4ZOSvB222oNlodQhVGyTpUVuAAuodWXrd+Ov43/y++Ct+q1BLA
	 H1DwD2/uHU8HguBr8SeNOilDinfE0qJjSNzpkhO/RYB+i4DKgiADg0a4FC4vSDf19DUQr
	 VyYLSQOh/jQ0Zki0dAt3gtkbLwEbhj23Y2eIj4BbYKS+ndy1rv08N2TN8PjX1dorSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj6O+x26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6D8606EB3F;
	Mon, 21 Dec 2026 17:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj6O+x26
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6DB1F000D9;
	Mon, 21 Dec 2026 17:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874501;
	bh=7neKFrUU786J5m7C6nD6QeIsyh+RE39JmrOMA/kHXo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mj6O+x26ab/rBGUr9ZPVhba1PfrXn07l1IHhbDM95kPQCFjVSw5hzc3KRusnSU95o
	 h5DHOPN/4BXrzzY7IPmj6rXt5mVOXjI9jb/MTC3DJrynli/wuDeSnIMxvTx6SD0Oxh
	 BdcBdzaoQADuGj854iFIuTrOoBefKat0sfDQGZWsFvBOUSXWj7yv5t7/qRKYrcx/8c
	 MZd7PwdHCPXOGOiNKpZyEEY12daAFMeaNFv1vFWaWq2filGHpyA32XAM+u2067iSMb
	 ZQP//iPt+WcyF5ucVutHicStcYuydvNax8iWLaC27by7lhN+9PRcySsAl2R35VYysT
	 dXumyG17sqIjg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hugo Deco <hugodeco@sufficit.com.br>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] nvme-pci: add NO_FUA quirk for ADATA XPG GAMMIX S70 BLADE
Date: Mon, 21 Dec 2026 12:00:18 -0500
Message-ID: <20261221171316.1184659-703-sashal@kernel.org>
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

From: Hugo Deco <hugodeco@sufficit.com.br>

[ Upstream commit f4ae106069982da3e36293d8e627cb9a540034a0 ]

On the ADATA XPG GAMMIX S70 BLADE (PCI 1cc1:5370, firmware 03020P5E)
every Write with the FUA bit set takes 200, 400 or 600 ms to complete,
always a multiple of ~200 ms, while a plain Write completes in
0.0-0.4 ms and a Flush in ~1.3 ms. Tracing nvme_setup_cmd and
nvme_complete_rq shows the whole delay is between submission and
completion, i.e. inside the device (e.g. FUA write, control 0x4000:
598.3 ms).

Because ext4/jbd2 issue FUA for every journal commit, fsync() on this
drive stalls for 250-890 ms and desktop applications freeze.

Add NVME_QUIRK_NO_FUA, which stops advertising BLK_FEAT_FUA while
keeping the volatile write cache enabled, so the block layer emulates
FUA with a Write followed by a Flush. Durability semantics are
unchanged. Apply it to the S70 BLADE through nvme_id_table.

With the quirk applied, 4 KiB O_DIRECT|O_DSYNC writes and
create+write+fsync drop from 250-890 ms to a 0.82-0.85 ms median
(30 samples, two partitions on the same drive).

Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Hugo Deco <hugodeco@sufficit.com.br>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f4ae106069982` to the checked-out v7.3.6 tree.** This tree
sends native Force Unit Access (FUA) writes to the affected SSD. On the
tested drive, ordinary `fsync()` operations stalled for 250–890 ms. The
quirk preserves the write-cache flush guarantee, applies cleanly, and
compiled against the local kernel. The main uncertainty is firmware
coverage: the PCI ID match covers every revision, while the measurements
cover `03020P5E`. [Patch and measurements](https://lore-
kernel.gnuweeb.org/linux-nvme/CAGFVba_n%2BFhrp42X4Yn5hjBd%3DYWP-
_2FVpCsxO_mogWGrfHd3w%40mail.gmail.com/T/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `nvme-pci`. Action `add`. The patch adds a
  device-specific workaround for unusually slow FUA writes on the ADATA
  XPG GAMMIX S70 BLADE.
- **1.2 Record:** The complete trailers are `Reviewed-by: Christoph
  Hellwig <hch@lst.de>`, `Signed-off-by: Hugo Deco
  <hugodeco@sufficit.com.br>`, and `Signed-off-by: Keith Busch
  <kbusch@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Acked-by`, `Link`, or `Cc` trailers. The author supplies the
  test evidence in the body. [Upstream commit](https://linux.googlesourc
  e.com/linux/kernel/git/torvalds/linux/%2B/f4ae106069982da3e36293d8e627
  cb9a540034a0)
- **1.3 Record:** On PCI `1cc1:5370`, firmware `03020P5E`, the author
  measured FUA writes taking roughly 200, 400, or 600 ms. Ordinary
  writes took 0–0.4 ms and an explicit flush about 1.3 ms. One traced
  FUA command took 598.3 ms between submission and completion.
  Applications waiting for synchronous I/O froze visibly. The report
  identifies the firmware but gives no affected kernel release.
  [Author’s report](https://lore-kernel.gnuweeb.org/linux-nvme/CAGFVba_n
  %2BFhrp42X4Yn5hjBd%3DYWP-_2FVpCsxO_mogWGrfHd3w%40mail.gmail.com/)
- **1.4 Record:** The word “add” describes the implementation. The
  before-and-after measurements establish a hardware workaround with a
  concrete user-visible benefit.

### Phase 2 — Diff analysis

- **2.1 Record:** `drivers/nvme/host/core.c` adds 2 lines,
  `drivers/nvme/host/nvme.h` adds 8, and `drivers/nvme/host/pci.c` adds
  2. Total **12 insertions, 0 deletions**, all in the NVMe host driver.
- **2.2 Record:** The four hunks have distinct effects.
  `nvme_update_ns_info_block()` clears `BLK_FEAT_FUA` after the existing
  cache-capability decision. `enum nvme_quirks` allocates bit 24.
  `nvme_quirk_name()` maps that bit to `no_fua`. `nvme_id_table[]`
  assigns it to `1cc1:5370` before the generic NVMe class match. The
  behavioral change occurs during namespace configuration. [Candidate di
  ff](https://linux.googlesource.com/linux/kernel/git/torvalds/linux/%2B
  /f4ae106069982da3e36293d8e627cb9a540034a0%5E%21/)
- **2.3 Record:** The mechanism is a hardware quirk. On a write-cached
  queue without native FUA, `blk_insert_flush()` keeps any requested
  preflush, strips FUA from the data write, and schedules a postflush.
  The block layer completes the sequence after the postflush or returns
  an error. This preserves the kernel’s durability contract. [Local
  flush sequencing](/home/sasha/linux-cve/block/blk-flush.c:390)
- **2.4 Record:** The implementation is small and uses the existing
  flush path. Its main regression risk is an extra flush on another
  firmware revision with the same PCI ID and efficient native FUA. The
  patch contains no firmware-version filter. [PCI matching
  definition](/home/sasha/linux-cve/include/linux/pci.h:1061)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the paired `BLK_FEAT_WRITE_CACHE |
  BLK_FEAT_FUA` assignments to `1122c0c1cc71` (first in v6.11) and the
  namespace `no_vwc` condition to `8a825d22a709` (v6.13). The underlying
  policy goes back to `a7d2ce2832d8` (v3.16), which advertised flush and
  FUA together for NVMe devices with a volatile cache. These commits
  date the **driver policy**. The first kernel on which someone
  experienced the S70 BLADE symptom is unverified.
- **3.2 Record:** No `Fixes:` target was supplied. Inspection of
  `1122c0c1cc71` shows that its predecessor already passed `vwc, vwc` to
  `blk_queue_write_cache()`. The queue-limits conversion preserved the
  earlier behavior.
- **3.3 Record:** Recent local history includes the KIOXIA XG10d quirk
  (`f333182e8881`) and Micron 4100AT quirk (`c72f9f7bd23c`). Both
  concern DMA alignment. Neither supplies a prerequisite for this patch.
- **3.4 Record:** The author-filtered NVMe host history returned this
  contribution from Hugo Deco. The local `MAINTAINERS` file lists
  reviewer Christoph Hellwig and committer Keith Busch as NVMe
  maintainers. [NVM Express maintainers](/home/sasha/linux-
  cve/MAINTAINERS:19580)
- **3.5 Record:** The patch is standalone. The local tree has the
  feature bits, quirk-name helper, PCI quirk propagation, and block-
  layer postflush implementation. Bit 24 is available. The application
  and compilation checks below confirmed compatibility.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` located v2 by author and subject after the
  patch-ID endpoint returned an error. `b4 dig -a` listed v2. A separate
  archive search found v1 on October 22 and v2 on November 3. In v1,
  Busch requested PCI-ID matching, and Hellwig acknowledged the
  magnitude of the improvement despite his general reluctance to add
  quirks. V2 incorporated Busch’s request and received Hellwig’s review.
  I found no later revision or outstanding objection. [V1 submission](ht
  tps://lore.kernel.org/r/CAGFVba_mDRomduXFV5HugBvb9sKhNzdhgDvkCvUvcdOhy
  4ri4Q@mail.gmail.com/) · [Busch’s requested
  change](https://lore.kernel.org/r/aun-iBepyYhdGsZ5@kbusch-mbp/) · [V2
  review thread](https://lore-kernel.gnuweeb.org/linux-nvme/CAGFVba_n%2B
  Fhrp42X4Yn5hjBd%3DYWP-_2FVpCsxO_mogWGrfHd3w%40mail.gmail.com/T/)
- **4.2 Record:** `b4 dig -w` confirmed submission to `linux-nvme`, with
  Keith Busch, Jens Axboe, Christoph Hellwig, Sagi Grimberg, and Andres
  Freund copied. Hellwig supplied the explicit review.
- **4.3 Record:** The submission is the first-hand bug report. Deco
  tested 4 KiB `O_DIRECT|O_DSYNC` writes and create/write/`fsync()`
  across two partitions of **one physical drive**, reporting 30 samples
  and patched medians of **0.82–0.85 ms**. I found no independent
  reproduction on another S70 BLADE. [Test report](https://lore-
  kernel.gnuweeb.org/linux-nvme/CAGFVba_n%2BFhrp42X4Yn5hjBd%3DYWP-
  _2FVpCsxO_mogWGrfHd3w%40mail.gmail.com/)
- **4.4 Record:** V1 and v2 are revisions of one patch. Their difference
  in matching strategy requires no companion patch. The v2 and committed
  diffs have identical added code.
- **4.5 Record:** Stable-list searches for the model and firmware
  returned no matches. Neither retrieved review thread contained a
  stable nomination or a stable-specific objection.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The two modified functions are
  `nvme_update_ns_info_block()` and `nvme_quirk_name()`. The other edits
  are the enum and PCI ID table.
- **5.2 Record:** `nvme_update_ns_info()` calls the block helper for NVM
  namespaces and supported zoned namespaces. Namespace allocation and
  validation both call it during scanning. `nvme_quirk_name()` serves
  the existing PCI quirk-parameter parser and the controller’s `quirks`
  sysfs display. [Namespace dispatch](/home/sasha/linux-
  cve/drivers/nvme/host/core.c:2544) · [Parameter
  parser](/home/sasha/linux-cve/drivers/nvme/host/pci.c:116) · [Sysfs
  display](/home/sasha/linux-cve/drivers/nvme/host/sysfs.c:703)
- **5.3 Record:** `nvme_pci_alloc_dev()` takes quirks from
  `id->driver_data` and passes them to `nvme_init_ctrl()`. The namespace
  helper identifies the namespace and commits its queue limits with
  `queue_limits_commit_update()`. The name helper returns a string and
  calls no other function. [PCI setup](/home/sasha/linux-
  cve/drivers/nvme/host/pci.c:3689) · [Queue-limit
  commit](/home/sasha/linux-cve/drivers/nvme/host/core.c:2512)
- **5.4 Record:** An ordinary file `fsync()` reaches `ext4_sync_file()`.
  When a full journal commit is needed, JBD2 submits the commit record
  with `REQ_PREFLUSH | REQ_FUA` if barriers are enabled and asynchronous
  commit is disabled. The PCI submission path reaches `nvme_setup_rw()`,
  which translates `REQ_FUA` to `NVME_RW_FUA`. With the quirk, the block
  layer instead sequences the postflush, and `nvme_setup_flush()` emits
  an NVMe Flush. This path is reachable by an unprivileged process
  syncing its own file. [VFS entry](/home/sasha/linux-cve/fs/sync.c:202)
  · [ext4 fsync](/home/sasha/linux-cve/fs/ext4/fsync.c:96) · [JBD2
  condition](/home/sasha/linux-cve/fs/jbd2/commit.c:151) · [NVMe write
  setup](/home/sasha/linux-cve/drivers/nvme/host/core.c:1016)
- **5.5 Record:** The local SCSI disk driver uses the same capability
  combination. Its `broken_fua` handling clears FUA support, and
  `sd_set_flush_flag()` independently advertises the write cache. [SCSI
  precedent](/home/sasha/linux-cve/drivers/scsi/sd.c:204)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. This checkout advertises native FUA when the
  controller has a volatile cache and the namespace permits it. PCI
  `1cc1:5370` has no specific entry and falls through to the generic
  NVMe match. The neighboring S50 and S70 entries have different PCI
  IDs. [Local cache decision](/home/sasha/linux-
  cve/drivers/nvme/host/core.c:2481) · [Local PCI
  table](/home/sasha/linux-cve/drivers/nvme/host/pci.c:4254)
- **6.2 Record:** `git apply --check --verbose` passed on all three
  files. The PCI hunk had a two-line offset and needed no edit. I
  applied the patch to a temporary copy of the v7.3.6 driver and
  compiled `core.o`, `pci.o`, and `sysfs.o` against the local kernel
  headers.
- **6.3 Record:** Local code and path-limited history searches found no
  equivalent workaround. The unrelated S70 entry at `1dbe:5236` sets
  `NVME_QUIRK_BOGUS_NID`, which does not change FUA handling.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — NVMe host storage. The generic block
  layer supplies the existing fallback. The automatic behavioral change
  is scoped by the PCI device match.
- **7.2 Record:** The latest 20 local `drivers/nvme/host/` commits show
  active maintenance across PCI, core, and fabrics, including device
  quirks and namespace fixes. The FUA policy itself predates that recent
  activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is hardware-specific: systems
  using the matching PCI SSD through `CONFIG_BLK_DEV_NVME`. The
  workspace’s saved `.config` disables that driver. For the compile
  check I explicitly selected its objects. The verdict concerns v7.3.6
  source builds that enable the driver. [NVMe
  Kconfig](/home/sasha/linux-cve/drivers/nvme/host/Kconfig:5)
- **8.2 Record:** The trigger is a write requiring persistence on the
  affected write-cached drive. The author reproduced it with ordinary
  synchronous file workloads. The local journal path confirms that it
  requires neither privileged device access nor a timing race.
- **8.3 Record:** **MEDIUM severity** under the supplied scale. The
  demonstrated failure is a repeated application-visible stall of up to
  890 ms. The report establishes a serious interactivity problem, with
  no reported panic, deadlock, or data loss.
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The author measured sub-millisecond patched medians. The local
  code preserves requested preflush and post-write persistence ordering.
  The residual risk is the performance of the additional flush on
  untested firmware sharing the ID. [Measurements and
  review](https://lore-kernel.gnuweeb.org/linux-nvme/CAGFVba_n%2BFhrp42X
  4Yn5hjBd%3DYWP-_2FVpCsxO_mogWGrfHd3w%40mail.gmail.com/T/) · [Block-
  layer durability contract](/home/sasha/linux-
  cve/Documentation/block/writeback_cache_control.rst:86)

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for inclusion is the measured application
  stall, maintainer-reviewed PCI match, existing flush implementation,
  clean application, and successful object build. The evidence limiting
  confidence is the single drive and firmware tested. Independent
  hardware reproduction, other firmware revisions, and power-loss
  testing remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local flush sequencing checked,
author tested the hardware, patched objects compiled |
| Real bug affecting users | PASS | Repeatable synchronous-I/O stalls on
the identified drive |
| Important issue | PASS | Ordinary journal commits can visibly freeze
applications |
| Small and contained | PASS | 12 added lines in three NVMe host files,
52-line standard diff including context and headers |
| No new feature or API | PASS | Adds a quirk value to existing driver
machinery, including its existing display and parser |
| Applies to this local tree | PASS | All hunks apply to v7.3.6 without
editing |

- **9.3 Record:** The applicable stable exception is a **hardware-
  specific workaround** in an existing driver. The local stable rules
  explicitly recognize hardware quirks.
- **9.4 Record:** The measured reduction in synchronous-I/O latency and
  the verified flush ordering justify taking the patch as written for
  v7.3.6.

### Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Identified the checkout using `git rev-parse`, `git describe
HEAD`, and the Makefile. Located the exact non-merge commit by a path-
limited subject search and checked its full message and trailers. |
| 2 | Inspected `git show --stat --patch` and `git diff --check`.
Confirmed four hunks, 12 additions, three files, and no whitespace
errors. |
| 3 | Ran line-limited blame on all affected areas, inspected the
historical diffs, tested release ancestry with `git merge-base --is-
ancestor`, and checked file-, function-, and author-specific history.
These establish the policy history and local prerequisites. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved v1 separately,
and read both three-message threads. Direct archive web fetches failed,
but mailbox retrieval succeeded. Raw v2 and commit patch IDs differed. A
direct diff comparison found only blob indexes, hunk location, and blank
context-line formatting differed. Archive searches recovered both
revisions and returned no stable-list model or firmware match. |
| 5 | Semcode was unavailable. Used source searches and function-body
inspection across NVMe, VFS, ext4, JBD2, block flush handling, and SCSI
to verify the callers, request flags, NVMe commands, completion
ordering, and analogous workaround. |
| 6 | Checked the local device table, quirk enum, cache flags, and
recent history. Ran the application check, applied the patch in a
temporary directory, and confirmed all three compiled outputs. The
reviewed checkout files remained clean. |
| 7 | Checked `MAINTAINERS`, the NVMe host Kconfig, and the latest 20
path-limited host commits for ownership, scope, and activity. |
| 8 | Checked the author’s measurements against the workload path and
the breadth of `PCI_DEVICE()`. No matching device was visible in local
PCI sysfs, so the timings are the author’s hardware results. |
| 9 | Compared the verified results with the checked-out stable rules.
Hardware behavior beyond the reported firmware and physical power-loss
durability were not independently tested. |

**YES**

 drivers/nvme/host/core.c | 2 ++
 drivers/nvme/host/nvme.h | 8 ++++++++
 drivers/nvme/host/pci.c  | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f1b7d7c50d65f..0c4423d98f32e 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2493,6 +2493,8 @@ static int nvme_update_ns_info_block(struct nvme_ns *ns,
 		lim.features |= BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA;
 	else
 		lim.features &= ~(BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA);
+	if (ns->ctrl->quirks & NVME_QUIRK_NO_FUA)
+		lim.features &= ~BLK_FEAT_FUA;
 
 	if (info->is_rotational)
 		lim.features |= BLK_FEAT_ROTATIONAL;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 11d82eb62f677..0b353cb7cb089 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -192,6 +192,12 @@ enum nvme_quirks {
 	 * Admin queue DMA buffers must be page aligned
 	 */
 	NVME_QUIRK_ADMIN_PAGE_ALIGN		= (1 << 23),
+
+	/*
+	 * The device is extremely slow on FUA writes but fast on Flush;
+	 * do not advertise FUA so the block layer emulates it.
+	 */
+	NVME_QUIRK_NO_FUA			= (1 << 24),
 };
 
 static inline char *nvme_quirk_name(enum nvme_quirks q)
@@ -245,6 +251,8 @@ static inline char *nvme_quirk_name(enum nvme_quirks q)
 		return "dmapool_align_512";
 	case NVME_QUIRK_ADMIN_PAGE_ALIGN:
 		return "admin_page_align";
+	case NVME_QUIRK_NO_FUA:
+		return "no_fua";
 	}
 
 	return "unknown";
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index fc245ed2dded1..d09d1380cefcb 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4266,6 +4266,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1cc1, 0x5350),   /* ADATA XPG GAMMIX S50 */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
+	{ PCI_DEVICE(0x1cc1, 0x5370),   /* ADATA XPG GAMMIX S70 BLADE */
+		.driver_data = NVME_QUIRK_NO_FUA, },
 	{ PCI_DEVICE(0x1dbe, 0x5216),   /* Acer/INNOGRIT FA100/5216 NVMe SSD */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1dbe, 0x5236),   /* ADATA XPG GAMMIX S70 */
-- 
2.53.0

