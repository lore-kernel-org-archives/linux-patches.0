Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875249;
	b=lSNcXc9k/NTs+N8tahdNqtNJP/NsMuMvQfxW4KFWgP7ZbSzUHp3pfx1dM8rJxTqZB8m/
	 3H7Em13kIXsySisHPLn5VxjRGeINceujsdoUqpS0hggaXSA1kwlKv+8BTp634uPAHxI0s
	 6aTErKhQhute9VMbKPsVtHKbviTvQHDXzRPZSsWZ2xPXaeyRoCeScL9Cb0h4ft26z8w4j
	 yaJ2U3xuWiuUZpIWFXS0K4cafeUV+X+jcijcTsbxBiXei8qc0zjbKzxT/YzkItdGSi8Mc
	 ziFLb4A0z25uS+AMs6/axZOTg77Ifxfygo8gXZlvnAyM1OsloYh4DqzTKnvLcSz3k3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gGr9ogGn9e5QKtH8HcrwX4XTMLD84+fqTXbaeQ92EZU=;
	b=icvgq+IbVY+m13dRHdqCzmHTj9/hPBjx2/IQ9iEUjGRzT+vzmyShMIHgJO4ddfDrmM6e
	 9+GTI3yGnw2HSetcYoT3lGxjlINcQ1ZDeqqosRa4vJ6RSr5JJmjr6wbYP9Amng/OGRRdv
	 DyEs8h01uXk329Uq3q6dI9l/JZTVnKrL9aUfA6Stea25+duklrrwFQnbI4FnqkzSBc3dI
	 DA6J6x9RkpEnIh51UuxK9JfNIijD2/jlMMb4w56iIMTbfWetHE5KeuJ0jd7ehUICuzIAC
	 wWENBzSsq/s7UcgbJvNs4nCwpYNDYuuAx/xdBe4uOJU7xCWRLqtRNNJV7JqGJ4Fdbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH+HL9Hy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692B261949CF;
	Mon, 21 Dec 2026 17:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH+HL9Hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EF31F008B5;
	Mon, 21 Dec 2026 17:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875249;
	bh=gGr9ogGn9e5QKtH8HcrwX4XTMLD84+fqTXbaeQ92EZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DH+HL9HyWnKAJ+HYEDmy6UhbeY2q5B/u31klCgRQjrHaIOKhTSawf7Eg55/7cc8iY
	 Z0uEq00ZpF0qIUPy5mmsU8APCdvDiUOeApoaBsJwCbgG0Uf/3gLcuRV4leoHLiGAIP
	 QFKXXVm+C/nsDasVSEOlDH5tX2zgb7OGfXNRwN1Diklv3M4gEtn3nfk47omP578e2E
	 T998LgzPPWAFrYZEZLncOXNLMbx+65g7pugppAKP+ZSftiZLWMdgN6HIXM8IKjirc0
	 fFO+yQkh+zAFJvWdvSDsRV6ZGStdwrtfGEydi28q5tp53NVSXO1jRd4L0PsfVBIIVA
	 vwTgfgNPdbqMg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Brian Masney <bmasney@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	afaerber@suse.de,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] clk: actions: owl-pll: cast delay to unsigned long for udelay()
Date: Mon, 21 Dec 2026 12:07:14 -0500
Message-ID: <20261221171316.1184659-1119-sashal@kernel.org>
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

[ Upstream commit e9e54518246f84aa07a12930a9f3d6f5b060eca2 ]

The 'delay' field in struct owl_pll_hw is u8, but udelay() internally
compares its argument against MAX_UDELAY_MS * 1000 (2000). Since a u8
can never exceed 255, the compiler warns of a tautological comparison
that is always false:

  drivers/clk/actions/owl-pll.c:189:2: error: result of comparison of
  constant 2000 with expression of type 'u8' is always false

