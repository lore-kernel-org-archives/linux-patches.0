Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875372;
	b=te54EvgT+Mb/nqgH/pvbDZ04sAoFeRdWOKMEyLBo6c1txHZy5U5xzOCu/R4MAYD6Aw7t
	 rLFSqPTrKWzqLwHRLag8WAbTUfyVsfoxxN2ngRRoYZLyNZVzf1cMjrZrG/1RBD4WSocpH
	 FP4qQK084BN8bjY5+QAv/hyqlLJlK1Lt3150k4d4BfT36erv4m4ZjZ1tV7SSj6svdOMqk
	 Nn/4K8pxryVv9BzgVp6HOZuSCzpslbNKeDSxs3VBBjHUBRxhs2wJVC4CNcbsmH1RHwxNA
	 AbHeMjiaRzMqL7y8RrWNyp09EFBJkswc3f97Av42yDeEBGTJHihLXBB1yVSttMT+GYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=r+D1qlnfdb6jG26BijPWm3cuhXUXsye8NsauH9uNT7I=;
	b=onFSkJElK/3rMQlR33lLjVCHmJ9YpLRkqJwlt4FQj9hCfS2fxxrtM+3lX3CWBssCSUdj
	 apJspgLKMam7gTD2VrPaWxW+QeptXdf7OjtTCWJpDAktwZ9imIAuFzdkgxfs2Kl1NYbXd
	 3H3D/R9q1tHP/WackxgRzm3aXgH64+mlv/U7t0/QGib14RcizPjJYYismYePl1SKSYYSV
	 R3ErgVpieSJjKlJE+uy1QMMYpHWqjE+EL35MmEIkiG69sfqF4RhUt0SlTV8k/AlcbH3FW
	 wir+1e/s211KESHswrjaI/dPDA4OezS5jDy09dV1CZUvsY1qgAQRK2mTk2DUHcGbocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRCfFpEa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F05608DAA3;
	Mon, 21 Dec 2026 17:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRCfFpEa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CF71F00AEB;
	Mon, 21 Dec 2026 17:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875372;
	bh=r+D1qlnfdb6jG26BijPWm3cuhXUXsye8NsauH9uNT7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HRCfFpEahnu5MOP3qgclGaZusxZBPI5gjq8d+hFbZ1R/xmy54t+pICQ3f4DYxfb7i
	 JrKHDEWh5FzvFWjmP1+fKorVxPpDShTy9aE0m6lB9OH0r6j6/ViVuScBUANkAjcEVn
	 Sk1P1qg9AOFij7pgqVgCrCiW5T1dn79rLfUiILwuMp9uoSnnDHyt4+MhfVZETe+OEV
	 Le9MGyg0hcdvVP59Fe1MK3ONrFm33MjZONixzgcBr5/4qqiYfOSIrSQGkpsa5QEm7L
	 xUN1X3zXTElSak8PukeHSyyBNVXcA1rsI6Blo7whKzSxsM/aimoSOb9NYa2c7jqE/+
	 nHTlMEnCcYJig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kishon@kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] phy: core: Add missing kerneldoc colon in two locations
Date: Mon, 21 Dec 2026 12:08:20 -0500
Message-ID: <20261221171316.1184659-1185-sashal@kernel.org>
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

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

[ Upstream commit fcce260fa4ba624dced020789d0a9a0cc1670062 ]

Correct missing colon after Return in kernel doc.

Suggested-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20260918-b4-linux-next-25-03-13-dtsi-x1e80100-camss-v20-4-dc244e124e71@linaro.org
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `d1e85ed92b55` to the checked-out **Linux v7.3.6** tree. Its
kernel-doc parser currently files three PHY return-value descriptions
under **Description** and warns that each function lacks return
documentation. I applied the candidate to a copy of the local source and
verified that all three descriptions move under **Return** and all three
warnings disappear. The patch applies cleanly and changes only comments.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `phy: core`, the verb is “Add,” and
  the intent is to supply missing kernel-doc colons. The subject says
  two locations. The diff changes three.
