Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875355;
	b=lzQhcLORYgMZLjZbKvDH24punAz0n/SoTjrtlsf0VZxWLIUGKGIl2giLTNcOvxwQBdjF
	 J9+AsCy6LZ43jVwxnhO7FBKRgbQ5IpveZCfsEa+C7q/N8NWbERLoNiLEOLqt9hs3WKacI
	 KHgebfEY4m/aWo5+3zoAyVVyDJ0k9TR6uRGPKbDMd5n0qXgRJYuSbcpwxFLWWanizrowI
	 8zE6XDFWz54T7sOmzFMuHadCou1/72SYtbvWfDk8Cxaj4ueHg2NDaKRQGAjfZhGsLYJSR
	 I5kFTHDDBdJyRIU/pJR+Q5EIr/RIOHD2obB2FxR3gscPI6NcdirJXFcinrC+KJwwjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=typuecoUNO5WCjnHzCzSkePPDIdHtin3hyrgBZ3yOSU=;
	b=gJEqIlMO1RIGviROS4g+6TFF29/H5kLVTMWXZ6QoSsBCGjEweOoI9LrggV9+3Wc0EpRt
	 PxxbnrlfoEiYkiZRvPu/TBTcqkFOZp7ojnZdrZHZj7l1DqoVD+ekIClbEfLYQMUPA48g4
	 7KdnJFVVfro/hAA4c5umNojgB7maqQjZJAsnaeD8Yc9tyEWKZ2iH/zDEkfVaKPBHrw5Xw
	 S5rcP1Ms66wChlQtIhFC/E/7ZyW48I8T/7EQ8p6OYG8g4GLBjchTF0/16y2uCYSwD3AYX
	 2lJkotpx6f7+HbXu2eXElu74XLE0mEy9+1P6lArpgbowKWLypFd76obh8zX5D8CXT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DjyY6/eh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC9260D70ED;
	Mon, 21 Dec 2026 17:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjyY6/eh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF59A1F000E8;
	Mon, 21 Dec 2026 17:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875354;
	bh=typuecoUNO5WCjnHzCzSkePPDIdHtin3hyrgBZ3yOSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DjyY6/eh7xo2FBQa/b24kO27sI1QdSOrPllaZTFGRm3gGdcnRA1YoYWmC3oqPZjOx
	 jQ+EkEQ1Tp27HsSTy22veKNkYYb3NlzCPse3FBG1W5FWwt3tt+aZEjaG2pnHHjPor8
	 zj1ORFs9GCCZL1yvWfdX75Sd2zH31dRjPsFdozvPHE83o6FJdwGdXaI1AehZ6qzfI8
	 hwngX23CwMRpzp3SSEWEL95svlWlVrrpeB4Wgq4hN9mOA9J8aDOpBrnxWL8Swu5aQX
	 TmShErE8SXhfOWjMCUXOd05hC8xC430f4j4BtjSKe+Was8XVioflhe2JmeCByVDKKU
	 ZAlFEwXzCotAA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: bestcomm: gen_bd: split struct bcom_psc_params from array definition
Date: Mon, 21 Dec 2026 12:08:10 -0500
Message-ID: <20261221171316.1184659-1175-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 152fd3f4a2456221abb5b07e1682ca8a0b7798bb ]

The combined struct-definition-with-initializer pattern confuses the
kernel-doc parser. Split into separate struct definition and array
declaration.

Also now that it's fixed, it warns on missing members. Add those as
well.

Since this is just a lookup table and not modified, make it const so
that it can be moved to read only memory.

Assisted-by: Opencode:Big-pickle
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260817015903.137062-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `152fd3f4a245` to the checked-out **v7.3.6** tree. I reproduced
a build failure for `drivers/dma/bestcomm/gen_bd.o` with `W=1
KDOCFLAGS=-Werror`. The original source builds with default checks and
warns with `W=1`. With the patch, the strict build succeeds. The PowerPC
objects have byte-identical `.text`, `.rela.text`, and `.rodata`
sections. The benefit is specific to documentation and strict builds,
with very low driver regression risk.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `dmaengine: bestcomm: gen_bd`. The
  action is “split.” The author separates the PSC parameter type from
  its lookup table so kernel-doc can parse the type.
