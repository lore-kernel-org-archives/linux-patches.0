Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874150;
	b=TIoc9CnTfcmbMk2iU7qgWMW4F1gtV7tFObyb/YAJINx6fQodcRq7nqwhMsfpiMuwfIRE
	 6pMEyVic5zPDNSI1LE+8GXeaEWWLYJfaI4fEQAsNcBL9ECyxlhKiRzsd2UY/dkpA9oMTF
	 NNqOx6oV8xEkBWvrRxvMZW3mdzGu4o9VQ6Jv8MlGGbdgvvSS51EVTB3R/iodiv9FABV8L
	 1oUq77M5Z6bTufV+2yD0JVhrNLR1h5FZXYPYBcnl84WlDIGock44VVJfEKRs3fBmT2lYb
	 gH8A5hdAy/Ki5n0j5pNQMpSe87+DpEo3Uh4ceqTa+Z/jD25fde9d/lUofGQii/iHjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NLU6XdUNsIkR7+JU+52zsy48l61C7nQnzsvS5vYw9sk=;
	b=ABvq4ukuppdYY+IbgBuL9TheFm0uTPVAFyJ8V0VXWMBtzOyT60DO7WaQFT/ESbYk9Lx8
	 53nxf3MW0980xxZNFTHYu1MbqFhShKzJy0eEPb6izKZqS+7P3frnetnADQYPN8467+6pY
	 rWI5AKiWMJuQYrhrFSrDflfxGTk08zCkeKVvB7Frbj33/mgrqsqXw8K2v9Ed1US7AzPEt
	 FuSAitA0MP//XhqdYR9+K+z9Qt1QMp2N7SLFb06W2xZcThukRA+WzQMPvjHb8Z0zRIJbG
	 il7YohYaQCbWlycZROFyB3eQoouzdwpzh8s1YQrnI7bKuRdFdzOp4VHaWxBKzENZOtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjQvWHXF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F406093175;
	Mon, 21 Dec 2026 17:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjQvWHXF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182EA1F008B3;
	Mon, 21 Dec 2026 17:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874149;
	bh=NLU6XdUNsIkR7+JU+52zsy48l61C7nQnzsvS5vYw9sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FjQvWHXF4YZ8aElJDicnnHFsL3bke+juNZbXtxES+IEEXvaiRX2i4oNe9jNIYUZU+
	 lAtjCcpsefQA437R25yGCm0NxKjBDudx3JhLONxgCepmXhsKj5/ssLMLYZfdOj7Nwp
	 6AsORceFWUOSgfuYaMATYbKvf4a2Ncu4wiJTPrlZqrN+EoWdvArOKk/NCLZ1xWFICf
	 GYIjW5EriRZELNwQv0X0nCkbMzR0jG3xb3jMzemBpkzdn1GJFqXE/ZvhdQXmlDNfRZ
	 mgvHbtjGYZsg03eXnsuwOIenGLhBPaEkL1aoSnt+cyKe4ng/ZlPbTJDBI4omi3ES6K
	 Im2tF8s5LhA7w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Orgad Shaneh <orgads@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: Octeon: offer the RedBoot parser when it is modular
Date: Mon, 21 Dec 2026 11:57:00 -0500
Message-ID: <20261221171316.1184659-505-sashal@kernel.org>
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

From: Orgad Shaneh <orgads@gmail.com>

[ Upstream commit 17b0e14d7bb155299c7702dfe81973052001cadb ]

The bootbus flash driver lists "RedBoot" among the partition parsers to
try under "#ifdef CONFIG_MTD_REDBOOT_PARTS", so building that parser as
a module drops it from the list and the partitions on such a chip are
never found.

Use IS_ENABLED(), like the USB device-tree fixups in octeon-platform.c.

