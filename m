Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874308;
	b=x/E40cSgklz+mec7cvRTmEJFi178qB9ekDgS6gSru+FMhO8X9tZdeCo9wNVl8ZW42nEo
	 ABuHryJS8j/clprcxKISUHcDYVfm+/lxPFmI+4xG4ik5REiZJglTcftRZlJcmq3bOKosF
	 X4XCpSFxVhP3f64isafr8ciBa68RrjTFGTz9VxtBwgoR7+kD4q8vqA435gnQz62qKjZ1o
	 XyC5BnqZzbl9EddaESBwlBB4coN3n700n8so91DCX+lx8TaSBqPaxBB4d0xDJTW3GGEUx
	 kaLq8EAq4cJMPuf0W+QZpKUUTtXdxSHYJ/1L9IP3PmW05oXP64WoVkMPE5dg+DmezbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5x2KHL6SJ5AfZ8SbsD9O1EBwwub7cpdpPA0d1DD2Aao=;
	b=OZUzaIC8mqIcyLd6sBsz4DRhWq20905o73HWso3JNndJ8nIt3zNBkxIX/NAeXDHvAlbi
	 ar4yw9QPfp2p5OmUFZsG/Zhae3RW/6geDmzUQEM2uYwtajosPKFOW6PaKzB4ukZctB5I/
	 /VAQdWpM3MV2Ov8otHN3DMaK+mcpwr9MUZoTLq5SUt7lm7m6u0qj5qPelzkFKjBWyMFS7
	 nQJYGJyDyHTXQYkgUf5cPdi8/WpuMyaPsDinNOHOpd7rQn3rXe44kg+sZ0waEpxg8+mA3
	 MRa2mbIR5CgFiULaRIGI6OI3i/AkWN/+8jscVwYln/sOD5LMqvbA83aXp0TmEP5Xjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMT8CmhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3455B606E10F;
	Mon, 21 Dec 2026 17:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMT8CmhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E0A1F000D9;
	Mon, 21 Dec 2026 17:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874307;
	bh=5x2KHL6SJ5AfZ8SbsD9O1EBwwub7cpdpPA0d1DD2Aao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jMT8CmhRtJXbeiZInvKUqjM12cKCnHghN6TUc2WKOxOSFfLipNql6JKa2d3WKIZRx
	 e33zIA5PKgayUnwdJcKfymMeXScjA/brCLy+jModhjo098NhJq8tFnbRh5kSxw/kXX
	 uF9EYWATq74YivWpCXmU3oFuE8EqhWC4QjF0ewoXdK/vPnpPfoAdsxiFEzv/SX0T0Q
	 hdMhBcJH4zEykynRz0CjwL+gxJ2GSJwf11wW1KYydyCXOS0Mk/4LzeX9ejUfnW+lkI
	 lj7UVhxa1sN72VuEKLCxWrTcHnnYpzQew0hvxsc65juXPrG/BGol5uuBqggx1C8xZP
	 UpyLDT6qtpwuQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Golla Nagendra <nagendra.golla@amd.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	michal.simek@xilinx.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: zynqmp_dma: Fix stale kerneldoc comments
Date: Mon, 21 Dec 2026 11:58:27 -0500
Message-ID: <20261221171316.1184659-592-sashal@kernel.org>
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

From: Golla Nagendra <nagendra.golla@amd.com>

[ Upstream commit 67bb1c0e00cfd6988bad3c29491b753945431e8a ]

Correct kerneldoc comments that no longer matched the code.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260814045616.1661199-5-nagendra.golla@amd.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `67bb1c0e00cf` to the checked-out **v7.3.6** tree under the
documentation-fix exception. Its generated kernel-doc tells readers that
runtime resume puts the device into low power and always succeeds. The
local implementation enables two clocks and can return an error from
either operation. The patch corrects that contract and the description
of descriptor recycling. It applies cleanly, and I verified the
corrected text with the local kernel-doc tool.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | `dmaengine: zynqmp_dma:` is the subsystem prefix. The
verb is “Fix.” The stated intent is to bring stale kernel-doc into
agreement with the driver. |
| 1.2 Tags | `Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>` ·
`Reviewed-by: Frank Li <Frank.Li@nxp.com>` · `Link:` to the [original su
bmission](https://patch.msgid.link/20260814045616.1661199-5-
nagendra.golla@amd.com) · `Signed-off-by: Vinod Koul
<vkoul@kernel.org>`. These are all four trailers. |
| 1.3 Body | The author identifies a mismatch between comments and code.
The message gives no affected version, reporter, runtime symptom, trace,
or reproduction procedure. |
| 1.4 Hidden fix | The diff confirms the stated purpose. Every changed
line is a comment or a blank line. |

