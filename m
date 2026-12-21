Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873835;
	b=D4i6o6XTDeyN7edDi7V1izISvMdiCSXgn1qyD+G5a3A+lOLxawpe8yPkkoXkbW+vJMjx
	 RDcChP70Hix0/Gc2NcUBB9xuWb1ZZQRoC0XFXZvMWcSS7GSLXGryYsee1x9h/3e8p/6Xb
	 Hj4hKAlijMSQdfZ6X7R8VgSSP1SjueukSz2hkfULC1uAPyng1LEx6rNjpXp3hJH1mxXgj
	 F2Vw87DxylstAtgew9+tpQOxoklgTqKG1yw0YSauv7VCcnAqS4PtHmYQpAX0sQsnINFJK
	 HFB9Oc5IRtO5nNko0+vDb/nEVQ4ly6cPJlLYTU/vZEWyCzdsrRFMUB+m1+4N8Tl6b0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=G+NOdjHkHl9vN4iGljGuXIxxlcOYyOo/fR1xEYtCypc=;
	b=a91KQ1QHQZJBnXb6zCXzimD3O7pOh3+u9P24iISTF8dR12ZFUMcnawvUQYWm6wDSzDd9
	 ISIRNef8FcahAr4WpLjoTZ2Q9vEGtlj7mxCWSFPkbaEIL+POIfbrT4kpm9tZsukQpqR3O
	 ELLooBQAOiPVsAVhUGd1rQBsGkNe53NTDCv0FoZ6X6k01k+6AAww/nfW3ZGeviiM+LHAQ
	 YZRGNJqjf0ZxZsKMXnU1d9ZujQeqkD75aqQcWljVsKq3MaeXQCvcx8tVaeeuhUoGghCnn
	 Q4CgipjUmaXVUXy0YWg4UbYoSGqaGqHsgWOGtq9ShmRkFWGdcu9HJXUubc4/Iu+52jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqLeRYZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BD96072A0B;
	Mon, 21 Dec 2026 17:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqLeRYZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C018D1F000E4;
	Mon, 21 Dec 2026 17:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873834;
	bh=G+NOdjHkHl9vN4iGljGuXIxxlcOYyOo/fR1xEYtCypc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqLeRYZLJkOXpLbq9+coWqYSpw69pmoZfcdbpGS/hGtsDWeyOQfAODT9CVUITD9Gl
	 ImEVwf25j59hUl7nhUVPrgeQ++/8Jas8edQTGQWRn47fNbc4Av64Bk8LFQ8aJQlNaS
	 cwGrRQaQB4dORo0KcI34ieQixxdGretMnC6w/+8MR7T015OGLMXmWeXdCRGKtehHyK
	 rC9aB3+L3VO6EH+vGlRseKzi58WacyQjhKzDqeXhRSbQ0Gf8od6FTQPDa5+IxwiioB
	 MqY03fqAer5s7E1d9oRReIacDIBKdm6uliu3pvpLiu6IewoS3sUvyfUiN7JYxgNTAu
	 6NkjY8bqtzekw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: bestcomm: ata: drop unused local variable 'inc'
Date: Mon, 21 Dec 2026 11:54:22 -0500
Message-ID: <20261221171316.1184659-347-sashal@kernel.org>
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

[ Upstream commit db1a748a3509da959c547689af40e8a064a19c6b ]

bcom_ata_init() declared and assigned a struct bcom_ata_inc *inc that
was never read, tripping clang -Wunused-but-set-variable:

  drivers/dma/bestcomm/ata.c:58:23: error: variable 'inc' set but not
  used [-Werror,-Wunused-but-set-variable]
     58 |         struct bcom_ata_inc *inc;
        |                              ^

Drop the declaration and the bcom_task_inc() call that fed it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260908213334.593584-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `db1a748a3509d` to the checked-out v7.3.6 tree
(`1a0388846138e`).** With Clang 21.1.8, the unmodified BestComm ATA
object failed at `ata.c:58` under `W=1e`. Applying the two-line deletion
made the same build pass. With default warning settings, both versions
compiled and produced byte-identical `.text` and `.rela.text` sections.

