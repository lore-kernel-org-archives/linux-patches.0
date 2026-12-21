Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875388;
	b=TX+8CTgnEBRiz3XVzYDonz2Ad+s+q5+Y5ISnN+jpLDSHWTomaUQO8OspKGVPtaw5Srtu
	 prySgY6l6XnJhkwCPh34TQlX6M2lUS+IzzqTfxnENyKdSuj9cKNqXPu57O+Cm5wnWZJdf
	 i5Z3/2VLbqS8ehRlnrJfoA07acYX0kUO55w/43T/ZAKrWii+y1N+tjSoCJQTwwQJD3xgC
	 Udf0ULkxjlamjnyh0l4iD4YP9l9SoYR2FJxW/+P3ROvn338IZ2mCT8QoRqwA1bbiVyJVo
	 +TA5UOK02U0JXMj2geBIpc0yPv+uVE3GD81g0G49fmNYmlt7yoYQlLxoaJQ7CM/2JxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2i0xV8T5ddvNa9wvsgCzNe3yZirhOWGCxx0vWSHKA+c=;
	b=0Mte/LRUUNTJuEKH4bU9nkYzuAGRdAmaLQa4ljiKBh01GHyE2v8D7QZ7dGdD2mg+J16l
	 tLQbatsh1MJD17r0P/5ejfdbRWNoHE9mxY6bs2TAgbEmcln237ZK/t8LBEI5brJjaVgBI
	 d+Arjuk3AknozFcc7x2Ba0ODBwO7y5e2wWRPEi9JULrSyEfEC8s3/SnjfBjCYYmRJapIu
	 KsPKtjXmBjZsc/cds/SEOiB4VRXbVljhd4erNlRscv0PAf4RzcvBiLPD5ymVtH6kNSW0W
	 A1xCEMoIvs9OK470lNjqEhOHdZHn4lWvWM2Azz6l9vG4e1cDJMMAww67D5hRn/bxSoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLT3snOg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C1E60D8ADF;
	Mon, 21 Dec 2026 17:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLT3snOg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBDC1F000D9;
	Mon, 21 Dec 2026 17:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875388;
	bh=2i0xV8T5ddvNa9wvsgCzNe3yZirhOWGCxx0vWSHKA+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLT3snOg7Q//TjFgE1AHY3jO3+WTWXOVBstXDmmP77hNRhg3gN6UbtD/CGdsf1dwo
	 tiKr9ufIGPgm3Kso6bR8YYf/HmNCK7aDUeyDqJuLWzFXaWxmyFOY9E6q9mt/3NP3VS
	 XtX70XCpJa0YgpZ8RBfYRFCrEDBsymTH8A525vqZqRfH7N/xHHYatujYoPB7iuxK5N
	 OhSzbzc3zngElte/cXBKXV3cYnVP7ywa7HuLaACxbetUn25/aePg28iBV/Pt4ZXYDA
	 IsyeWyqmN45uNM1KD0y7hHclAUe+viFmi3Od+uUCmu4T0U8xx2D8jIi6lVQqQ/16cG
	 EMg+3yPXtenIg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kishon@kernel.org,
	mhiramat@kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] phy: uniphier-usb3: no devm for nvmem_cell_get
Date: Mon, 21 Dec 2026 12:08:27 -0500
Message-ID: <20261221171316.1184659-1192-sashal@kernel.org>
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

[ Upstream commit 83db6a55816f72a4cc20ce073d573efaf19ec0a4 ]