### Phase 2 — Diff analysis

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One file, `drivers/dma/xilinx/zynqmp_dma.c`, with 6
insertions and 7 deletions across five hunks. Four hunks edit kernel-doc
and one removes a blank line. |
| 2.2 Hunk behavior | **1.** Normalizes the `@idle` field markup and
removes trailing punctuation. **2.** Describes
`zynqmp_dma_free_descriptor()` as returning a descriptor to the free
pool. **3.** Removes a blank line before
`zynqmp_dma_chan_desc_cleanup()`. **4.** Specifies that
`zynqmp_dma_chan_probe()` returns zero or a negative error. **5.**
Corrects the operation, clock effect, and return contract of
`zynqmp_dma_runtime_resume()`. |
| 2.3 Mechanism | Two descriptions give materially wrong guidance. The
descriptor helper moves the parent and its children onto `free_list` and
increments `desc_free_cnt`. Runtime resume enables the main and APB
clocks, propagates either enable error, and disables the main clock if
APB enable fails. [Descriptor helper](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:442) · [Runtime
resume](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:1051) |
| 2.4 Quality | The new descriptions agree with the local function
bodies. Both source versions passed `scripts/kernel-doc -Wall -Werror`.
Comparing the rendered output showed exactly the intended text
corrections. This establishes a documentation benefit without claiming a
build failure. |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame | `b0cc417c163719` introduced the driver, including the
descriptor, `idle`, and probe wording, first released in v4.8.
`64c6f7da8c2cab` introduced runtime PM with the incorrect resume
description, first released in v4.16. Both are ancestors of local
`HEAD`. |
| 3.2 Fixes target | There is no `Fixes:` trailer to follow. Blame
identified the origins independently. |
| 3.3 File history | Local history includes PM rollback
(`1af5e66d6bb2`), descriptor-allocation cleanup (`dd0d85dfcf77`), and
probe/remove error handling (`c91df62a47c8`). The candidate was a
separate documentation patch in the same upstream series. |
| 3.4 Author | Golla Nagendra also authored those three driver fixes and
the earlier `zynqmp_dma_remove()` documentation correction,
`f7e89cba18a1`. Local `MAINTAINERS` names Vinod Koul as DMAengine
maintainer and Frank Li as reviewer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:7700) |
| 3.5 Prerequisites | The candidate introduces no symbol or API and
names no prerequisite. All documented operations exist locally. The
unmodified patch passes the local application check. |

### Phase 4 — Mailing-list research