### Phase 1 — Commit message

- **1.1 Record:** `dmaengine: bestcomm: ata` is the subsystem prefix.
  The verb is “drop.” The stated intent is to remove the unused local
  pointer `inc` from `bcom_ata_init()`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Rosen Penev
  <rosenp@gmail.com>`, `Reviewed-by: Frank Li <Frank.Li@nxp.com>`, the
  link to the September submission, and `Signed-off-by: Vinod Koul
  <vkoul@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailer. [Linked submission](https://patch.
  msgid.link/20260908213334.593584-1-rosenp@gmail.com)
- **1.3 Record:** The author reports that Clang rejects a pointer
  assigned but never read when `-Wunused-but-set-variable` is treated as
  an error. The message quotes the diagnostic and source line. It gives
  no kernel version or runtime symptom.
- **1.4 Record:** The subject reads like cleanup, but the body
  identifies a build failure. The local compiler reproduced it.

### Phase 2 — Diff analysis

- **2.1 Record:** One file and one function change.
  `drivers/dma/bestcomm/ata.c` has zero additions and two deletions,
  both in `bcom_ata_init()`. [Changed function](/home/sasha/linux-
  cve/drivers/dma/bestcomm/ata.c:54)
- **2.2 Record:** The first deletion removes the local declaration. The
  second removes the assignment from `bcom_task_inc(tsk->tasknum)` on
  the successful allocation path, immediately before
  `bcom_load_image()`.
- **2.3 Record:** This is a build-correctness fix. `bcom_task_inc()`
  computes an address from the task variable table and a fixed offset.
  Neither it nor its address-conversion helper writes hardware state.
  The image loader separately obtains the increment-table address and
  writes the task image there. [Address calculation](/home/sasha/linux-
  cve/include/linux/fsl/bestcomm/bestcomm_priv.h:289) · [Image
  loader](/home/sasha/linux-cve/drivers/dma/bestcomm/bestcomm.c:182)
- **2.4 Record:** The deletion removes the cause of the diagnostic
  without changing allocation, error handling, or ATA setup. The
  matching machine-code and relocation sections provide a direct
  regression check for the tested configuration.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both lines to `9ea68df515392`,
  Sylvain Munaut’s 2007 commit `[POWERPC] bestcomm: ATA task support`.
  Ancestry checks place the code’s first release at v2.6.24. That dates
  the unused assignment, not the compiler diagnostic.
- **3.2 Record:** There is no `Fixes` target. Inspection of the
  introducing commit independently confirmed the declaration and
  assignment, and the commit is an ancestor of local `HEAD`.
- **3.3 Record:** Local file history shows the 2013 move into
  `drivers/dma`, a 2021 boot-lockup fix in `bcom_ata_reset_bd()`, and a
  2022 license-header change. None supplies a prerequisite for deleting
  this local.
- **3.4 Record:** Rosen Penev is a repeat DMA contributor. The scoped
  history includes separate BestComm changes to `gen_bd` and probe
  failure handling. `MAINTAINERS` identifies Vinod Koul as the DMA
  maintainer and Frank Li as its designated reviewer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:7700)