Cast the delay value to unsigned long to widen the type and silence the
W=1 warning without changing behavior.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e9e54518246f8` to the checked-out **Linux v7.3.6** tree. I
reproduced the build failure with Clang 21.1.8 and the ARM
`multi_v7_defconfig`. The unmodified `owl-pll.o` built with default
warnings, warned with `W=1`, and failed with `W=1e`. Applying the one-
line cast made both strict builds pass. The patch applies cleanly and
preserves the delay value passed to the hardware callback.

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | **Record:** `clk: actions: owl-pll` is the subsystem prefix. The
verb is **cast**. The stated intent is to widen the delay argument at
the `udelay()` call site. |
| 1.2 | **Record:** The complete trailers are `Assisted-by: LLM`,
`Signed-off-by: Rosen Penev <rosenp@gmail.com>`, and `Signed-off-by:
Brian Masney <bmasney@redhat.com>`. There are no reporter, tester,
reviewer, acknowledgement, link, `Fixes:`, or stable trailers. |
| 1.3 | **Record:** The author reports a compiler diagnostic at `owl-
pll.c:189`. The ARM macro compares its argument against 2000, while the
driver supplies a `u8` whose maximum is 255. The message identifies
`W=1` and gives the diagnostic. It names no affected kernel version or
runtime symptom. |
| 1.4 | **Record:** This is an explicit build fix. Its practical
consequence is that enabling warnings as errors prevents the driver
object from building. |

### Phase 2 — Diff and correctness

| Step | Record |
|---|---|
| 2.1 | **Record:** One file, one hunk, `+1/−1`, entirely within
`owl_pll_set_rate()`. [Changed call site](/home/sasha/linux-
cve/drivers/clk/actions/owl-pll.c:189) |
| 2.2 | **Record:** On the normal programmable-PLL path, the driver
writes the rate register and then waits. The patch changes
`udelay(pll_hw->delay)` to `udelay((unsigned long)pll_hw->delay)`.
Fixed-frequency PLLs take an earlier return. |
| 2.3 | **Record:** The diagnostic comes from the comparison inside the
constant-argument arm of the `udelay()` macro. Clang diagnoses that
expression even though the variable-delay path is used here. The cast
retains every possible `u8` value and removes the narrow-type
diagnostic. [ARM macro](/home/sasha/linux-
cve/arch/arm/include/asm/delay.h:82) · [Field
declaration](/home/sasha/linux-cve/drivers/clk/actions/owl-pll.h:32) |
| 2.4 | **Record:** The fix is confined to the argument. Disassembly
under identical `W=1` flags showed different register allocation and
instruction ordering, but both objects load the same unsigned byte, pass
it in `r0`, and call the same `arm_delay_ops.udelay` function after
`regmap_write()`. |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | **Record:** Blame attributes both the `u8 delay` field and its
use here to `9831289f6f629` (“clk: actions: Add configurable PLL
delay”). It replaced a fixed wait to support different S500 PLL delays.
It first appeared in the v5.1 cycle and is an ancestor of local `HEAD`.
This dates the source pattern, not the first compiler diagnostic. |
| 3.2 | **Record:** There is no `Fixes:` target. I inspected the
introducing commit identified by blame instead. |
| 3.3 | **Record:** The two later local changes to this file were
`bab79506fd16d` (redundant assignment) and `234b3015358e4` (rate
determination). The local file still matches the candidate’s parent blob
exactly. |
| 3.4 | **Record:** Rosen Penev has other clock-driver build changes,
including DaVinci `COMPILE_TEST` support and Nuvoton build coverage. The
Actions-specific author search found only this patch. Brian Masney, the
committer and second signatory, is listed as a common-clock maintainer.
|
| 3.5 | **Record:** No prerequisite was identified. The cast uses an
existing C type, the underlying delay callback already accepts `unsigned
long`, and the patch builds standalone. |

### Phase 4 — Mailing-list evidence

| Step | Record |
|---|---|
| 4.1 | **Record:** `b4 dig` matched the patch by patch ID. Brian Masney
asked for a subject typo correction, clarification that the warning
appears with `W=1`, and an updated assistance trailer. V2 addressed
those points with the same code change. It was the latest revision
found. The retrieved discussion contained no technical objection or
stable nomination. [V1
review](https://lore.kernel.org/all/aqSWlPP4YfAi15rE@redhat.com/) · [V2
submission](https://lore.kernel.org/all/20260912000527.231245-1-
rosenp@gmail.com/) |
| 4.2 | **Record:** `b4 dig -w` confirmed the clock maintainers Stephen
Boyd, Brian Masney, and Jerome Brunet, the Actions maintainers Andreas
Färber and Manivannan Sadhasivam, and the clock, ARM, Actions, and
kernel mailing lists were included. Masney replied. The recipient list
establishes no review by the other recipients. |
| 4.3 | **Record:** The author supplied the compiler diagnostic. The
archive search found the submissions and review, with no separate bug
report or affected-user count. |
| 4.4 | **Record:** V2 was a single patch. The author-and-subject search
returned V1 and V2, and the maintainer’s reply identified it as `1/1`.
[Maintainer reply](https://lore.kernel.org/all/178965838714.360090.14541
070378650623903.b4-ty@b4/) |
| 4.5 | **Record:** A stable-list search for `owl-pll` and `delay`
returned no matches. The verdict rests on the local build result. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | **Record:** `owl_pll_set_rate()` is the only modified function.
|
| 5.2 | **Record:** Its sole direct reference is the `.set_rate` entry
in `owl_pll_ops`. The Owl PLL declaration macros attach those operations
to clocks. The common clock framework dispatches through
`core->ops->set_rate`. [Operations table](/home/sasha/linux-
cve/drivers/clk/actions/owl-pll.c:194) · [Framework
dispatch](/home/sasha/linux-cve/drivers/clk/clk.c:2507) |
| 5.3 | **Record:** The callback obtains the PLL setting from
`_get_pll_table()` or `owl_pll_calculate_mul()`, updates the register
through `regmap_read()` and `regmap_write()`, then calls `udelay()`. |
| 5.4 | **Record:** A runtime rate request can follow `clk_set_rate()` →
`clk_core_set_rate_nolock()` → `clk_change_rate()` → the Owl callback.
The build failure occurs while compiling the function and requires
neither hardware nor a userspace clock request. |
| 5.5 | **Record:** The only other `udelay()` in `drivers/clk/actions/`
is `udelay(1)` in the reset driver. The similar Palmas and MMP clock-
driver calls use `int` and `unsigned int` delay fields, respectively. |

### Phase 6 — Applicability to the checkout

| Step | Record |
|---|---|
| 6.1 | **Record:** `git describe --exact-match HEAD` returned `v7.3.6`,
at `1a0388846138`. The uncast call is present at line 189, and the local
32-bit ARM header defines `MAX_UDELAY_MS` as 2. |
| 6.2 | **Record:** `git apply --check --verbose` passed. The checkout,
`HEAD`, and candidate parent all have the same driver blob,
`869690b79cc16`. No backport adjustment is needed. |
| 6.3 | **Record:** Path-limited history found the configurable-delay
introduction. The reproduced diagnostic confirms that no equivalent fix
is effective in this checkout. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 | **Record:** **PERIPHERAL**, in the requested classification. The
affected file implements the Actions Semiconductor Owl PLL provider.
`CONFIG_CLK_ACTIONS` includes `owl-pll.o` and depends on `ARCH_ACTIONS`
or `COMPILE_TEST`. [Driver Kconfig](/home/sasha/linux-
cve/drivers/clk/actions/Kconfig:2) · [Object
selection](/home/sasha/linux-cve/drivers/clk/actions/Makefile:3) |
| 7.2 | **Record:** Local Actions clock history shows ongoing but
intermittent maintenance, including rate-callback conversions in January
2026. Blame shows the delay expression itself has persisted since 2019.
|

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | **Record:** The verified affected population is builders
compiling the Actions clock driver for 32-bit ARM with Clang and extra
warnings. The tested `multi_v7_defconfig` enables `ARCH_ACTIONS`,
`CLK_ACTIONS`, and `CLK_OWL_S500`. |
| 8.2 | **Record:** With Clang 21.1.8, compiling the object was
sufficient. Default flags produced no diagnostic, `W=1` produced the
warning, and `W=1e` made it fatal. Kbuild also enables `-Werror` through
`CONFIG_WERROR`. There is no runtime trigger for this failure. [Warning
selection](/home/sasha/linux-cve/scripts/Makefile.warn:113) · [Warnings-
as-errors selection](/home/sasha/linux-cve/scripts/Makefile.warn:201) |
| 8.3 | **Record:** **MEDIUM** severity. A strict build stops before
producing the object. No runtime failure was reported in the patch
discussion. |
| 8.4 | **Record:** The benefit is concrete for strict ARM builds.
Regression risk is very low because the cast preserves the delay value,
as confirmed in the generated code, and leaves the driver interface
intact. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the reproduced build
error, successful patched build, exact preimage match, and value-
preserving one-line change. The limiting factor is that default-warning
builds already succeed. Hardware execution and the number of affected
builders remain unverified. Neither is needed to establish the compiler
failure.

**9.2 Record:** The local stable rules explicitly include build errors.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Value-preserving cast,
successful strict ARM object build, disassembly checked. |
| Fixes a real user-affecting bug | PASS | The original object build
exits with an error under `W=1e`. |
| Important issue | PASS | Reproducible build blocker in a supported ARM
configuration. |
| Small and contained | PASS | One changed line in one driver callback.
|
| No new feature or API | PASS | Only the type of the delay argument
expression changes. |
| Applies to this tree | PASS | Exact parent blob, clean apply check,
successful patched build. |

**9.3 Record:** The applicable exception is a **build fix**.

**9.4 Record:** The verified strict-build failure and very low
regression risk justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate with a path-limited subject search. `git
show -s --format=fuller` verified the subject, body, authorship, and
complete trailers. |
| 2 | `git show --numstat -p` established the single-line change. Read
the local function, field declaration, and ARM macro. Compared both
compilations with `llvm-objdump -dr` to verify the delay argument and
call. |
| 3 | Ran line-limited blame, inspected `9831289f6f629`, and checked
ancestry against `v5.0`, `v5.1-rc1`, `v5.1`, and `HEAD`. Ran path-
limited file, author, and function-name history searches and checked
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Direct web fetches failed, so I
retrieved both complete threads with `lei q --no-save` and searched the
public and stable archives. The retrieved messages verified revisions,
recipients, review feedback, and single-patch scope. |
| 5 | Semcode was unavailable. `git grep` and source reads traced the
operations table, S500 clock registration, framework dispatch, callees,
and neighboring delay calls. |
| 6 | Checked the exact release tag, Makefile version, driver blob IDs,
working-tree contents, related history, and forward patch applicability.
|
| 7 | Read the Actions Kconfig, Makefile, and maintainer entries.
Inspected the latest 20 local commits under `drivers/clk/actions/`. |
| 8 | Built only `drivers/clk/actions/owl-pll.o` from isolated v7.3.6
sources. Initial scratch setup omitted several Kbuild inputs. After
restoring them from `HEAD`, the default, `W=1`, and `W=1e` checks
completed. The original strict build exited 2 at line 189. Patched `W=1`
and `W=1e` builds exited 0 without diagnostics. |
| 9 | Checked the local stable rules and mainline ancestry. Removed the
scratch directory and verified the checkout’s driver still matched
`HEAD`. No full kernel link or hardware test was performed. |

**YES**

 drivers/clk/actions/owl-pll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/actions/owl-pll.c b/drivers/clk/actions/owl-pll.c
index 869690b79cc16..5e30ce35f2f5e 100644
--- a/drivers/clk/actions/owl-pll.c
+++ b/drivers/clk/actions/owl-pll.c
@@ -186,7 +186,7 @@ static int owl_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	regmap_write(common->regmap, pll_hw->reg, reg);
 
-	udelay(pll_hw->delay);
+	udelay((unsigned long)pll_hw->delay);
 
 	return 0;
 }
-- 
2.53.0

