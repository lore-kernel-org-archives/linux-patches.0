Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875405;
	b=4anyLKT4FkW5RK639TeiYBhMm8HsPTKawAPxucLucUz3BL/QdLu5syPzeHXjHMQlqHqQ
	 ZGVh9messdd4Dw7es+MxkBQQ/r3HzPuD5QXg7dlax5dpLDkho3VXr7uwWIKDMryHnPvYv
	 qyfbyA56/p/e54L6ePLl7t0Ju5J2hixb093xxrUzaadoSvLqgNCvKl02XqJ47V5I2TD2m
	 i6vo50ROFeq96J7dxU2IKOeL+1EdwzI4d7O+FD7pBqHSXU4oQ07bzSvg8AdQwA0UZZZAD
	 yfvkSUinqDk5GW0u27Swg11VUXt6WDa51BHtAf64Sea0/ZbCc95cfk5H0ELH3GRZTQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NEjtNPbmgLv/kBXuwqd3sCFG5qae18PcaP8tIUMwyWw=;
	b=xQP8qispb9t5/taD5syg3SjXoEXx3rrTx98ArM4fo30AefoVBqZITPoeDeZgpJTZOaaY
	 sEdbO/LJ9KkT5rIOnAMG49TRWwO9vB0IrtIvBwq1koGQZosTYYiC5JodZY9tGXtTKHliL
	 RQWvFVx9Yt1Tbzoefne6NQi/aXf33rr3b62WR4Mdc/IRL/xXmdsYVCcttWdGGc/e+h8wp
	 wKbcaW6yDCmu5+IRTkNVVB1WrAsaLVAu335lBqp4yl5SkBZ2dD5ZkEsxPzPiqwNSzsnSQ
	 wW8vWZT2Nw8p3oHDdWP8PSN+NMWwObIPRaCSGq244GFDZAomJuJX+mOIpBKGgRVPk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inOLk45n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A48A608EA8B;
	Mon, 21 Dec 2026 17:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inOLk45n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2371F000DA;
	Mon, 21 Dec 2026 17:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875405;
	bh=NEjtNPbmgLv/kBXuwqd3sCFG5qae18PcaP8tIUMwyWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=inOLk45nSsiQu7FTbQida6q/mGo7+ldStYJ4etrQg1GCIVaKs426QMEpaGY0/HmVX
	 a4Ihf9JObhY7jhh8+4Nkd1YJOzeUqSiuSLcyemNU9g7K+3KaDOX8AmjVxRCPNQXql9
	 o0Roiavp3Wmr0MXIpfEkNY0Akl8DDGkdtBRiEp1+iPuiO4C7nXPpO2ozBoGUwnDJey
	 sqN2L1ubzB3n6U8aBWs14jtFVK8BKDRewxwalyqayPhwdstfG07vFzDBjrgmPVxgvk
	 RNO0wB24UobbnrgdYCiJi455gbRJGjVnpw2DfrU+YI8GhhlB7FoEv1X9uuA1G4/3Xv
	 v2KHYb1KF6p1w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peijie Shao <shaopeijie@gmail.com>,
	Brian Masney <bmasney@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	michal.simek@xilinx.com,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] clk: clocking-wizard: Fix overflow in clockout0 divisor calculation
Date: Mon, 21 Dec 2026 12:08:37 -0500
Message-ID: <20261221171316.1184659-1202-sashal@kernel.org>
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

From: Peijie Shao <shaopeijie@gmail.com>

[ Upstream commit a1d0465f027d341c6855324a5c63e54780ce20f3 ]

On 32-bit platforms (e.g., Zynq 7000 series), parent_rate * 1000
may overflow, leading to incorrect divisor calculation.

The issue was first found on Zynq7020 with "parent_rate=1GHz"
and "xlnx,nr-outputs=2".

Cast parent_rate to u64 and use the ULL version of DIV_ROUND*
instead.

Signed-off-by: Peijie Shao <shaopeijie@gmail.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a1d0465f027d` to the checked-out `v7.3.6` tree
(`1a0388846138`).** The local driver still calculates the wrong output-0
divisor on 32-bit systems. With the reported 1 GHz parent and an
illustrative 100 MHz request, an ARM32 test produced register value
`0x2400`. The patched calculation produced `0x000a`, the required
divide-by-10 setting. The exact upstream patch applies cleanly. [Local
divider calculation](/home/sasha/linux-cve/drivers/clk/xilinx/clk-xlnx-
clock-wizard.c:884) · [Original hardware report](https://lore.kernel.org
/r/20260909131412.3051635-1-shaopeijie@gmail.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `clk: clocking-wizard`. Action `Fix`. The
  stated intent is to prevent overflow while calculating the output-0
  divisor.
- **1.2 Record:** The complete trailers are `Signed-off-by: Peijie Shao
  <shaopeijie@gmail.com>` and `Signed-off-by: Brian Masney
  <bmasney@redhat.com>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers.
