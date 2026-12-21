Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873489;
	b=sI1dABOxn1hOxsQxxchlKy2LvUCXMqQc7sd83QzPf4zs9G+rNQ8KZQrzAMV1t2oKBWMX
	 RV6U1nXsgOPNXFyFdbwAf1bpMgRMCSASrHDLTQMfO8fbGf+tiuWGTxHjYtwhcXSlDTj3p
	 xXfqAorxw6A++aU44+YKne/8Q8N1b8iYbsqk6YRqdeSs8+K/BGJE0crqod7u65Zw2Ym7d
	 MNh2Obt43ZAtP4YmTnwP2MMyka2mzMzu7ErfRqRtvjP3wuUv/9IRo0ee4OIcH2FmTTz5a
	 KgYl55p5BFB/rbVTw/o+YJovJ/xJxuGvC/Dr8cfBUPl6gzhZ+9iN4TGkFoTiMcQDv2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WVEv9NvMPNqLBTX1d6wrf8pxWUNFnnOb/u/hiqavopk=;
	b=A+QQ+GmPSacyoeK4qqE1KfHcTGYrb+z4mBoXyi9Vf59NYRr/MNrPo6D0TEI+9n1femsG
	 bOveUHgv0MKDyPuhr2MCgaNoC213lAQXChzN6ZVTMcD+PsPpcnw/88jkjUTD3sUKNAjZv
	 GBhuOq/vQkBHedD59fhQ0BLQfwpKQ5AcyYzba5w5EL/FVnhGVSIKOgw+SZE6Vt+WInPLC
	 HwoRCxJKgX+FLdrwofhw4uKkrvHabF7GCxfvBAqkdt62sN0l6vCVaHDlnsLVEE/h7qosa
	 K7J0yVGw5gnzJJr68dxBSZyQipPLoy4pbW2n8dmjCubv86sU+Jn+X2t6lkhKH9cWrNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkHI9QWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455506086CE8;
	Mon, 21 Dec 2026 17:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkHI9QWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273731F00AC4;
	Mon, 21 Dec 2026 17:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873489;
	bh=WVEv9NvMPNqLBTX1d6wrf8pxWUNFnnOb/u/hiqavopk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UkHI9QWj+vRi8kx3A+F6jgkO8AfL6wshAvNy58k9t7y7ooiLLz4UT2EsunZOdz57S
	 YkAVhH2JtYWdOBD6Epk66U5KDOaJEeEWizmd2FIV07zBGGXF1Ux7/cPOmH0Oi1+bHi
	 WaxLG2msm2S+cccR89iBm0nAevq84Dh2Jc6hpFlY0BMqaYQikZg6mXudWx0KOGQl5P
	 Y9BuA4t9WjY/+9HxBgbiDltfYdSkLxIl5Iu1gG4oDSCKvN2oDjvh1wMRQlV4NPLcUW
	 gRJ2Bu3mgFhyhHVfpv0mlaP7dCi1XE4qsoLIEbcrPn54X+oqEZjhwAuhtDkE16WVqe
	 sf0Ie80cxT0gQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kishon@kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] phy: apple: atc: remove stale kernel-doc for removed struct members
Date: Mon, 21 Dec 2026 11:51:12 -0500
Message-ID: <20261221171316.1184659-157-sashal@kernel.org>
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

[ Upstream commit 9e92152cd3d64a6d1e2984f632d8d70d6fc82bfd ]

The @sw and @mux members were never present in struct apple_atcphy,
causing kernel-doc warnings.

Assisted-by: opencode:big-pickle
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260909220810.52310-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `9e92152cd3d6` to the checked-out **Linux 7.3.6** tree. Its
Apple Type-C PHY driver documents two nonexistent struct members. I
reproduced both kernel-doc warnings locally. With `-Werror`, the checker
exited **3** before the patch and **0** afterward. The exact upstream
patch applies cleanly and removes only the two incorrect comment lines.
[Local driver source](/home/sasha/linux-cve/drivers/phy/apple/atc.c:588)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `phy: apple: atc`. Action `remove`. The
  stated intent is to delete stale kernel-doc entries for `sw` and
  `mux`.
- **1.2 Record:** The complete trailers are `Assisted-by: opencode:big-
  pickle`, `Signed-off-by: Rosen Penev <rosenp@gmail.com>`, `Reviewed-
  by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>`,
  `Link:
  https://patch.msgid.link/20260909220810.52310-1-rosenp@gmail.com`, and
  `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There is no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
- **1.3 Record:** The body correctly identifies the kernel-doc warnings.
  Its claim that the members were *never present* is historically
  incorrect. The original driver declared both fields. A later commit
  removed them and left the comments behind. The message gives no
  affected version or runtime symptom.
- **1.4 Record:** This is an explicit documentation fix. The earlier
  field-removal commit addressed a switch/mux lifetime issue. This
  candidate fixes the resulting documentation mismatch.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/phy/apple/atc.c`, one hunk, **0
  additions and 2 deletions**. The hunk edits the comment for `struct
  apple_atcphy`. It modifies no function or declaration.