- **3.5 Record:** The candidate references no prerequisite, introduces
  no symbol, and applies to the exact file content in this checkout. It
  stands alone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** Archive research found a May posting, an August
  posting, and the September v2 matching the commit. `b4 dig -a`
  surfaced August v1. The commit link and retrieved mail established v2.
  Frank Li reviewed the change and requested a clearer subject. V2
  adopted his wording. The retrieved threads contain no technical
  objection, NAK, or stable nomination. [May posting](https://lore.kerne
  l.org/all/20260524024307.181634-1-rosenp@gmail.com/) · [August review
  thread](https://lore.kernel.org/all/20260817015747.136689-1-
  rosenp@gmail.com/) · [September v2](https://lore.kernel.org/all/202609
  08213334.593584-1-rosenp@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Koul, Li, LLVM recipients,
  and the DMA, kernel, and LLVM lists were included. Li supplied the
  review. Koul’s reply identifies the single patch and its upstream
  commit. [Maintainer reply](https://lore.kernel.org/all/178904943598.11
  8320.5959463863404222502.b4-ty@kernel.org/)
- **4.3 Record:** The linked submission contains the author’s compiler
  report. No separate reporter or affected-user count was established.
- **4.4 Record:** Each retrieved submission carries the two-line ATA
  change. The maintainer’s reply identifies it as `[1/1]`. No companion
  patch is needed.
- **4.5 Record:** No stable-specific discussion was verified. Direct
  stable-archive requests returned HTTP 403, and archive-search
  fallbacks returned 404 or 503. The decision does not rely on mailing-
  list silence.

### Phase 5 — Code semantics

- **5.1 Record:** `bcom_ata_init()` is the sole modified function.
- **5.2 Record:** A tree-wide C and header search found one in-tree
  caller, `mpc52xx_ata_probe()`, during platform-device probe. [Call
  site](/home/sasha/linux-cve/drivers/ata/pata_mpc52xx.c:762)
- **5.3 Record:** The initializer disables prefetch, allocates a task,
  resets its descriptors, loads its image, and configures the task and
  interrupts. The deleted call only computed an unused pointer.
- **5.4 Record:** The runtime chain is MPC52xx ATA platform probe →
  `bcom_ata_init()`. The reported failure occurs earlier, while
  compiling the driver. It requires neither a device probe nor a
  userspace action on the running kernel.
- **5.5 Record:** The ATA receive and transmit preparation functions use
  their own `inc` pointers to write transfer increments. BestComm FEC
  and generic buffer-descriptor code also write through theirs. Those
  uses explain why the deletion belongs only in the ATA initializer.
  [ATA receive and transmit setup](/home/sasha/linux-
  cve/drivers/dma/bestcomm/ata.c:99)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports `v7.3.6`. The unused
  declaration and assignment are present at lines 58 and 72 of the
  checked-out file. [Local source](/home/sasha/linux-
  cve/drivers/dma/bestcomm/ata.c:58)
- **6.2 Record:** The local file and the candidate’s parent both have
  blob ID `502a45d76adca`. `git apply --check` passed. Applying the
  patch to the temporary build source produced the candidate’s result
  blob, `40126f3f189ef`.
- **6.3 Record:** Path-limited history found no equivalent fix. The
  failing build on the original source confirms the diagnostic is still
  present in this checkout.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL.** The affected object implements the
  BestComm ATA task for Freescale MPC52xx PowerPC systems.
  `PATA_MPC52xx` selects `PPC_BESTCOMM_ATA`, which builds the affected
  object. [ATA Kconfig](/home/sasha/linux-cve/drivers/ata/Kconfig:817) ·
  [BestComm Makefile](/home/sasha/linux-
  cve/drivers/dma/bestcomm/Makefile:7)
- **7.2 Record:** The broader DMA subsystem shows recent fixes. The
  BestComm directory changes infrequently, and the latest local change
  to this ATA source was the 2022 license edit.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is builders who enable
  BestComm ATA and make this diagnostic fatal. The in-tree
  `52xx/lite5200b_defconfig` selects the driver.
- **8.2 Record:** On that configuration, Clang 21.1.8 compiled the
  original object with default warnings and rejected it with `W=1e`.
  Kbuild suppresses this diagnostic outside `W=1`, and `e` promotes
  warnings to errors. [Warning selection](/home/sasha/linux-
  cve/scripts/Makefile.warn:111) · [Warnings-as-errors
  setting](/home/sasha/linux-cve/scripts/Makefile.warn:201)
- **8.3 Record:** **MEDIUM severity.** The compiler stops and the
  affected object cannot be built under those settings. The evidence
  establishes a build failure, with no reported runtime crash,
  corruption, or security impact.
- **8.4 Record:** The benefit is concrete for strict builds and the
  regression risk is very low. The patched object passed the previously
  failing build, and the default build’s executable code and text
  relocations matched byte for byte.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the reproduced
  failure, successful patched build, exact source match, independent
  review, and two-line scope. The limiting factor is reach: default
  builds already succeed. The number of affected builders and any
  separate stable-list discussion remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:11)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The discarded expression only
  calculates an address. The before-and-after build test passed as
  expected. |
  | Fixes a real user-affecting bug | PASS | The original driver object
  failed to compile under `W=1e`. |
  | Important issue | PASS | The local stable rules explicitly include
  build errors. |
  | Small and contained | PASS | Two deletions in one function. |
  | No new feature or API | PASS | Only a local declaration and its
  assignment are removed. |
  | Applies to this tree | PASS | Exact preimage, clean apply check, and
  successful patched build. |