Untested - I have no board with RedBoot partitions; the change is by
inspection, in the same family as the two above.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `17b0e14d7bb1` to the checked-out **Linux v7.3.6** tree. With
`CONFIG_MTD_REDBOOT_PARTS=m`, the Octeon flash driver omits the name
that tells MTD to look up or load the RedBoot parser. I reproduced the
omission in a MIPS64 driver object and verified that the one-line patch
restores the name. The patch applies cleanly. Hardware partition
discovery remains untested.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `MIPS: Octeon` and the action verb is
  “offer.” The stated intent is to let the bootbus flash driver try the
  RedBoot parser when built as a module.
- **1.2 Record:** `git show` confirmed three trailers: `Assisted-by:
  Claude:claude-opus-5`, `Signed-off-by: Orgad Shaneh
  <orgads@gmail.com>`, and `Signed-off-by: Thomas Bogendoerfer
  <tsbogend@alpha.franken.de>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or stable `Cc`
  trailers.
- **1.3 Record:** The author describes missing flash partitions and
  identifies the preprocessor guard as the cause. The message gives no
  affected release or crash trace and explicitly says the author had no
  board with RedBoot partitions. [Original submission](https://lkml.iu.e
  du/hypermail/linux/kernel/2609.1/18190.html)
- **1.4 Record:** This is an explicit configuration bug. The subject
  says “offer,” but the body describes an existing parser that the
  driver unintentionally omits.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git show --numstat` reported one insertion and one
  deletion in `arch/mips/cavium-octeon/flash_setup.c`. The sole hunk
  changes the file-scope `part_probe_types[]` initializer. No function
  changes. [Parser list](/home/sasha/linux-cve/arch/mips/cavium-
  octeon/flash_setup.c:23)
- **2.2 Record:** I compiled and ran the exact before-and-after
  initializers with this tree’s Kconfig macros. All six results matched
  the table below. [Kconfig macro definitions](/home/sasha/linux-
  cve/include/linux/kconfig.h)

  | RedBoot configuration | Before | After |
  |---|---|---|
  | `n` | `cmdlinepart` | `cmdlinepart` |
  | `m` | `cmdlinepart` | `cmdlinepart`, `RedBoot` |
  | `y` | `cmdlinepart`, `RedBoot` | `cmdlinepart`, `RedBoot` |

- **2.3 Record:** This is a tristate logic error on the normal probe
  path. Kconfig represents `m` with `CONFIG_MTD_REDBOOT_PARTS_MODULE`.
  The old `#ifdef` misses it. `IS_ENABLED()` recognizes both enabled
  states. [RedBoot Kconfig](/home/sasha/linux-
  cve/drivers/mtd/parsers/Kconfig:153)
- **2.4 Record:** The fix is minimal. The driver supplies a string and
  acquires no link-time dependency on module code. The only additional
  work is a RedBoot lookup and possible module load and flash scan when
  `cmdlinepart` has yielded no partitions. [MTD parser
  loop](/home/sasha/linux-cve/drivers/mtd/mtdpart.c:686)

### Phase 3 — Git history

- **3.1 Record:** `git blame -L 22,29` traced the guard to David Daney’s
  `5b3b16880f404`, which introduced the Octeon flash setup. The parser
  was already tristate in that commit. Ancestry checks place the
  introduction after v2.6.28 and in v2.6.29, and confirm the commit is
  an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. Inspection of
  the blame-identified commit independently confirmed both the original
  guard and its use in partition discovery.
- **3.3 Record:** Path-limited history shows that `5851becb5bae1`
  converted MTD registration and `7f481716bc904` moved flash probing to
  device tree. Both retained the guard. The candidate was submitted as
  patch 2/2.
- **3.4 Record:** Author-filtered MIPS history shows other Octeon
  contributions from Orgad Shaneh, including the modular USB fix
  `126f16e0a1b35`. `MAINTAINERS` identifies signatory Thomas
  Bogendoerfer as the MIPS maintainer. [MIPS maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:18207)