- **2.2 Record:** Before the patch, kernel-doc encounters `@sw` and
  `@mux` between `@rcdev` and `@lock`. Afterward, those surrounding
  entries match the corresponding end of the struct declaration.
  [Comment and declaration](/home/sasha/linux-
  cve/drivers/phy/apple/atc.c:587)
- **2.3 Record:** The bug is a documentation-to-declaration mismatch.
  The local parser flags descriptions whose names are absent from the
  member list. [Kernel-doc check](/home/sasha/linux-
  cve/tools/lib/python/kdoc/kdoc_parser.py:607)
- **2.4 Record:** The fix is surgical. It removes exactly the entries
  identified by the checker, preserves the descriptions of real fields,
  and changes no executable code.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both comments to `8e98ca1e74db`
  (`phy: apple: Add Apple Type-C PHY`). They were correct at
  introduction. `1854082fe0dd` (`phy: apple: atc: Fix typec switch/mux
  leak on unbind`) deleted both fields and introduced the mismatch. On
  the mainline ancestry leading to this checkout, the removal first
  appears in **v7.1-rc5**.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `1854082fe0dd` and an ancestry check independently establish that the
  field removal is in local `HEAD`.
- **3.3 Record:** The only subsequent local commit touching this file is
  `6bc133d64056`, which changes PIPE handler state handling in a
  different function. The documentation patch stands alone.
- **3.4 Record:** Rosen Penev has prior PHY contributions, including
  MediaTek and Qualcomm driver changes. The local `MAINTAINERS` file
  lists Vinod Koul as PHY maintainer and Manivannan Sadhasivam as a PHY
  reviewer. [Maintainer listing](/home/sasha/linux-
  cve/MAINTAINERS:10996)