- **1.2 Record:** The complete trailers are `Assisted-by: Opencode:Big-
  pickle`, `Signed-off-by: Rosen Penev <rosenp@gmail.com>`, `Reviewed-
  by: Frank Li <Frank.Li@nxp.com>`, the submission `Link`, and `Signed-
  off-by: Vinod Koul <vkoul@kernel.org>`. There is no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
  [Submission link](https://patch.msgid.link/20260817015903.137062-1-
  rosenp@gmail.com)
- **1.3 Record:** The author describes a parser warning, missing field
  descriptions once parsing succeeds, and an opportunity to mark the
  table `const`. The message gives no affected version, crash, or
  hardware symptom.
- **1.4 Record:** The build consequence is easy to miss from the
  subject. The local parser skips the original type and returns an error
  when warnings are fatal.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, 9 insertions and 3 deletions. The
  hunk follows `bcom_gen_bd_tx_release()` and changes no function.
  [Changed declaration](/home/sasha/linux-
  cve/drivers/dma/bestcomm/gen_bd.c:256)
- **2.2 Record:** The old comment names `bcom_psc_parameters`, and the
  type definition runs directly into the array initializer. The patch
  names `struct bcom_psc_params` correctly, documents its four fields,
  ends the type definition, and declares the array separately as `static
  const`.
- **2.3 Record:** This fixes documentation extraction. The original
  parser reports `cannot understand function prototype: 'struct
  bcom_psc_params'`. The patched parser emits the type and all four
  members. Removing just the new member descriptions from a test copy
  reproduces the missing-member warnings.
- **2.4 Record:** All six initializers and both lookup functions are
  byte-for-byte unchanged in the source. Clang placed the 96-byte table
  in `.rodata` both before and after the patch. The `const` qualifier
  accurately describes existing use.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the comment and combined declaration to
  Grant Likely’s `7ba6d6dc8d58`, “powerpc/mpc5200: Add PSC helpers for
  bestcomm engine.” Ancestry checks place its first mainline release at
  v2.6.27. This dates the source pattern. The first parser version to
  warn on it is unverified.
- **3.2 Record:** There is no `Fixes` target. The independently
  identified introducing commit is an ancestor of local `HEAD`.
- **3.3 Record:** Local file history shows the 2012 driver move, a 2019
  license edit, and `adec566b05288`, a 2021 boot-lockup fix in the RX/TX
  reset functions. That fix changed `memset` to `memset_io` and did not
  touch this table.
- **3.4 Record:** Path-limited author history shows other DMA fixes by
  Rosen Penev. His nearby BestComm probe-failure fix, `140ebb6d10559`,
  touches `bestcomm.c`. The local maintainer entry lists Vinod Koul as
  maintainer and Frank Li as reviewer. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:7700)