There is absolutely no reason to extend the lifetime of nvmem_cell_get
to after removal of the driver. Use and free right after use.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
Link: https://patch.msgid.link/20260304041602.7539-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `83db6a55816f` to the checked-out **v7.3.6** tree. Each full
initialization of an affected PHY can retain three NVMEM cell handles
and three device-managed resource records until the PHY driver unbinds.
The PXs3 USB controller has a suspend/resume path that repeats those
acquisitions while the driver stays bound. The patch fixes that
accumulation, applies cleanly, and passed a targeted ARM64 build and
isolated helper tests.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `phy: uniphier-usb3` is the subsystem prefix. “no devm”
expresses the action of replacing device-managed acquisition with an
explicit release after use. |
| 1.2 Tags | `Signed-off-by: Rosen Penev <rosenp@gmail.com>` ·
`Reviewed-by: Manivannan Sadhasivam
<manivannan.sadhasivam@oss.qualcomm.com>` · `Reviewed-by: Kunihiko
Hayashi <hayashi.kunihiko@socionext.com>` · `Link:` to the [original sub
mission](https://patch.msgid.link/20260304041602.7539-1-
rosenp@gmail.com) · `Signed-off-by: Vinod Koul <vkoul@kernel.org>`.
These are all the trailers. |
| 1.3 Body | The author identifies an unnecessarily long cell lifetime
and proposes freeing the cell after its read. The message gives no
affected version, observed failure, stack trace, or test result. |
| 1.4 Hidden fix | The message understates the consequence. The
acquisition is inside a repeatable PHY initialization callback. Each
successful acquisition adds a fresh managed resource, including when the
subsequent read fails. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one hunk, **+2/−1**. The
change is confined to `uniphier_u3hsphy_get_nvparam()`. |
| 2.2 Before and after | Previously, `devm_nvmem_cell_get()` attached
the cell to `priv->dev`. The patch calls `nvmem_cell_get()`, reads the
cell, then calls `nvmem_cell_put()` before checking the read result. A
failed get returns directly. Both outcomes after a successful get now
release the handle. |
| 2.3 Mechanism | Resource and reference accumulation. The managed
getter allocates a devres record, obtains a cell, and adds the record to
the device. The driver's PHY exit callback handles clocks and resets
without releasing those records. Driver unbind eventually releases them.
|
| 2.4 Quality | The put is correctly placed after the last use of
`cell`. `nvmem_cell_read()` returns a separately allocated buffer, so
`*val = *buf` and `kfree(buf)` remain valid. The patch changes neither
the trim calculation nor the returned read error. [Driver
helper](/home/sasha/linux-cve/drivers/phy/socionext/phy-uniphier-
usb3hs.c:101) · [NVMEM read implementation](/home/sasha/linux-
cve/drivers/nvmem/core.c:1665) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `5ab43d0f86979`, Kunihiko Hayashi’s original UniPhier USB3
PHY driver, introduced the managed get in the init path. Ancestry checks
place its first mainline release at **v4.20**. It is an ancestor of
local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. Inspection of
the blame-identified commit independently confirmed both the acquisition
and its initialization caller. The five later local commits touching the
file left that ownership pattern in place. |
| 3.3 File history | Later changes covered optional clocks, resource
mapping, Pro5 support, RX sync configuration, and the NX1 compatible.
The candidate’s parent and local `HEAD` have the identical driver blob,
`8c8673df00842`. |
| 3.4 Author | Rosen Penev has other PHY contributions, including
MediaTek and MiPHY changes. Local `MAINTAINERS` lists Vinod Koul as
generic PHY maintainer, Manivannan Sadhasivam as a PHY reviewer, and
Kunihiko Hayashi as a UniPhier maintainer. Hayashi also authored this
driver. |
| 3.5 Prerequisites | The local NVMEM consumer API provides both the
unmanaged getter and its matching put, including the disabled-
configuration stubs. No prerequisite commit or companion patch is
needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the upstream diff by
patch ID. It found one v1 submission and six thread messages. Hayashi
explicitly identified repeated cell creation. Sadhasivam also reviewed
it. Markus Elfring suggested scope-based cleanup, which Penev declined.
The thread contains no NAK, correctness objection, or stable nomination.
[Original thread](https://lore.kernel.org/all/20260304041602.7539-1-
rosenp@gmail.com/) · [Hayashi’s
review](https://lkml.iu.edu/hypermail/linux/kernel/2603.0/05962.html) |
| 4.2 Recipients | `b4 dig -w` identified Vinod Koul, Neil Armstrong,
Kunihiko Hayashi, Masami Hiramatsu, and the `linux-phy`, `linux-arm-
kernel`, and `linux-kernel` lists, alongside the author. |
| 4.3 Bug report | The `Link:` points to the patch submission. The
retrieved thread provides a code-level explanation of repeated
allocation. It contains no independent field report, affected-user
count, or measured memory growth. |
| 4.4 Series | `b4 dig -a` identified a standalone patch. Koul’s reply
also identifies it as `[1/1]`. |
| 4.5 Stable history | I found no stable-specific technical discussion
or objection. Direct access to the stable archive search returned HTTP
403. List-scoped subject and function searches returned HTTP 404, while
a control query found a known stable release thread. This establishes
the search result, not exhaustive absence. |

### Phase 5 — Code paths and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `uniphier_u3hsphy_get_nvparam()` is the only
modified function. |
| 5.2 Callers | Its sole direct caller,
`uniphier_u3hsphy_get_nvparams()`, requests `rterm`, `sel_t`, and `hs_i`
in sequence, stopping on the first error.
`uniphier_u3hsphy_update_config()` invokes it for SoC data with a trim
callback. |
| 5.3 Callees | The helper gets the cell, reads it, copies one byte, and
frees the buffer. The added `nvmem_cell_put()` frees the cell handle and
releases its NVMEM references. [NVMEM release
implementation](/home/sasha/linux-cve/drivers/nvmem/core.c:1571) |
| 5.4 Reachability | The PXs3 reference gadget board explicitly connects
DWC3’s `usb2-phy` to `usb0_hsphy0`. In peripheral mode, DWC3 can exit
its PHY on suspend and call `dwc3_core_init_for_resume()` on resume.
That reaches `dwc3_phy_init()` → `phy_init()` →
`uniphier_u3hsphy_init()` → trim reads. Generic PHY calls the driver’s
init when `init_count` is zero. A matching exit allows a later init to
run it again. This is a device power-management path. Direct
unprivileged triggering is unverified. [PXs3 board
wiring](/home/sasha/linux-cve/arch/arm64/boot/dts/socionext/uniphier-
pxs3-ref-gadget0.dts:20) · [DWC3 resume](/home/sasha/linux-
cve/drivers/usb/dwc3/core.c:2627) · [Generic PHY
init](/home/sasha/linux-cve/drivers/phy/phy-core.c:225) |
| 5.5 Similar patterns | The NVMEM core’s own
`nvmem_cell_read_variable_common()` uses the same read → put → check-
buffer ordering. The scoped search found no second cell-read helper in
the Socionext PHY drivers. [NVMEM precedent](/home/sasha/linux-
cve/drivers/nvmem/core.c:1883) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `HEAD` is `1a0388846138e`, tagged **v7.3.6**. The
Makefile agrees. The affected driver still uses `devm_nvmem_cell_get()`
at line 107. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check` passed.
Applying the diff to an isolated copy of the local file produced the
exact upstream postimage, `c8971eee36404`. The patched driver object
compiled for ARM64 with UniPhier USB3 PHY and NVMEM enabled. |
| 6.3 Equivalent fix | The current helper, driver exit path, and file
history show no equivalent earlier release of the cells. The upstream
candidate itself is not an ancestor of local `HEAD`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is the Socionext UniPhier high-
speed PHY driver for its USB3 controller. The change is local to that
driver. |
| 7.2 Activity | Local `drivers/phy/` history shows active maintenance.
This particular driver has only six commits in local history, with the
latest file change in November 2021. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Platform- and configuration-specific. LD20 and PXs3
provide the trim callback, and NX1 maps to the PXs3 data. Actual
retention requires successful cell acquisition. The local ARM64
defconfig enables the UniPhier USB3 PHY and eFuse drivers. |
| 8.2 Trigger | A full trim pass acquires three cells per PHY. Each
later init after the last matching exit can acquire three more while the
PHY platform driver remains bound. The PXs3 peripheral suspend/resume
path establishes a concrete trigger. Its frequency on deployed boards is
unknown. |
| 8.3 Severity | **MEDIUM.** The amount of retained kernel memory and
the number of outstanding provider references grow with qualifying
initializations. Driver unbind reclaims them. No crash, OOM, or security
impact was verified. |
| 8.4 Trade-off | **Moderate benefit on affected systems, very low
regression risk.** The fix eliminates cumulative retention on a normal
device lifecycle path. It changes three diff lines and follows an
ownership pattern already used by the NVMEM core. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the repeatable
allocation, a concrete in-tree consumer, correct handling of both read
outcomes, maintainer review, exact applicability, and successful local
verification. The limiting factors are narrow hardware exposure and a
small per-cycle cost. Hardware measurements, field frequency, and direct
unprivileged reachability remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** Ownership verified against
NVMEM core. The ARM64 driver object built, and an isolated test of the
patched helper passed success, get-error, and read-error cases. Hardware
testing remains unverified. |
| Fixes a real bug affecting users | **PASS.** Ordinary PHY
reinitialization can retain additional cells and devres records on an
in-tree board configuration. |
| Important issue | **PASS.** Repeated kernel resource accumulation
persists for the driver binding’s lifetime. Severity is medium. |
| Small and contained | **PASS.** One helper, one file, +2/−1. |
| No new features or APIs | **PASS.** The patch uses existing NVMEM
consumer calls. |
| Applies to the local tree | **PASS.** Clean application, identical
upstream postimage, successful targeted build. |

**9.3 Record:** No exception category applies. This qualifies as a
resource-lifetime fix.

**9.4 Record:** Backport the upstream change as written to v7.3.6.

### Verification

- **Phase 1.** A path-limited subject search located the upstream commit
  on `origin/master`. `git show` confirmed the subject, body, author,
  and complete trailer list.
- **Phase 2.** `git show --numstat --patch` confirmed +2/−1. Reading the
  NVMEM get, read, put, and managed-release implementations established
  allocation ownership and error behavior. An isolated test compiled the
  exact patched helper with mocked NVMEM calls and address/undefined-
  behavior sanitizers. Return values, copied data, put counts, and
  buffer frees passed in all three cases.
- **Phase 3.** Range-limited `git blame`, `git show 5ab43d0f86979`,
  file- and author-scoped logs, and `git merge-base --is-ancestor`
  verified provenance. The introducing commit is absent from v4.19 and
  present in v4.20-rc1, v4.20, and local `HEAD`. The consumer header and
  `MAINTAINERS` verified API availability and review roles.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` established the patch-
  ID match, revisions, recipients, and full discussion. Direct web
  access to the submission failed, but the downloaded thread and public
  review mirror supplied its contents. The separate stable and bug-
  report searches yielded no matching discussion. [Archived submission](
  https://lkml.iu.edu/hypermail/linux/kernel/2603.0/05650.html) ·
  [Archived
  review](https://lkml.iu.edu/hypermail/linux/kernel/2603.0/05962.html)
- **Phase 5.** With no semcode tool available, source searches and
  function-body inspection traced the board wiring, DWC3 suspend/resume,
  generic PHY init/exit accounting, the three trim reads, device unbind
  cleanup, and the analogous NVMEM core helper.
- **Phase 6.** The exact tag, Makefile, ancestry, blob IDs, `git apply
  --check`, and file-scoped history verified local applicability. After
  supplying missing build inputs to the temporary source copy, the ARM64
  object build passed. `nm` confirmed references to `nvmem_cell_get`,
  `nvmem_cell_read`, and `nvmem_cell_put`. The reviewed checkout’s
  driver remained unmodified.
- **Phase 7.** The latest 20 path-scoped history entries for the PHY
  subsystem and Socionext directory, plus the complete six-entry driver
  history, established activity and file churn.
- **Phase 8.** The driver match table, Kconfig, ARM64 defconfig, PXs3
  device tree, and PM callbacks established the affected configurations
  and repeatable lifecycle. The per-cycle count follows from the three
  named gets and one devres registration per successful get.
- **Phase 9.** Compared the verified resource behavior, patch size,
  build, and helper tests with the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8). The decision does not depend on a field failure,
  hardware test, or stable nomination.

**YES**

 drivers/phy/socionext/phy-uniphier-usb3hs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/socionext/phy-uniphier-usb3hs.c b/drivers/phy/socionext/phy-uniphier-usb3hs.c
index 8c8673df00842..c8971eee36404 100644
--- a/drivers/phy/socionext/phy-uniphier-usb3hs.c
+++ b/drivers/phy/socionext/phy-uniphier-usb3hs.c
@@ -104,11 +104,12 @@ static int uniphier_u3hsphy_get_nvparam(struct uniphier_u3hsphy_priv *priv,
 	struct nvmem_cell *cell;
 	u8 *buf;
 
-	cell = devm_nvmem_cell_get(priv->dev, name);
+	cell = nvmem_cell_get(priv->dev, name);
 	if (IS_ERR(cell))
 		return PTR_ERR(cell);
 
 	buf = nvmem_cell_read(cell, NULL);
+	nvmem_cell_put(cell);
 	if (IS_ERR(buf))
 		return PTR_ERR(buf);
 
-- 
2.53.0