- **1.2 Record:** The complete trailers are `Suggested-by` Manivannan
  Sadhasivam `<manivannan.sadhasivam@oss.qualcomm.com>`, `Signed-off-by`
  Bryan O'Donoghue `<bryan.odonoghue@linaro.org>`, `Reviewed-by`
  Manivannan Sadhasivam `<manivannan.sadhasivam@oss.qualcomm.com>`,
  `Reviewed-by` Neil Armstrong `<neil.armstrong@linaro.org>`, `Link` to
  the original submission, and `Signed-off-by` Vinod Koul
  `<vkoul@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Acked-by`, or `Cc` trailers. [Original
  submission](https://patch.msgid.link/20260918-b4-linux-
  next-25-03-13-dtsi-x1e80100-camss-v20-4-dc244e124e71@linaro.org)
- **1.3 Record:** The body identifies the missing colon. It gives no
  affected version, diagnostic, crash, or reproduction procedure. The
  rendering and warning results above come from testing this checkout.
- **1.4 Record:** This is an explicit documentation fix. Inspection of
  every changed line found no hidden change to PHY lookup, locking, or
  reference counting.

## Phase 2 — Diff

- **2.1 Record:** One file, `drivers/phy/phy-core.c`, changes by
  `+3/−3`. Each replacement inserts one colon in a kernel-doc comment.
  No function body changes.
- **2.2 Record:** Hunk 1 marks the phandle lookup result for
  `_of_phy_get()`. Hunk 2 marks the return and release information for
  `of_phy_get()`. Hunk 3 does the same for `phy_get()`. In each case the
  local parser moves the existing paragraph from **Description** to
  **Return**. [First comment](/home/sasha/linux-cve/drivers/phy/phy-
  core.c:614) · [Second comment](/home/sasha/linux-cve/drivers/phy/phy-
  core.c:668) · [Third comment](/home/sasha/linux-cve/drivers/phy/phy-
  core.c:784)
- **2.3 Record:** The defect is machine-readable markup. The local
  kernel-doc guide accepts both `Return` and `Returns` as section names.
  The colon makes the parser recognize the heading. [Kernel-doc return-
  value syntax](/home/sasha/linux-cve/Documentation/doc-guide/kernel-
  doc.rst:145)
- **2.4 Record:** The change is minimal and its intended effect is
  directly tested. It preserves the return descriptions, function
  signatures, and executable code.

## Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diffs trace the
  `_of_phy_get()` and `phy_get()` wording to `ff764963479a1` in v3.13.
  The former was originally named `of_phy_get()`. The comment for
  today’s exported `of_phy_get()` came with `0b3f3b2c777a2` in v3.15.
  Both commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. The origins above were
  verified independently.
- **3.3 Record:** Local history includes `8a9f16b5237eb`, a race fix in
  the lookup path, and `4c75fe2a5ec40`, which corrected the release-
  function name in the `of_phy_get()` comment. Both left the missing
  colon in place.
- **3.4 Record:** Bryan O'Donoghue is a PHY contributor. His path-scoped
  history includes the lookup race fix and two Qualcomm USB PHY
  dependency fixes. `MAINTAINERS` lists Vinod Koul as generic PHY
  maintainer and both patch reviewers as designated reviewers. [Generic
  PHY maintainers](/home/sasha/linux-cve/MAINTAINERS:10996)
- **3.5 Record:** Two new lookup helpers precede the candidate in
  upstream file history. Neither is a prerequisite. The candidate
  applies and produces the intended result against local `HEAD` by
  itself.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to v20, patch 4 of
  6. The cover letter says v20 added this separate correction after
  Manivannan flagged the markup. Neil and Manivannan reviewed it. The
  automated review flagged the subject’s two-versus-three count. I found
  no objection to the edits, stable nomination, or later revision of
  this patch in the retrieved results. [Cover
  letter](https://lore.kernel.org/r/20260918-b4-linux-
  next-25-03-13-dtsi-x1e80100-camss-v20-0-dc244e124e71@linaro.org) ·
  [Count discrepancy](https://lore.kernel.org/r/20260918140801.A5C1D1F00
  0FF@smtp.kernel.org)
- **4.2 Record:** `b4 dig -w` confirms that Vinod Koul, both designated
  reviewers, and `linux-phy` received the submission. The thread
  contains both reviewers’ endorsements. [Neil’s review](https://lore.ke
  rnel.org/r/e93ea498-d71a-4b1d-8064-42cc465afe57@linaro.org) ·
  [Manivannan’s review](https://lore.kernel.org/r/qjmvybdgxf7vpxhiqogzgw
  gaiz3klheil33lxohgrlbjaexm74@wvjxm6clvmfe)