- **3.5 Record:** The patch requires no prerequisite. The local file is
  byte-identical to the candidate’s upstream parent, and `git apply
  --check` succeeds.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the August submission by patch ID.
  May v1 removed the documentation block and drew a review objection.
  May v2 retained the documentation, described the fields, and added
  `const`. The August posting is the latest revision found. Frank Li
  reviewed it. A bot also raised pre-existing indexing concerns, which
  the author identified as separate work. The candidate changes no
  indexing. [May v1](https://lore.kernel.org/all/20260528203534.137794-
  1-rosenp@gmail.com/) · [May v2](https://lore.kernel.org/all/2026053001
  2554.68605-1-rosenp@gmail.com/) · [August thread](https://lore.kernel.
  org/all/20260817015903.137062-1-rosenp@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Vinod Koul, Frank Li,
  `dmaengine@vger.kernel.org`, and `linux-kernel@vger.kernel.org` were
  included. Frank supplied the review trailer in his reply.
  [Review](https://lore.kernel.org/all/aoM2W6jtsdbjzRNt@SMW015318/)
- **4.3 Record:** The commit link leads to the patch submission. The
  retrieved discussion contains no separate user crash or build report.
  The number of affected builders is unknown.
- **4.4 Record:** The maintainer’s reply identifies the patch as `1/1`.
  The retrieved revisions show a standalone change. [Maintainer reply](h
  ttps://lore.kernel.org/all/178904941537.118320.17351318651836951944.b4
  -ty@kernel.org/)
- **4.5 Record:** Stable-archive searches for the symbol and subject
  returned no matches. I found no explicit stable nomination or stable-
  specific objection in the retrieved threads.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The affected
  declarations are the private type and table named `bcom_psc_params`.
- **5.2 Record:** The table has two readers, `bcom_psc_gen_bd_rx_init()`
  and `bcom_psc_gen_bd_tx_init()`. The in-tree caller of both is
  `mpc5200_audio_dma_create()`. [Readers](/home/sasha/linux-
  cve/drivers/dma/bestcomm/gen_bd.c:315) · [Caller](/home/sasha/linux-
  cve/sound/soc/fsl/mpc5200_dma.c:356)
- **5.3 Record:** Each reader passes its initiator and priority values
  by value to `bcom_gen_bd_rx_init()` or `bcom_gen_bd_tx_init()`.
  Neither writes to the table.
- **5.4 Record:** The MPC5200 I²S and AC97 platform probes call the
  audio DMA setup function. The warning occurs when a host tool reads
  the source and can be reproduced without hardware. [I²S
  probe](/home/sasha/linux-cve/sound/soc/fsl/mpc5200_psc_i2s.c:165) ·
  [AC97 probe](/home/sasha/linux-
  cve/sound/soc/fsl/mpc5200_psc_ac97.c:264)
- **5.5 Record:** Nearby BestComm code already uses separate type
  definitions and `static const` tables. I found no sibling change
  needed for this fix.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports `v7.3.6`, at
  `1a0388846138`. The checked-out file retains the combined declaration
  and reproduces the warning.
- **6.2 Record:** Clean application with no adjustment. The working
  file, `HEAD`, and the upstream parent all have blob `8a24a5cbc263`.
- **6.3 Record:** File history, the matching blob, and the live parser
  test confirm that this tree has no equivalent fix for the diagnostic.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** for this decision. The file implements
  BestComm generic buffer-descriptor tasks. `CONFIG_PPC_BESTCOMM_GEN_BD`
  depends on BestComm, which depends on `CONFIG_PPC_MPC52xx`. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/dma/bestcomm/Kconfig:5)
- **7.2 Record:** The local BestComm directory has continued to receive
  maintenance, including allocation changes in 2026. The latest local
  change to `gen_bd.c` itself dates to 2021.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is people extracting this
  driver’s documentation or building the enabled driver with kernel-doc
  checks. MPC5200 audio users receive the same lookup values.
- **8.2 Record:** An unprivileged source build reproduces the problem
  deterministically. On the tested object, `W=1` emits the warning and
  succeeds. Adding `KDOCFLAGS=-Werror` makes Kbuild fail and delete the
  object. The patched source succeeds with those same flags. [Kbuild
  check](/home/sasha/linux-cve/scripts/Makefile.build:170) · [Documented
  build flag](/home/sasha/linux-cve/Documentation/kbuild/kbuild.rst:180)
- **8.3 Record:** **MEDIUM** for affected builders because strict builds
  stop. The ordinary warning has **LOW** severity. No runtime failure
  was demonstrated.
- **8.4 Record:** The benefit is narrow and reproducible. Regression
  risk is very low given the clean application, identical table values,
  and identical compiled code and data in the tested configuration.

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes the reproduced build
  failure, corrected generated documentation, subsystem review, clean
  application, and matching object sections. The limiting factor is
  reach: default builds succeed. How often builders enable fatal kernel-
  doc warnings is unknown. Hardware behavior was assessed from source
  and object comparison without a device test.
- **9.2 Record:** The six requested criteria are assessed against the
  local rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Parser output and a targeted
  PowerPC build verified before and after |
  | Fixes a real bug affecting users | PASS | The original type is
  omitted from generated output and breaks strict builds |
  | Fixes an important issue | PASS | Reproduced build error for an
  enabled driver under documented build flags |
  | Small and contained | PASS | One declaration and its comment, +9/−3
  |
  | No new feature or API | PASS | No function, exported interface, or
  table entry changes |
  | Applies to this checkout | PASS | Exact preimage and successful `git
  apply --check` |

- **9.3 Record:** Both the documentation-fix and build-fix exceptions
  apply. The strict-build result gives this change a concrete benefit
  beyond comment accuracy.
- **9.4 Record:** The verified build benefit and very low regression
  risk support backporting this commit to v7.3.6.

### Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Located the exact subject on `origin/master`. `git show` verified
the author, subject, body, and trailers of `152fd3f4a245`. |
| 2 | `git show --numstat --patch`, direct source comparison, and
kernel-doc text generation verified the single hunk, unchanged
initializers, missing original output, and corrected four-member output.
|
| 3 | Line-limited `git blame`, `git show`, path-limited file and author
logs, release-tag ancestry checks, and `MAINTAINERS` verified
provenance, related work, and reviewer roles. |
| 4 | Ran `b4 dig` in match, revisions, recipients, and mbox modes.
Direct web fetches failed, so I read the archived messages through `b4`
and `lei`. A subject search confirmed the revision sequence. Two stable-
archive searches returned no matches. |
| 5 | Semcode was unavailable. Source searches, caller bodies, and
sibling declarations verified both table readers, the audio probe paths,
and the absence of writes. |
| 6 | `git describe`, the Makefile version, blob hashes, path history,
`git diff`, and `git apply --check` verified the target, exact preimage,
and clean application. The checkout’s driver file remained unchanged. |
| 7 | Driver and audio Kconfig entries, the BestComm Makefile, and the
last 20 directory commits verified platform scope and maintenance
history. |
| 8 | Built `gen_bd.o` in isolation with Clang for 32-bit PowerPC using
a Lite5200B configuration with I²S and GenBD enabled. Default and
warning-only builds passed before the patch. The strict build failed
before and passed after. Kernel-doc itself changed from exit `3` to `0`
under `-Werror`. |
| 9 | Compared the two `W=1` objects with LLVM tools. All 1,880 bytes of
`.text`, 600 bytes of `.rela.text`, and 96 bytes of `.rodata` matched.
Checked the local stable rules against those results. No full kernel or
hardware run was performed. |

**YES**

 drivers/dma/bestcomm/gen_bd.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/bestcomm/gen_bd.c b/drivers/dma/bestcomm/gen_bd.c
index 8a24a5cbc2633..61b5746e1a972 100644
--- a/drivers/dma/bestcomm/gen_bd.c
+++ b/drivers/dma/bestcomm/gen_bd.c
@@ -254,17 +254,23 @@ EXPORT_SYMBOL_GPL(bcom_gen_bd_tx_release);
  */
 
 /**
- * bcom_psc_parameters - Bestcomm initialization value table for PSC devices
+ * struct bcom_psc_params - Bestcomm initialization value table for PSC devices
+ * @rx_initiator: RX initiator ID
+ * @rx_ipr: RX interrupt priority register value
+ * @tx_initiator: TX initiator ID
+ * @tx_ipr: TX interrupt priority register value
  *
  * This structure is only used internally.  It is a lookup table for PSC
  * specific parameters to bestcomm tasks.
  */
-static struct bcom_psc_params {
+struct bcom_psc_params {
 	int rx_initiator;
 	int rx_ipr;
 	int tx_initiator;
 	int tx_ipr;
-} bcom_psc_params[] = {
+};
+
+static const struct bcom_psc_params bcom_psc_params[] = {
 	[0] = {
 		.rx_initiator = BCOM_INITIATOR_PSC1_RX,
 		.rx_ipr = BCOM_IPR_PSC1_RX,
-- 
2.53.0