- **3.5 Record:** The sole applicability condition is that the fields
  are gone and the comments remain. This checkout satisfies both. No
  prerequisite or backport adjustment is needed.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4` recovered v1 from June 7 and v2 from September 9,
  2026. Both have the same patch ID. An automated v1 review warned that
  deleting the comments could leave existing fields undocumented. Local
  source inspection and the before/after test resolve that concern for
  7.3.6. Manivannan supplied `Reviewed-by` and requested the historical
  wording change that appeared in v2. Vinod acknowledged application
  upstream. The recovered thread contains no NAK or stable nomination.
  [v1 discussion](https://lore.kernel.org/all/20260608053525.12354-1-
  rosenp@gmail.com/T/) · [v2 discussion](https://lore.kernel.org/all/202
  60909220810.52310-1-rosenp@gmail.com/T/)
- **4.2 Record:** Recipients included PHY maintainer Vinod Koul, PHY
  reviewer Neil Armstrong, Apple maintainers Sven Peter and Janne
  Grunau, and the `linux-phy`, Asahi, ARM kernel, and Linux kernel
  lists. V2 also copied Manivannan.
- **4.3 Record:** An independent June 12 kernel test robot report
  records both exact warnings. A July report records the `sw` warning in
  a successful build. The number of affected human users is unknown.
  [June report](https://lore.kernel.org/all/202606121555.hvvZntPB-
  lkp@intel.com/) · [July
  report](https://lore.kernel.org/all/202607260311.Mnd1CzmA-
  lkp@intel.com/)
- **4.4 Record:** Both revisions are single-patch submissions. V2 is the
  latest revision found, and its diff matches the candidate.
- **4.5 Record:** Stable-archive searches by candidate subject and
  diagnostic found no matching discussion. A separate search found the
  earlier switch/mux leak fix. That is a different change.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The affected symbol
  is the documented type `struct apple_atcphy`.
- **5.2 Record:** There are no affected runtime callers. The driver uses
  `sw` and `mux` as local variables in `atcphy_probe_switch()` and
  `atcphy_probe_mux()`. Neither is a struct field. [Switch
  registration](/home/sasha/linux-cve/drivers/phy/apple/atc.c:2073) ·
  [Mux registration](/home/sasha/linux-cve/drivers/phy/apple/atc.c:2163)
- **5.3 Record:** No driver callee changes. The relevant tool path
  builds a list of declared members and calls `check_sections()` to
  validate the descriptions. [Parser call site](/home/sasha/linux-
  cve/tools/lib/python/kdoc/kdoc_parser.py:857)
- **5.4 Record:** Running kernel-doc on this source reaches the warning
  directly. Kbuild also invokes the checker when compiling an in-tree
  object with extra warnings enabled. No device operation or syscall is
  involved. [Kbuild checker](/home/sasha/linux-
  cve/scripts/Makefile.build:170) · [Object build
  rule](/home/sasha/linux-cve/scripts/Makefile.lib:270)
- **5.5 Record:** A search under `drivers/phy/apple` found only these
  two `@sw` and `@mux` entries. After their removal, kernel-doc emitted
  no diagnostics for the file.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. Both stale entries are present at lines 588–589. The
  struct declaration starts at line 592 and contains neither field.
  [Local source](/home/sasha/linux-cve/drivers/phy/apple/atc.c:588)
- **6.2 Record:** `git apply --check --verbose` passed against the
  checkout. I also applied the exact diff to a temporary copy of the
  local `HEAD` file and tested that copy.
- **6.3 Record:** Local file history, the current source, and the
  reproduced warnings establish that no equivalent correction has
  resolved this issue in the checkout.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** for this change. The affected source
  belongs to the Apple Type-C PHY driver, built under
  `CONFIG_PHY_APPLE_ATC`. [Driver configuration](/home/sasha/linux-
  cve/drivers/phy/apple/Kconfig:2)
- **7.2 Record:** The last 20 local `drivers/phy` commits show active
  development across several drivers. The narrower ATC file history
  contains seven commits, with just the unrelated PIPE handler change
  after the field removal.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is developers and build
  systems checking this driver’s documentation. The diagnostics can be
  reproduced without Apple hardware.
- **8.2 Record:** An ordinary user can trigger the warnings by running
  `scripts/kernel-doc -none drivers/phy/apple/atc.c`. Adding `-Werror`
  makes the check fail. Both outcomes were deterministic in the local
  tests.
- **8.3 Record:** **LOW severity.** The ordinary check succeeds with
  warnings. The strict check fails. The two invalid names each appeared
  twice in this tree’s checker output. No runtime failure is
  attributable to these comments.
- **8.4 Record:** The benefit is modest and verified: accurate
  documentation and a passing strict check. Regression risk is
  negligible because the patch deletes only the two descriptions
  confirmed to be invalid.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the local warning
  reproduction, independent build reports, subsystem review, clean
  application, and successful post-patch check. The limiting factor is
  severity. The historical error in the commit body is resolved by Git
  evidence. Human-user prevalence remains unknown and does not affect
  the decision.
- **9.2 Record:** The six requested criteria evaluate as follows.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Exact patch clears both
  diagnostics in the local before/after test. |
  | Fixes a real bug affecting users | PASS | Local reproduction and
  independent build reports establish a tooling defect. |
  | Serious crash, security, corruption, or deadlock | FAIL | The
  demonstrated failure is confined to strict documentation checking. |
  | Small and contained | PASS | Two comment lines in one file. |
  | No new feature or API | PASS | No declaration or executable
  statement changes. |
  | Applies to the local tree | PASS | Dry-run and application to a copy
  of the local source both succeeded. |

- **9.3 Record:** The requested **documentation-fix exception** applies.
  The independently reproduced strict-check failure provides a concrete
  benefit under the local stable rules. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** The demonstrated benefit and clean two-line fix
  justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile version, and exact
tag. Located the upstream commit through path-limited history on
`origin/master` and a mainline release tag after the local `master`
search returned no match. Read the full Git message and trailers. |
| 2 | Inspected the complete patch, numstat, and full struct
declaration. Confirmed one file, two deleted comments, and no function
changes. |
| 3 | Ran line-limited `git blame`, inspected the original declaration
and field-removal diff, checked ancestry against `HEAD` and release
tags, and searched file and author history. The removal is absent from
v7.1-rc4 and present in v7.1-rc5. |
| 4 | Ran `b4 dig` with the commit, revision, recipient, and mbox
options. Direct archive HTML access failed, and `dig -a` alone listed
only v1. `b4 mbox -c` recovered both revisions and five messages.
Compared their patch IDs, read the replies and recipients, and searched
the general and stable archives through `liblore`. Read both independent
build reports. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
check the members, probe locals, sibling annotations, parser, and Kbuild
invocation. |
| 6 | Compared the upstream preimage with local `HEAD`, examined
intervening file history, ran `git apply --check`, and applied the patch
to a temporary `HEAD` copy. A final `git diff --exit-code` confirmed the
driver in the checkout was untouched. |
| 7 | Read the driver Kconfig, Makefile, Apple and generic PHY
maintainer entries, and path-limited subsystem history. |
| 8 | Ran kernel-doc in ordinary and strict modes before and after the
patch. Ordinary mode went from four warning lines to zero, exiting 0
both times. Strict mode went from exit 3 to exit 0. Testing covered the
checker directly, without a full kernel build or hardware run. |
| 9 | Compared the measured results and complete diff with the local
stable rules and the requested documentation exception. No runtime
impact or unverified user count was used to justify the backport. |

**YES**

 drivers/phy/apple/atc.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/phy/apple/atc.c b/drivers/phy/apple/atc.c
index a3162f25e6cd6..f9f6f5b1da52d 100644
--- a/drivers/phy/apple/atc.c
+++ b/drivers/phy/apple/atc.c
@@ -585,8 +585,6 @@ struct atcphy_mode_configuration {
  * @phys.dp: DisplayPort PHY instance
  * @phy_provider: PHY provider instance
  * @rcdev: Reset controller device
- * @sw: Type-C switch instance
- * @mux: Type-C mux instance
  * @lock: Mutex for synchronizing register access across PHY, Type-C switch/mux and reset controller
  */
 struct apple_atcphy {
-- 
2.53.0