- **1.3 Record:** The author reports finding an incorrect divisor on a
  Zynq7020 with a 1 GHz parent and `xlnx,nr-outputs=2`. The stated cause
  is overflow in `parent_rate * 1000` on 32-bit platforms. The report
  gives no kernel version, requested output frequency, measured output,
  or crash trace. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/09/09/1572)
- **1.4 Record:** This is an explicit hardware-programming bug fix. The
  subject, report, and changed expressions identify the same defect.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/clk/xilinx/clk-xlnx-clock-
  wizard.c`, with two lines added and two removed. One hunk changes one
  function, `clk_wzrd_dynamic_reconfig_f()`.
- **2.2 Record:** The first replacement widens `parent_rate` before
  multiplication for the floor division that supplies the integer field.
  The second widens it before multiplication for the nearest division
  that supplies the fractional field, and switches to
  `DIV_ROUND_CLOSEST_ULL`. This is the normal `.set_rate` path.
  [Driver](/home/sasha/linux-cve/drivers/clk/xilinx/clk-xlnx-clock-
  wizard.c:875)
- **2.3 Record:** The bug is unsigned arithmetic overflow. At 1 GHz, the
  scaled numerator should be `1,000,000,000,000`, but the 32-bit product
  is `3,567,587,328`. The existing floor helper assigns the expression
  to a 64-bit temporary **after** the multiplication. The old nearest
  helper also adds half the denominator at native width, creating
  another opportunity to wrap. [Floor and nearest
  helpers](/home/sasha/linux-cve/include/linux/math.h:51) · [Native-
  width rounding](/home/sasha/linux-cve/include/uapi/linux/const.h:59)
- **2.4 Record:** Both casts occur before the operation that loses
  information. The existing register layout, MMIO sequence, and lock
  polling are preserved. The ULL helper requires a 32-bit divisor, which
  covers `unsigned long rate` on the affected platform. The existing
  floor calculation already uses that divisor convention. [Helper
  contract](/home/sasha/linux-cve/include/linux/math.h:93)

### Phase 3 — Git history

- **3.1 Record:** `git blame` and `git show` trace both narrow products
  to `91d695d71841`, which added fractional output support. It is absent
  from `v5.12`, present in `v5.13`, and an ancestor of local `HEAD`.
  Blame attributes today’s floor-division line to `dd5e7431ac54`, which
  changed the division helper while retaining the narrow product.
- **3.2 Record:** There is no `Fixes` target to follow. The introducing
  diff and ancestry checks independently establish the origin.
- **3.3 Record:** The closest related local fix is `4adf593c6fc5`, which
  corrected overflow in `clk_wzrd_determine_rate_all()`. It did not
  change the fractional output-0 setter. Recent clock-search and PLL
  changes also leave both expressions in local `HEAD`.
- **3.4 Record:** A path-limited author search through the candidate
  returned only this commit by Peijie Shao under `drivers/clk`. Brian
  Masney, the other signer, is a listed Common Clock Framework
  maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:6498)
- **3.5 Record:** No prerequisite was identified. The local tree already
  has the callback, `u64`, and both ULL helpers. Comparing the local
  driver with the candidate’s parent showed differences in clock-
  registration initialization and power-management declarations, outside
  the changed function.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. It
  found one revision, v1. The three-message thread contains the
  submission, an automated review, and Brian Masney’s upstream
  application reply. The automated review raised pre-existing questions
  about rate validation, an ignored `min_t()` result, and other
  multiplications. The thread contains no NAK, change request for these
  two lines, or stable nomination. [Patch thread](https://lore.kernel.or
  g/r/20260909131412.3051635-1-shaopeijie@gmail.com) · [Automated review
  ](https://lore.kernel.org/r/20260909133058.68F7F1F00A3D@smtp.kernel.or
  g) · [Maintainer reply](https://lore.kernel.org/r/179028254070.218801.
  10108489974991747895.b4-ty@b4)
- **4.2 Record:** `b4 dig -w` identified clock maintainers Stephen Boyd,
  Brian Masney, and Jerome Brunet, Zynq maintainer Michal Simek, the
  author, and the `linux-clk`, `linux-arm-kernel`, and `linux-kernel`
  lists. Masney replied. The archive supplies no independent hardware-
  test endorsement. [Posting headers](https://lists.openwall.net/linux-
  kernel/2026/09/09/1572)
- **4.3 Record:** The submission itself is the hardware report. Searches
  by board and output-count terms returned the same thread. One affected
  configuration is documented. The number of affected users is unknown.
- **4.4 Record:** The revision search found a standalone patch, and the
  maintainer identified it as `1/1`. No companion patch was identified.
- **4.5 Record:** No stable-specific discussion surfaced in the searches
  that returned results. Direct stable-archive queries returned HTTP 403
  or 404, so the wider stable-list history is **unverified** and carries
  no weight in the verdict.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `clk_wzrd_dynamic_reconfig_f()` is the only modified
  function.
- **5.2 Record:** Its sole driver reference is `.set_rate` in
  `clk_wzrd_clk_divider_ops_f`. Probe registers that table through
  `clk_wzrd_register_divf()` for output 0 on dynamically configured,
  multi-output, non-Versal devices. Single-output and Versal devices
  select other callbacks. [Ops table](/home/sasha/linux-
  cve/drivers/clk/xilinx/clk-xlnx-clock-wizard.c:923) · [Output
  selection](/home/sasha/linux-cve/drivers/clk/xilinx/clk-xlnx-clock-
  wizard.c:1245) · [Probe gate](/home/sasha/linux-
  cve/drivers/clk/xilinx/clk-xlnx-clock-wizard.c:1321)
- **5.3 Record:** The callback packs the integer and fractional fields,
  writes the divisor with `writel()`, clears the phase offset, polls the
  lock bit, initiates reconfiguration, and polls again. The wrong
  arithmetic therefore reaches the hardware register. [Register write
  and reconfiguration](/home/sasha/linux-cve/drivers/clk/xilinx/clk-
  xlnx-clock-wizard.c:892)
- **5.4 Record:** A verified route is a nonzero device-tree assigned
  rate → `__set_clk_rates()` → `clk_set_rate()` →
  `clk_core_set_rate_nolock()` → `clk_change_rate()` → the provider’s
  `.set_rate`. An ordinary kernel clock consumer can use the same API.
  Direct unprivileged userspace reachability was not established.
  [Assigned-rate handling](/home/sasha/linux-cve/drivers/clk/clk-
  conf.c:147) · [Clock-core dispatch](/home/sasha/linux-
  cve/drivers/clk/clk.c:2507)
- **5.5 Record:** The corresponding output-0 readback uses
  `mult_frac()`. The separate all-divider rate calculation also uses
  `mult_frac()` after `4adf593c6fc5`. Neither corrects what this setter
  writes. [Readback](/home/sasha/linux-cve/drivers/clk/xilinx/clk-xlnx-
  clock-wizard.c:872) · [All-divider calculation](/home/sasha/linux-
  cve/drivers/clk/xilinx/clk-xlnx-clock-wizard.c:802)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. Both buggy expressions are present at local lines 884
  and 887. Their history extends back to `v5.13`. [Local
  source](/home/sasha/linux-cve/drivers/clk/xilinx/clk-xlnx-clock-
  wizard.c:884)
- **6.2 Record:** The exact upstream diff passed `git apply --check
  --verbose` against this checkout. No backport adjustment is needed.
- **6.3 Record:** The file history and current function show no
  equivalent local fix. The similarly titled overflow fix changes a
  different callback.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in the requested classification. This
  is the Xilinx Clocking Wizard provider under `drivers/clk/xilinx`. The
  Kconfig option is `CONFIG_COMMON_CLK_XLNX_CLKWZRD`, with `OF` and
  `HAS_IOMEM` dependencies. [Kconfig](/home/sasha/linux-
  cve/drivers/clk/xilinx/Kconfig:20)
- **7.2 Record:** The last 20 path-limited subsystem commits show active
  maintenance, including 2026 work on PLL programming, divisor search,
  and arithmetic correctness.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of 32-bit,
  dynamically reconfigurable, multi-output, non-Versal Clocking Wizard
  instances that change output 0’s rate. The reported two-output
  Zynq7020 fits that path.
- **8.2 Record:** The multiplication wraps for parent rates above
  `4,294,967 Hz` on ARM32. The failure is deterministic for a given rate
  pair. The output must take the rate-change path. The report does not
  establish how frequently deployed systems request such changes.
- **8.3 Record:** **MEDIUM severity.** The verified failure is incorrect
  hardware clock programming. For a 1 GHz parent, the arithmetic test
  produced the following register words. The requested output rates are
  test inputs I chose. The author reported only the parent rate and
  output count.

  | Output request | Old ARM32 | Patched ARM32 | Required divisor |
  |---|---:|---:|---:|
  | 100 MHz | `0x2400` | `0x000a` | 10 |
  | 160 MHz | `0x1600` | `0xfa06` | 6.250 |

- **8.4 Record:** **High benefit for affected devices, low regression
  risk.** The change corrects both integer and fractional examples. All
  eight patched ARM32 cases matched an independent arithmetic reference.
  The old and new native 64-bit results agreed on the same eight cases.
  Physical output-frequency measurement remains unverified.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the board report,
  confirmed local reachability, reproduced incorrect register values,
  corrected ARM32 results, and clean applicability. The limits are
  narrow hardware scope and the absence of an independent on-board
  retest. The wider stable-list history and downstream effects of a
  wrong clock remain unverified.
- **9.2 Record:** The requested criteria, assessed against the
  checkout’s [stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8), are:

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Widening precedes
  multiplication. ARM32 and 64-bit arithmetic tests passed. |
  | Fixes a real user-affecting bug | PASS | Zynq7020 hardware report
  and reproduced incorrect divisor fields. |
  | Important issue | PASS | An affected clock provider programs the
  wrong divisor during a normal rate change. |
  | Small and contained | PASS | Two expressions in one driver callback.
  |
  | No new features or APIs | PASS | Uses existing math helpers and the
  existing clock interface. |
  | Applies to the local tree | PASS | Exact patch passed `git apply
  --check`. |

- **9.3 Record:** No exception is needed. This qualifies as a functional
  driver fix.
- **9.4 Record:** The demonstrated correction to hardware programming
  justifies the two-line backport to the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the working directory, Git root, `HEAD`, Makefile, and
`git describe`. Located the exact subject with driver-scoped history and
read the full commit and trailers. The matching project-memory directory
had no `memory/` subdirectory. Initial sandbox reads failed because
`/tmp` had exhausted its inodes. The checkout checks succeeded on retry.
|
| 2 | Inspected `git show --numstat --patch`, the complete local
callback, the register masks, the rounding macros, and `do_div()`.
Confirmed the expression widths, field packing, and two-line scope. |
| 3 | Ran line-limited blame, inspected `91d695d71841`, `dd5e7431ac54`,
and `4adf593c6fc5`, and checked ancestry against release tags and
`HEAD`. Read file- and author-scoped history, searched for the callback,
and compared the candidate’s parent with the local driver. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all three
archived messages. Queried the aggregate archive by subject, author, and
board. Checked recipients against `MAINTAINERS`. The direct web viewer
and stable-scoped archive queries failed; `b4` recovered the original
thread. Separate stable-list discussion remains unverified. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace registration, provider dispatch, device-tree assigned
rates, MMIO operations, and sibling calculations. |
| 6 | Checked the driver against `HEAD`, searched its local history for
related fixes, and dry-ran the exact candidate patch. The tracked driver
matched `HEAD` and the patch applied cleanly in the dry run. |
| 7 | Inspected Xilinx clock Kconfig, Makefile, device-tree binding,
maintainer entries, and the last 20 subsystem commits. |
| 8 | Compiled the old and patched arithmetic from the Git objects with
the checkout’s rounding definitions. Ran eight rate pairs under ARM32
QEMU and natively on x86-64, and checked the encoded fields against an
independent reference. An initial test-wrapper assembly error was
corrected before the successful runs. Testing covered arithmetic only.
No full kernel boot or physical board retest was performed. |
| 9 | Read the local stable rules, checked upstream ancestry, applied
all six requested criteria, and removed the temporary test and mailbox
files. |

**YES**

 drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
index edf8c0eaca27c..5abbc6b83b728 100644
--- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
+++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
@@ -881,10 +881,10 @@ static int clk_wzrd_dynamic_reconfig_f(struct clk_hw *hw, unsigned long rate,
 	struct clk_wzrd_divider *divider = to_clk_wzrd_divider(hw);
 	void __iomem *div_addr = divider->base + divider->offset;
 
-	rate_div = DIV_ROUND_DOWN_ULL(parent_rate * 1000, rate);
+	rate_div = DIV_ROUND_DOWN_ULL((u64)parent_rate * 1000, rate);
 	clockout0_div = rate_div / 1000;
 
-	pre = DIV_ROUND_CLOSEST((parent_rate * 1000), rate);
+	pre = DIV_ROUND_CLOSEST_ULL((u64)parent_rate * 1000, rate);
 	f = (u32)(pre - (clockout0_div * 1000));
 	f = f & WZRD_CLKOUT_FRAC_MASK;
 	f = f << WZRD_CLKOUT_DIVIDE_WIDTH;
-- 
2.53.0