- **4.3 Record:** The commit link leads to the patch submission. It
  contains no separate end-user bug report or affected-user count.
- **4.4 Record:** Patch 1 addressed a race, patches 2–3 added PHY lookup
  helpers, and patches 5–6 changed Qualcomm CAMSS. The cover letter
  names a series-level dependency. The clean standalone application and
  parser test establish that patch 4 needs none of those changes.
  [Series cover letter](https://lore.kernel.org/r/20260918-b4-linux-
  next-25-03-13-dtsi-x1e80100-camss-v20-0-dc244e124e71@linaro.org)
- **4.5 Record:** Targeted stable-archive searches by subject terms and
  commit ID found no relevant discussion. This result carries no weight
  in the verdict.

## Phase 5 — Code semantics

- **5.1 Record:** The documented functions are `_of_phy_get()`,
  `of_phy_get()`, and `phy_get()`. All executable statements are
  identical across the patch.
- **5.2 Record:** Direct C callers of `_of_phy_get()` are
  `of_phy_get()`, `phy_get()`, and `devm_of_phy_get_by_index()`. Callers
  of `of_phy_get()` are `devm_of_phy_get()`, `dpaa2_mac_connect()`, and
  `ocelot_port_configure_serdes()`. Callers of `phy_get()` are
  `devm_phy_get()` and the Renesas R-Car Gen 2 and RZ/A2 USB hardware-
  init functions.
- **5.3 Record:** `_of_phy_get()` parses the phandle, looks up the
  provider, and invokes `of_xlate`. The public getters acquire module
  and device references. `phy_get()` also handles lookup by name and
  calls `device_link_add()`. The patch touches only the comments above
  these operations. [Local PHY lookup implementation](/home/sasha/linux-
  cve/drivers/phy/phy-core.c:620)
- **5.4 Record:** One verified runtime chain is `usbhs_probe()` →
  `hardware_init` → `usbhs_rza2_hardware_init()` → `phy_get()` →
  `_of_phy_get()` for a device-tree device. The documentation symptom is
  independently reproducible by running kernel-doc on the source,
  without hardware or a kernel syscall trigger. [USB
  probe](/home/sasha/linux-cve/drivers/usb/renesas_usbhs/common.c:754) ·
  [RZ/A2 callback](/home/sasha/linux-
  cve/drivers/usb/renesas_usbhs/rza2.c:15)