- **9.3 Record:** The applicable exception is a **build fix**.
- **9.4 Record:** The verified build benefit and very low regression
  risk justify backporting the commit unchanged to this checkout.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located `db1a748a3509d` by subject and path. Read the Git commit
body, diagnostic, and all trailers. |
| 2 | Inspected the diff, `--numstat`, the address helpers, and the
image loader. Confirmed two deletions and a separate write of the
increment image. |
| 3 | Ran line-limited blame, inspected `9ea68df515392`, checked release
and `HEAD` ancestry, and reviewed path-limited file and author histories
plus `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. Searched by author and subject and
retrieved the May, August, and September threads with `b4 mbox`. Direct
web retrieval failed, but the mailboxes supplied the review and revision
history. The separate stable-list check remained inconclusive. |
| 5 | Searched callers across C sources and headers. Read the probe,
initializer, helper bodies, image loader, and sibling increment-table
uses. |
| 6 | Checked `git describe HEAD`, Makefile version, source blob IDs,
local history, `git apply --check`, and patched blob identity. The
checkout’s driver file remained unmodified. |
| 7 | Read the Kconfig selections, object Makefile, and recent path-
limited histories for DMA, BestComm, and the ATA file. |
| 8 | Built `drivers/dma/bestcomm/ata.o` in a temporary tree with
`ARCH=powerpc LLVM=1` and `52xx/lite5200b_defconfig`. Default builds
passed before and after. `W=1e` failed before and passed after. `llvm-
objcopy` and `cmp` confirmed identical 988-byte `.text` and 444-byte
`.rela.text` sections in the default builds. Testing covered the driver
object; a full kernel build and hardware boot were not performed. |
| 9 | Checked the six criteria against the local stable rules, the exact
patch, and the compiler results. |

**YES**

 drivers/dma/bestcomm/ata.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/dma/bestcomm/ata.c b/drivers/dma/bestcomm/ata.c
index 502a45d76adca..40126f3f189ef 100644
--- a/drivers/dma/bestcomm/ata.c
+++ b/drivers/dma/bestcomm/ata.c
@@ -55,7 +55,6 @@ bcom_ata_init(int queue_len, int maxbufsize)
 {
 	struct bcom_task *tsk;
 	struct bcom_ata_var *var;
-	struct bcom_ata_inc *inc;
 
 	/* Prefetch breaks ATA DMA.  Turn it off for ATA DMA */
 	bcom_disable_prefetch();
@@ -69,7 +68,6 @@ bcom_ata_init(int queue_len, int maxbufsize)
 	bcom_ata_reset_bd(tsk);
 
 	var = (struct bcom_ata_var *) bcom_task_var(tsk->tasknum);
-	inc = (struct bcom_ata_inc *) bcom_task_inc(tsk->tasknum);
 
 	if (bcom_load_image(tsk->tasknum, bcom_ata_task)) {
 		bcom_task_free(tsk);
-- 
2.53.0