- **3.5 Record:** Patch 1/2, `f1dd1f0c8d595`, changes OHCI bounce-buffer
  sizing in `dma-octeon.c`. Inspection of both diffs and the clean
  application check confirm that the RedBoot change stands alone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 17b0e14d7bb1` matched the submission by
  patch ID. `-a` found one revision, v1. I read the four-message series
  with `-m`. Bogendoerfer replied that he applied the patch to `mips-
  next`. The thread contains no objection, requested change, hardware
  test, or stable nomination. [Original thread](https://patch.msgid.link
  /20260915081828.25800-2-orgads@gmail.com) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/09/26/515)
- **4.2 Record:** `b4 dig -w` identified Shaneh, Bogendoerfer, `linux-
  mips@vger.kernel.org`, and `linux-kernel@vger.kernel.org` as the
  original participants. The maintainer replied directly.
- **4.3 Record:** The submission contains no separate bug report.
  Subject and symptom searches found no independent report of this
  configuration failure. The number of affected users is unverified.
- **4.4 Record:** The thread confirms that the board observation in
  patch 1/2 concerns USB. It supplies no hardware test evidence for
  RedBoot.
- **4.5 Record:** I found no stable-specific discussion in the retrieved
  messages or indexed searches. Direct stable-archive requests returned
  HTTP 403, including on retry, and the list-filtered archive query
  returned HTTP 404. An exhaustive negative result is **unverified**.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Source inspection identified `part_probe_types[]` as
  the sole changed object and `octeon_flash_probe()` as its sole
  consumer. [Probe call site](/home/sasha/linux-cve/arch/mips/cavium-
  octeon/flash_setup.c:113)
- **5.2 Record:** `octeon_flash_init()` registers a platform driver
  matching `cfi-flash`. The platform core invokes its `.probe` callback.
  This puts the affected code on the device-binding path. [Driver
  registration](/home/sasha/linux-cve/arch/mips/cavium-
  octeon/flash_setup.c:122) · [Platform probe
  dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1507)
- **5.3 Record:** After a successful CFI probe,
  `mtd_device_parse_register()` passes the explicit list to
  `parse_mtd_partitions()`. MTD looks up each named parser, calls
  `request_module()` on a miss, and retries the lookup. The RedBoot
  module registers `parse_redboot_partitions` and declares the exact
  alias `RedBoot`. [MTD registration](/home/sasha/linux-
  cve/drivers/mtd/mtdcore.c:1147) · [Parser lookup](/home/sasha/linux-
  cve/drivers/mtd/mtdpart.c:705) · [RedBoot registration and
  alias](/home/sasha/linux-cve/drivers/mtd/parsers/redboot.c:319)
- **5.4 Record:** On success, RedBoot reads the flash image directory
  and MTD registers its entries as child partitions. With the old
  modular configuration and no command-line partitions, the Octeon
  driver supplies zero fallback partitions, so MTD can register the
  whole flash device alone. Users can observe the missing partition
  names in `/proc/mtd` when procfs is enabled. [Partition
  registration](/home/sasha/linux-cve/drivers/mtd/mtdpart.c:720) ·
  [Whole-device fallback](/home/sasha/linux-
  cve/drivers/mtd/mtdcore.c:1151) · [Procfs listing](/home/sasha/linux-
  cve/drivers/mtd/mtdcore.c:2574)
- **5.5 Record:** Nearby Octeon USB fixups use `IS_ENABLED()`. The
  SA1100 flash driver also supplies `"RedBoot"` by name after
  `"cmdlinepart"`. [Octeon USB precedent](/home/sasha/linux-
  cve/arch/mips/cavium-octeon/octeon-platform.c:21) · [SA1100 parser
  list](/home/sasha/linux-cve/drivers/mtd/maps/sa1100-flash.c:256)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. The local file contains the original guard at line
  25, and its blob exactly matches the candidate’s parent. [Local
  guard](/home/sasha/linux-cve/arch/mips/cavium-octeon/flash_setup.c:25)
- **6.2 Record:** `git apply --check --index` passed. In an isolated
  build, I cross-compiled the original and patched MIPS64 flash driver
  with `CONFIG_MTD=y` and `CONFIG_MTD_REDBOOT_PARTS=m`. ELF inspection
  found only `cmdlinepart` in the original parser strings and both names
  in the patched object. The compiled parser object advertised
  `alias=RedBoot`. Clang rejected the default CN63XX pass-1 erratum
  assembler flag, so both builds used `CONFIG_CAVIUM_CN63XXP1=n`.
- **6.3 Record:** File history, a path-limited RedBoot search, and
  inspection of the actual local parser list found no equivalent fix.
  The working-tree file was unchanged by the checks.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, by affected population. The change is
  in the Cavium Octeon platform flash driver, built under `CONFIG_MTD`.
  [Platform selection](/home/sasha/linux-
  cve/arch/mips/Kbuild.platforms:10) · [Driver build
  rule](/home/sasha/linux-cve/arch/mips/cavium-octeon/Makefile:18)
- **7.2 Record:** The last 20 path-limited Octeon commits show ongoing
  maintenance, including USB configuration fixes. The flash file’s
  latest local change was a DT include update in 2023. Blame shows the
  parser guard survived that work.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users run this Octeon driver on CFI bootbus
  flash, rely on a RedBoot partition table, and build the parser as a
  module.
- **8.2 Record:** The omission is deterministic at probe when
  `cmdlinepart` supplies no partitions. The corrected path requires the
  module to be loaded or available to load at probe time. The traced
  trigger is device binding. No ordinary unprivileged syscall trigger
  was identified.
- **8.3 Record:** **HIGH functional impact for the affected
  configuration.** The RedBoot-defined partitions are unavailable as
  individual MTD devices. The evidence establishes loss of partition
  access. A crash, boot failure, or data corruption is unverified.
- **8.4 Record:** **High benefit for affected systems, low regression
  risk.** The compiled configuration matrix isolates the change to `m`,
  command-line partition precedence is preserved, and the driver uses
  MTD’s existing module-loading path.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reproduced
  configuration defect, a verified module alias and lookup path, a clean
  application, and a successful target-object build. The principal
  limitation is the absence of an end-to-end test on RedBoot-equipped
  Octeon hardware. Deployment prevalence and exhaustive stable-list
  history are also unverified.
- **9.2 Record:** Applying the six requested criteria to this checkout
  gives the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Six initializer tests and
  before/after MIPS64 object checks verify the changed behavior.
  Hardware discovery remains untested. |
  | Fixes a real user-visible bug | PASS | The old driver cannot select
  the modular parser, even if it is already loaded. |
  | Important issue | PASS | Affected systems lose individual partition
  devices for their RedBoot layout. |
  | Small and contained | PASS | One guard in one driver, `+1/−1`. |
  | No new feature or API | PASS | Uses the existing parser, alias, and
  MTD interface. |
  | Applies to this tree | PASS | Exact parent blob match, clean patch
  check, successful patched-object build. |

- **9.3 Record:** No exception is needed. This is a functional fix for
  an existing driver configuration.
- **9.4 Record:** The verified loss of partition discovery and the
  narrow, tested correction justify backporting the commit to v7.3.6.

**YES**

 arch/mips/cavium-octeon/flash_setup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/flash_setup.c b/arch/mips/cavium-octeon/flash_setup.c
index 3395acde4d60a..66d173b57c3ff 100644
--- a/arch/mips/cavium-octeon/flash_setup.c
+++ b/arch/mips/cavium-octeon/flash_setup.c
@@ -22,7 +22,7 @@ static struct map_info flash_map;
 static struct mtd_info *mymtd;
 static const char *part_probe_types[] = {
 	"cmdlinepart",
-#ifdef CONFIG_MTD_REDBOOT_PARTS
+#if IS_ENABLED(CONFIG_MTD_REDBOOT_PARTS)
 	"RedBoot",
 #endif
 	NULL
-- 
2.53.0