- **5.5 Record:** `phy_notify_connect()` already uses `Returns:` in the
  same file. The three candidate lines were the only comment lines there
  beginning with the exact phrase `Returns the phy`. [Sibling
  example](/home/sasha/linux-cve/drivers/phy/phy-core.c:479)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports `v7.3.6` at
  `1a0388846138`. The Makefile independently reports `7.3.6`. All three
  original lines are present at 614, 668, and 784. [Local
  version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --verbose` accepted all three
  hunks, with line offsets of −32, −16, and −16. Applying the actual Git
  patch to a temporary copy of the `HEAD` file also succeeded without
  edits.
- **6.3 Record:** The earlier documentation fix corrected `phy_put()` to
  `of_phy_put()`. Direct inspection and the before-patch parser output
  confirm that this tree still has all three markup defects.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** generic PHY driver framework.
  `CONFIG_GENERIC_PHY` controls the `phy-core.o` build. The
  documentation check can also run directly on the source. [PHY
  Makefile](/home/sasha/linux-cve/drivers/phy/Makefile:8)
- **7.2 Record:** The latest 20 path-scoped commits show active PHY
  development, including Rockchip module-reload handling, Qualcomm PCIe
  PHY checks, and Kconfig fixes. Blame dates these specific comments
  independently of that activity.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected users are developers generating or
  checking PHY API documentation. The original output already contained
  the return text, but placed it under the wrong heading.
- **8.2 Record:** Running kernel-doc on this file reproduces the
  rendering issue. Enabling `-Wreturn` exposes the diagnostics. The
  check needs only source access. Kbuild also passes `-Wall` to kernel-
  doc when extra warning level 2 is requested. [Kbuild documentation
  check](/home/sasha/linux-cve/scripts/Makefile.build:170)
- **8.3 Record:** **LOW severity.** The verified failure is three
  missing-return diagnostics and three misclassified paragraphs. Default
  kernel-doc exited successfully before and after.
- **8.4 Record:** **Modest benefit, negligible runtime regression
  risk.** The backport improves the generated reference and removes
  three reproducible diagnostics with three punctuation edits.

## Phase 9 — Decision

- **9.1 Record:** Evidence for inclusion is the measured parser
  improvement, two designated reviewers’ endorsements, longstanding
  local applicability, clean application, and comment-only scope. The
  limiting factors are low severity and the fact that readers could
  already see the return text. The number of affected readers is
  unverified.
- **9.2 Record:** The six requested criteria evaluate as follows.

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local before-and-after tests
confirm the intended headings and diagnostics. |
| Fixes a real user-facing defect | PASS | Generated API reference
output misclassifies all three return descriptions. |
| Fixes an important failure | FAIL | The demonstrated impact is limited
to documentation and warnings. |
| Small and contained | PASS | Three colons in one file. |
| No new feature or API | PASS | Only comment text changes. |
| Applies to this tree | PASS | The unmodified patch applied to the
v7.3.6 source. |

- **9.3 Record:** The requested **documentation-fix exception** applies.
  The local stable rules exclude trivial edits *without user benefit*.
  Corrected output and removed diagnostics establish a concrete benefit
  here. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** The documentation benefit and clean, standalone
  application justify inclusion in this checkout.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and Makefile
version. A file-scoped subject search missed on `master` and found
`d1e85ed92b55` on `origin/master`. `git show` verified the body, author,
trailers, and link. |
| 2 | Inspected the commit stat and every hunk. Compared the three edits
with the return-section syntax in the local kernel-doc guide. |
| 3 | Ran line-limited blame, inspected both introducing diffs, and used
`merge-base --is-ancestor` against adjacent release tags and `HEAD`.
Checked the last 20 file commits, author history under `drivers/phy/`,
function-related history, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read the
original patch, cover letter, and replies from the retrieved mailbox.
`b4 -a` warned of duplicate indices in older series, so the patch’s
introduction in v20 was verified from the cover letter. Direct web
fetches failed. `b4` and `lei` supplied the archive evidence. A broad
stable search returned unrelated results, and the targeted searches
returned no matches. |
| 5 | Semcode was unavailable. Used `git grep` for direct C callers,
inspected all three local function bodies and the Renesas callback
wiring, and searched nearby comments for both return-heading forms. |
| 6 | Compared the working file with `HEAD`, dry-ran the Git patch, and
applied it to a temporary copy. Checked relevant file history and the
earlier release-function documentation fix. The working-tree source
remained unmodified. |
| 7 | Checked the PHY Makefile, maintainer entry, and latest 20 commits
under `drivers/phy/`. |
| 8 | Compared generated reStructuredText and ran default, `-Wreturn
-Werror`, and `-Wall` checks. With the three symbols selected for
rendering, whole-file strict diagnostics fell from **14 to 11**. The
same 11 unrelated warnings kept that command at exit 3. A strict test
isolated to the three affected comments changed from **exit 3 to exit
0**. The Kbuild-style `-Wall` check also lost exactly those three
distinct diagnostics. A shell quoting error in an auxiliary search was
corrected and the Kbuild rule verified directly. |
| 9 | Compared the measured results against the local stable rules and
the requested documentation exception. No full kernel or Sphinx build
was run. The verdict relies on the exact affected parser output and
clean applicability. |

**YES**

 drivers/phy/phy-core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 89addd732bff3..971005eda90d2 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -611,7 +611,7 @@ EXPORT_SYMBOL_GPL(phy_validate);
  * @np: device_node for which to get the phy
  * @index: the index of the phy
  *
- * Returns the phy associated with the given phandle value,
+ * Returns: the phy associated with the given phandle value,
  * after getting a refcount to it or -ENODEV if there is no such phy or
  * -EPROBE_DEFER if there is a phandle to the phy, but the device is
  * not yet loaded. This function uses of_xlate call back function provided
@@ -665,7 +665,7 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns the phy driver, after getting a refcount to it; or
+ * Returns: the phy driver, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
@@ -781,7 +781,7 @@ EXPORT_SYMBOL_GPL(of_phy_simple_xlate);
  * @string: the phy name as given in the dt data or the name of the controller
  * port for non-dt case
  *
- * Returns the phy driver, after getting a refcount to it; or
+ * Returns: the phy driver, after getting a refcount to it; or
  * -ENODEV if there is no such phy.  The caller is responsible for
  * calling phy_put() to release that count.
  */
-- 
2.53.0