| Step | Record: finding |
|---|---|
| 4.1 Submission and review | `b4 dig` found v1 patch 3/6 and v2 patch
4/8. Both submissions and the commit have the same Git patch ID. Frank
Li reviewed v1. The automated replies raised possible pre-existing
issues in cleanup and PM code. Those reports are unverified here and do
not describe effects of the comment edits. I found no objection to the
wording or stable nomination in the retrieved discussion. [Frank Li’s
review](https://lore.kernel.org/r/anStE5woQ3UWc08k@SMW015318) · [V2
submission](https://lists.openwall.net/linux-kernel/2026/08/14/259) |
| 4.2 Recipients | `b4 dig -w` identified Vinod Koul, Frank Li, and
Michal Simek as recipients, along with the DMAengine, ARM kernel, and
Linux kernel lists, AMD’s Git address, and the author. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/08/14/259) |
| 4.3 Bug report | The commit link identifies the patch submission. It
gives no independent user report, affected-user count, or runtime
failure attributable to these comments. [Original
submission](https://lists.openwall.net/linux-kernel/2026/08/14/259) |
| 4.4 Series | The cover letter identifies patch 4 as the kernel-doc
correction and describes the allocation, probe, and transfer fixes
separately. Vinod Koul acknowledged the series. [Cover
letter](https://lists.openwall.net/linux-kernel/2026/08/14/253) ·
[Maintainer reply](https://lists.infradead.org/pipermail/linux-arm-
kernel/2026-September/1168245.html) |
| 4.5 Stable discussion | The retrieved review and indexed search
yielded no stable-specific rationale for or against this change. Direct
stable-archive queries failed, so the wider archive history is
**unverified** and carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Symbols | The documented symbols are `struct zynqmp_dma_chan`,
`zynqmp_dma_free_descriptor()`, `zynqmp_dma_chan_probe()`, and
`zynqmp_dma_runtime_resume()`. The blank-line edit falls between
`zynqmp_dma_start_transfer()` and `zynqmp_dma_chan_desc_cleanup()`. |
| 5.2 Callers | `zynqmp_dma_free_desc_list()` and
`zynqmp_dma_chan_desc_cleanup()` call the descriptor helper. Platform
probe calls channel probe. Runtime resume is registered in `dev_pm_ops`
and is also called directly by probe when runtime PM is disabled.
[Descriptor callers](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:466) · [Completion
cleanup](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:643) ·
[PM registration](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:1072) · [Probe
calls](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:1134) |
| 5.3 Callees | `list_move_tail()` implements descriptor recycling.
Channel probe can return `-ENOMEM`, `-EINVAL`, or a propagated resource,
property, or IRQ error before its final `return 0`. Runtime resume
checks both `clk_prepare_enable()` calls. [Channel
probe](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:913) |
| 5.4 Reachability | A completion IRQ schedules the tasklet, which calls
descriptor cleanup and reaches the recycling helper. Device binding and
power management reach the other documented functions. The documentation
defect itself is observable by rendering the file, without hardware,
privileges, or a timing condition. [IRQ handler](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:737) · [Tasklet](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:776) |
| 5.5 Similar patterns | The old descriptor summary also appears on
`zynqmp_dma_issue_pending()`, which actually starts pending work. The
old resume description duplicates the adjacent runtime-suspend
description, where disabling clocks and returning zero accurately
describe the implementation. [Issue pending](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:667) · [Runtime
suspend](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:1027) |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile confirms 7.3.6. All four original comment
blocks and the extra blank line are present in that revision. |
| 6.2 Backport difficulty | **Clean apply.** The sole difference in this
file between the candidate’s parent and local `HEAD` is an unrelated
label deletion in `zynqmp_dma_probe()`. `git apply --check --verbose`
passed, and the patch applied to a temporary copy of the local source. |
| 6.3 Equivalent fix | Local history includes earlier kernel-doc fixes
for removal and the tasklet. Direct inspection and the pre-patch
rendering establish that these specific descriptions still need
correction. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. Its scope is the
Xilinx ZynqMP DMA driver, built under `CONFIG_XILINX_ZYNQMP_DMA`. The
affected audience is readers of that driver’s documentation.
[Kconfig](/home/sasha/linux-cve/drivers/dma/Kconfig:720) · [Build
rule](/home/sasha/linux-cve/drivers/dma/xilinx/Makefile:4) |
| 7.2 Activity | The latest 20 local commits under `drivers/dma/xilinx/`
include descriptor, IRQ, probe, and PM work. The misleading descriptions
predate that recent maintenance, as the line blame confirms. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Developers and maintainers consulting this driver’s
source or generated kernel-doc, particularly when investigating
descriptor reuse or clock-enable failures. |
| 8.2 Trigger | Reading or rendering the affected documentation exposes
the incorrect statements deterministically. Runtime frequency and
unprivileged syscall reachability do not apply to a documentation
defect. |
| 8.3 Severity | **LOW.** The observable failure is incorrect technical
guidance. The patch changes no executable statement. |
| 8.4 Trade-off | The benefit is modest and directly demonstrated in the
rendered output. Runtime regression risk is negligible, and the clean
application requires no backport adjustment. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the incorrect local
documentation, the verified replacement text, subsystem review, and
clean application. The limiting consideration is severity: this corrects
a driver reference and provides no crash, security, or runtime fix.
Wider stable-list discussion remains unverified.

**9.2 Record:** Applying the requested stable criteria gives the
following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Checked against the
implementations and rendered before and after with warnings treated as
errors. |
| Fixes a real bug affecting users | PASS | The generated reference
gives readers incorrect descriptor semantics and an incorrect runtime-
resume contract. |
| Fixes an important runtime issue | FAIL | Documentation severity is
low. |
| Small and contained | PASS | One driver file, 6 insertions and 7
deletions. |
| No new features or APIs | PASS | Only kernel-doc and whitespace
change. |
| Applies to this tree | PASS | The exact patch passed the dry run and
applied to a copy of v7.3.6 source. |

**9.3 Record:** The documentation-fix exception specified for this
review applies. The corrections to descriptor recycling and resume error
handling establish a concrete benefit beyond the punctuation and
whitespace edits.

**9.4 Record:** Include the patch in this tree on that documentation
merit.

### Verification

- **Phase 1.** Located the commit with a subject search restricted to
  the driver path. Read its subject, body, author, and complete trailers
  with `git log`.
- **Phase 2.** Used `git show --numstat --patch`, read all five hunks
  and their surrounding function bodies, and ran `git diff --check`.
  Confirmed one file, the 6/7 line counts, and comment-only changes plus
  one blank line.
- **Phase 3.** Ran line-range `git blame` against both the candidate
  parent and `HEAD`. Inspected both originating commits and checked
  ancestry against `HEAD` and adjacent release tags with `git merge-base
  --is-ancestor`. File-, function-, and author-scoped history
  established the related work.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and saved-
  thread modes. Read the v1 review and v2 thread, checked the public
  mailing-list copy, and compared both emailed patches with the commit
  using `git patch-id --stable`. Direct Lore access returned HTTP
  errors. The saved threads verified the review history. The separate
  stable-list search remains inconclusive.
- **Phase 5.** Semcode was unavailable. Used `git grep` and read the
  driver’s call sites, callback registrations, error returns, list
  operations, clock calls, and neighboring comments.
- **Phase 6.** Checked the tag, Makefile, `HEAD` hash, and driver blob.
  Compared the candidate parent with the local file, ran `git apply
  --check --verbose`, and applied the patch to a temporary copy. The
  checkout’s driver file remained unchanged.
- **Phases 7–8.** Read Kconfig, Kbuild, `MAINTAINERS`, and the last 20
  commits scoped to the Xilinx DMA directory. Ran `scripts/kernel-doc
  -Wall -Werror` on both local-source copies. Both exited zero without
  diagnostics. The output diff verified the corrected `idle`,
  descriptor, probe, and resume descriptions.
- **Phase 9.** Compared those findings with the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8) and the documentation exception in the request.
  Validation covered the changed documentation. No kernel build or
  hardware test was performed.

**YES**

 drivers/dma/xilinx/zynqmp_dma.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 56464b6dc283f..41620facab31d 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -208,7 +208,7 @@ struct zynqmp_dma_desc_sw {
  * @irq: Linux IRQ number, or -1 when not registered
  * @is_dmacoherent: Tells whether dma operations are coherent or not
  * @tasklet: Cleanup work after irq
- * @idle : Channel status;
+ * @idle: Channel status
  * @desc_size: Size of the low level descriptor
  * @err: Channel has errors
  * @bus_width: Bus width
@@ -435,7 +435,7 @@ zynqmp_dma_get_descriptor(struct zynqmp_dma_chan *chan)
 }
 
 /**
- * zynqmp_dma_free_descriptor - Issue pending transactions
+ * zynqmp_dma_free_descriptor - Return a descriptor to the free pool
  * @chan: ZynqMP DMA channel pointer
  * @sdesc: Transaction descriptor pointer
  */
@@ -617,7 +617,6 @@ static void zynqmp_dma_start_transfer(struct zynqmp_dma_chan *chan)
 	zynqmp_dma_start(chan);
 }
 
-
 /**
  * zynqmp_dma_chan_desc_cleanup - Cleanup the completed descriptors
  * @chan: ZynqMP DMA channel
@@ -908,7 +907,7 @@ static void zynqmp_dma_chan_remove(struct zynqmp_dma_chan *chan)
  * @zdev: Driver specific device structure
  * @pdev: Pointer to the platform_device structure
  *
- * Return: '0' on success and failure value on error
+ * Return: 0 on success and negative error code on failure
  */
 static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 			   struct platform_device *pdev)
@@ -1042,11 +1041,11 @@ static int __maybe_unused zynqmp_dma_runtime_suspend(struct device *dev)
 }
 
 /**
- * zynqmp_dma_runtime_resume - Runtime suspend method for the driver
+ * zynqmp_dma_runtime_resume - Runtime resume method for the driver
  * @dev:	Address of the device structure
  *
- * Put the driver into low power mode.
- * Return: 0 always
+ * Enable device clocks.
+ * Return: 0 on success and failure value on error
  */
 static int __maybe_unused zynqmp_dma_runtime_resume(struct device *dev)
 {
-- 
2.53.0

