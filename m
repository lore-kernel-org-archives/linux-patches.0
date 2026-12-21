Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874626;
	b=nuQGaZaszUTh96qWciEs1PBaQhgIzSPHjuoYUqo2S/POlhK8CZiNvmBTg/aDfK7UlPxc
	 Yfil9XfLqQgPrdNpVUk1qkhatVB24Y4KpLvYRzGXetEBAh55LzSVqblzjVAckPfcCHhtK
	 MAdMEfitETSbDLAwaqclFTymnE9VKCy4g2bXxhgAVnxRZ6mrfULJKNgJyq4Om6aDbeYyq
	 3XtIuGDmF297thoOn+pauosAVNG8t+axhGnC2i0FTlclwCp8d4c3FhvkTxcUcFJSeNzC/
	 1XznCXgHYZ6LLMLqRlnkFPfVxYFX+uAQrKjmrYQ3lX7TV/+aDZq3uJKVH1MUny28PSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=9dZ9q1vfOxCcFYBX14un/+FcMVTjxzw5EbXTXIRqKFo=;
	b=ZqHVsw78Y8JCeVZcClUHd30V47EyMQdnPyt8qFOWplRMvwWBVCekAyanNDPkCjFVkQg5
	 KOZ26AinvK5PpfCqugaO+F2+wrrnlABxuVts8GY6WcqVEET2y+N4vRQXRkcvHo+FDjTuU
	 e0WR6I7K155GX8zHhF7R77N4ZCqiDVQHY9BvWGt2U9vmomdySzyIFLIMas06Pl8nqOIEu
	 l7rYnLD9SV5SiPqdmXIvoxJbzuWrpa8kRk4FhaXV9eYqr8M2c/POi30E2+ChD0oYrpW0G
	 YvrjOuQbeAYEkWvNVqi3xMrEYg/rfAaTLNno3KjXzQ/bcxjA1JQg1xzzHoYjlQ8ZRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWcwR2d9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A0A606F9DE;
	Mon, 21 Dec 2026 17:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWcwR2d9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908BE1F000DE;
	Mon, 21 Dec 2026 17:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874626;
	bh=9dZ9q1vfOxCcFYBX14un/+FcMVTjxzw5EbXTXIRqKFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YWcwR2d9dehx57rJYhmufXKhlfbX1GJVLBMIADYyn/HmHi7Th4Ys6W/6ajbldfvHC
	 h1tPrLyb3erWRkyLcuuQEccnKuyZQCOwRPLXCzaTND+GKaC5s0MslROP7zW/tUNYIT
	 P9/enK+8BQMMfUbofKzsLlDg5Y7B+z/CY1o9iVpakhRJe1k7PREaTkucyZJrdxDUcn
	 DxlfCPFGb4A0wfMQIiYyNefdilcLaS2xXkW+Ug4tFEf3JEU7bhFQ3kZ8DJDNRxYDVH
	 VHpIXHz17GKze337YQfVyHGr+PnG66aW37O15etrHnanrf/W18oP2KQLA2DzDEOrzd
	 G9TKL4FyZVmbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Erikas Bitovtas <xerikasxx@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Apitzsch?= <git@apitzsch.eu>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] clk: qcom: gcc-msm8939: mark Venus core GDSCs as hardware controlled
Date: Mon, 21 Dec 2026 12:01:26 -0500
Message-ID: <20261221171316.1184659-771-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Erikas Bitovtas <xerikasxx@gmail.com>

[ Upstream commit 5666238d25f1bfd8edfd679ffcb8777aacdbecff ]

Allow Venus core GDSCs to have their control passed to hardware, so they
can be powered on by Venus firmware and explicitly state that the vcodec
clocks' halt bit should be checked.

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
[André: Update commit message]
Signed-off-by: André Apitzsch <git@apitzsch.eu>
Link: https://lore.kernel.org/r/20260731-msm8939-venus-rfc-v10-1-9ac503250fc7@apitzsch.eu
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5666238d25f1b` to the checked-out v7.3.6 tree.** Its MSM8939
Venus driver already asks the clock controller to hand two codec power
domains to firmware. The controller lacks the callbacks, and the driver
silently accepts the resulting `-EOPNOTSUPP`. The author observed that
the cores would not power up without the handoff. The patch supplies it
with two flags. The other two added lines preserve existing clock
behavior. [Local Venus power sequence](/home/sasha/linux-
cve/drivers/media/platform/qcom/venus/pm_helpers.c:396) · [Author’s
hardware
findings](https://lkml.iu.edu/hypermail/linux/kernel/2605.3/03331.html)

The practical limit is the device tree. None of this checkout’s board
DTs enables MSM8939 Venus. A boot-supplied DT can nevertheless describe
the device using the binding already shipped in v7.3.6. The backport
fixes that supported configuration independently of the companion board
patches. [MSM8939 binding and example](/home/sasha/linux-
cve/Documentation/devicetree/bindings/media/qcom,msm8939-venus.yaml:57)
· [arm64 DT boot protocol](/home/sasha/linux-
cve/Documentation/arch/arm64/booting.rst:165)

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `clk: qcom: gcc-msm8939`. Verb `mark`. The stated
intent is to let Venus firmware control the two codec-core power
domains. |
| 1.2 | `Signed-off-by` Erikas Bitovtas `<xerikasxx@gmail.com>`, André
Apitzsch `<git@apitzsch.eu>`, and Bjorn Andersson
`<andersson@kernel.org>`. `Reviewed-by` Konrad Dybcio
`<konrad.dybcio@oss.qualcomm.com>` and Bryan O'Donoghue
`<bryan.odonoghue@linaro.org>`. André’s bracketed note records a message
edit. The sole `Link` points to the [v10
submission](https://lore.kernel.org/r/20260731-msm8939-venus-
rfc-v10-1-9ac503250fc7@apitzsch.eu). There are no `Fixes`, `Reported-
by`, `Tested-by`, `Acked-by`, or `Cc` trailers. |
| 1.3 | The body explains the missing firmware handoff and the intent to
make clock halt checking explicit. It gives no affected version, trace,
or user-visible symptom. The core power-up failure is documented in the
series correspondence. |
| 1.4 | The subject understates the fix for this checkout. The local
media driver already requests the handoff, so the missing provider
capability has a concrete consumer. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/clk/qcom/gcc-msm8939.c`, **+4/−0**. Four
static initializers change. No function changes. |
| 2.2 | Hunks 1 and 2 set `halt_check = BRANCH_HALT` on
`gcc_venus0_core0_vcodec0_clk` and `gcc_venus0_core1_vcodec0_clk`.
`BRANCH_HALT` equals zero, the previous implicit value of both fields.
Hunks 3 and 4 set `HW_CTRL_TRIGGER` on `venus_core0_gdsc` and
`venus_core1_gdsc`, enabling hardware-mode callbacks for each domain. |
| 2.3 | Hardware power-control bug. Without a setter,
`dev_pm_genpd_set_hwmode()` returns `-EOPNOTSUPP`.
`vcodec_domains_set_hw()` explicitly tolerates that error and continues.
With the flag, the existing GDSC setter updates `HW_CONTROL_MASK` in the
requested core’s register. |
| 2.4 | The change is surgical. It uses existing clock and power-domain
operations. Regression exposure is confined to mode transitions on the
two MSM8939 domains. The local driver already enables the clocks before
handing control to firmware and requests software control before
disabling them. |

[Clock halt definition](/home/sasha/linux-cve/drivers/clk/qcom/clk-
branch.h:31) · [Generic PM-domain return path](/home/sasha/linux-
cve/drivers/pmdomain/core.c:691) · [GDSC callback
installation](/home/sasha/linux-cve/drivers/clk/qcom/gdsc.c:520)

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 | Line blame attributes all four descriptors to Bryan O’Donoghue’s
`1664014e46792`, first released in v5.8. The relevant consumer arrived
later. `197789c60a11e` added the MSM8939 Venus resource table and
compatible, first released in v7.2. That is when the provider omission
became relevant to this upstream driver. |
| 3.2 | No `Fixes` target to follow. I checked the provider and consumer
origins directly. Both are ancestors of local `HEAD`. |
| 3.3 | The earlier local Venus GCC fix `680b86da10a23` corrected clock
frequencies. It did not implement hardware-mode switching. The candidate
is patch 1 of a four-patch series. |
| 3.4 | Erikas Bitovtas co-maintains the MSM8939 Venus binding and
authored the local Venus power-domain implementation, `86a366c02ddbe`.
Bjorn Andersson is the listed Qualcomm clock maintainer. Bryan authored
the original GCC driver. |
| 3.5 | The GDSC callback implementation `f7ccdaad612a0`, Venus power
sequence `86a366c02ddbe`, MSM8939 resources `197789c60a11e`, and DT
binding `e49686fff1f11` are all ancestors of `HEAD`. The candidate has
no missing C prerequisite. |

### Phase 4 · Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch by patch ID. `-a` found v1 through
v10, with v10 the latest match. In v8, Taniya Das and Bryan questioned
handing control to hardware before enabling clocks. The author corrected
the order in v9. Konrad explained that `BRANCH_HALT` was already the
default and requested the wording reflected in v10. The reviewed v9 and
v10 threads contain no outstanding objection to this patch. [Sequencing
review](https://lore.kernel.org/r/d4473a79-0629-4a62-bb59-
a7b7a917594b@oss.qualcomm.com) · [Konrad’s review](https://lore.kernel.o
rg/r/4cd6248a-04e0-4056-b72e-00b860624dae@oss.qualcomm.com) |
| 4.2 | `b4 dig -w` confirmed recipients included Bjorn Andersson,
Konrad Dybcio, Venus maintainer Vikash Garodia, and the clock, media,
ARM MSM, and DT lists. Bryan and Konrad each supplied an explicit
review. [Bryan’s review](https://lore.kernel.org/r/607a69d1-cc2e-4543-
9dc9-a63f83a1ee0b@kernel.org) |
| 4.3 | The author reported that the cores failed to power up without
the flag and handoff. An earlier clock warning came from an Asus ZenFone
2 Laser/Selfie running a development revision with different sequencing.
The published series tests achieved successful decodes but also recorded
failures, including a power-collapse timeout. There is no independent
affected-user count or isolated v7.3.6 hardware test. [Hardware report](
https://lore.kernel.org/r/01f9a303-846a-4048-8115-
c94b9b78078a@gmail.com) · [Series test
report](https://lkml.iu.edu/hypermail/linux/kernel/2607.3/16776.html) |
| 4.4 | The three v10 companion patches add the SoC Venus node and
enable it on the Longcheer L9100 and Asus Z00T. They supply in-tree
board descriptions. The local driver can already bind to the same
compatible supplied at boot. [v10
series](https://lkml.iu.edu/hypermail/linux/kernel/2607.3/16776.html) |
| 4.5 | The stable archive returned no matches for the exact subject or
the combined MSM8939/Venus subject search. A control query for a known
release returned results. I found no stable nomination or stable-
specific objection in the discussions examined. |

### Phase 5 · Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | All four changes are data declarations. The relevant executing
functions are `gdsc_init()`, `gdsc_set_hwmode()`, `core_power_v1()`, and
`vcodec_domains_set_hw()`. |
| 5.2 | `gcc_msm8939_probe()` passes the descriptor tables to
`qcom_cc_really_probe()`. `gdsc_register()` calls `gdsc_init()` for the
domains. On the consumer side, MSM8939 selects HFI 1xx power operations,
and `venus_runtime_resume()` calls `core_power_v1()`. |
| 5.3 | On power-up, `core_power_v1()` enables domains and clocks, then
requests hardware mode. The GDSC setter updates the control bit. When
switching back to software mode, it polls for power-on. The clock enable
and disable paths retain their existing halt check. |
| 5.4 | `venus_probe()` requests runtime PM before booting firmware. A
decoder output-queue stream start also calls `vdec_pm_get()`, which
resumes the decoder device and can resume its Venus parent. Userspace
reachability therefore requires a bound device and access to its V4L2
node. Probe itself needs no userspace video operation. |
| 5.5 | The local SM8250 video clock driver uses `HW_CTRL_TRIGGER` on
both of its video domains. The MSM8939 patch reuses that existing
mechanism. |

[Provider probe](/home/sasha/linux-cve/drivers/clk/qcom/gcc-
msm8939.c:4101) · [Venus probe](/home/sasha/linux-
cve/drivers/media/platform/qcom/venus/core.c:511) · [Decoder stream
start](/home/sasha/linux-
cve/drivers/media/platform/qcom/venus/vdec.c:1185) · [Sibling
implementation](/home/sasha/linux-cve/drivers/clk/qcom/videocc-
sm8250.c:291)

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 | `HEAD` is `1a0388846138e`, tag **v7.3.6**. Both core-domain
descriptors lack the flag. The Venus resource table names `venus`,
`vcodec0`, and `vcodec1`, and the local binding maps those names to the
GCC domains. A search of `arch/` found no DTS with `qcom,msm8939-venus`.
|
| 6.2 | **Clean apply.** The local GCC file and the candidate’s parent
have the same full Git blob ID. `git apply --check` succeeded without
offsets or edits. |
| 6.3 | The local descriptors, generic callback registration, and file
history show no equivalent fix. The earlier frequency-table correction
addresses a separate issue. |

[Local domain definitions](/home/sasha/linux-cve/drivers/clk/qcom/gcc-
msm8939.c:3752) · [Local MSM8939 resource table](/home/sasha/linux-
cve/drivers/media/platform/qcom/venus/core.c:771)

### Phase 7 · Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in scope. The affected provider is the MSM8939
global clock controller, specifically its two Venus codec-core domains.
|
| 7.2 | Qualcomm clock development is active. The latest 20 local
subsystem commits include register-offset, power-domain, and clock-
enable corrections. The affected MSM8939 descriptors themselves still
blame to the original driver. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users have MSM8939 hardware, the GCC and Venus drivers,
and an enabled Venus node in the boot DT. Machines using the unmodified
board DTs in this checkout see no codec benefit from this patch alone. |
| 8.2 | The trigger is normal Venus power-up on a matching device. It is
deterministic at the callback level. An application with video-device
access can exercise runtime PM. Deployment prevalence is unverified. |
| 8.3 | **HIGH for the affected device function.** The author found that
the two required cores would not power up for decoding. The evidence
establishes loss of hardware video functionality. It does not establish
a system crash, corruption, or security impact. |
| 8.4 | **High benefit on affected devices, low regression risk.** Two
functional lines let the existing driver complete the documented
handoff. The limited DT population narrows the benefit. Series-level
power-management failures limit what can be claimed about overall codec
reliability. |

### Phase 9 · Synthesis

**9.1 Record:** The case for backporting is the combination of a real
hardware observation, an existing local consumer that silently loses its
handoff, reviewed sequencing, and a clean four-line patch. The
counterevidence is limited reach with the shipped DTs and incomplete
codec test success. Unverified items are deployment count, isolated
before-and-after testing on this exact kernel, and the cause of the
other power-collapse failures.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** for the handoff. The callback
path and ordering match hardware review, and the author exercised the
series on hardware. Exact-tree runtime validation remains unverified. |
| Fixes a real user-affecting bug | **PASS** — firmware cannot take
control of the two domains that the local media driver hands over. The
author observed failure to power the cores. |
| Important issue | **PASS** — loss of hardware video decoding on an
affected configuration. |
| Small and contained | **PASS** — four lines in one SoC driver, two
with runtime effect. |
| No new feature or API | **PASS** — satisfies a request already made by
the existing driver through an existing API. |
| Applies to this checkout | **PASS** — identical preimage and
successful patch application check. |

**9.3 Record:** SoC-specific hardware power-control correction for an
existing driver. It qualifies on its demonstrated functional effect.

**9.4 Record:** The driver, binding, and power sequencing are already in
v7.3.6. Supplying the missing GCC callbacks is independently worthwhile
for a machine that describes Venus through that binding.

### Verification

- **Phase 1.** Checked `git describe HEAD`, Makefile version fields,
  candidate metadata, full message, and trailers. The initial sandbox
  startup failed because `/tmp` had exhausted its inodes. The read-only
  checks succeeded on retry. The matching project directory had no
  memory index.
- **Phase 2.** Read the complete upstream diff and `--numstat`, then
  checked the branch constant, halt polling, GDSC flag, register mask,
  and callback implementation.
- **Phase 3.** Ran bounded line blame, file and author history, commit
  inspection, and named-release ancestry checks. Verified the original
  descriptors, first release of the consumer, all four implementation
  prerequisites, and the separate frequency fix.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and read the v8–v10 mailboxes.
  Direct web access to lore failed, but b4 retrieved the discussions.
  Mailbox-format bug and stable searches succeeded. Raw test logs showed
  18/135 H.264, 26/147 HEVC, and 6/61 VP8 cases passing, 38/48 V4L2
  compliance checks passing, and a power-collapse timeout. These are
  series results. [H.264](https://pastebin.com/C15qeq5W) ·
  [HEVC](https://pastebin.com/WDsnxvuk) ·
  [VP8](https://pastebin.com/egAgEm15) ·
  [V4L2](https://pastebin.com/VpBhEFc1) · [Timeout
  log](https://pastebin.com/rTivMcpK)
- **Phase 5.** Semcode was unavailable. Used source searches and
  function reads to trace GCC registration, genpd dispatch, Venus probe
  and runtime PM, decoder stream start, parent resume, and the sibling
  SM8250 descriptors.
- **Phase 6.** Compared Git blobs, searched local DTS sources and scoped
  fix history, checked the companion commits’ ancestry, and ran `git
  apply --check`. Host GCC syntax checks passed on both source versions
  with the checkout’s x86 headers. The first invocation omitted the
  kernel’s anonymous-struct compiler option and failed on both versions.
  No arm64 build or hardware run was performed here.
- **Phase 7.** Checked `MAINTAINERS`, the binding maintainers, and the
  latest 20 file-scoped and subsystem-scoped commits.
- **Phase 8.** Checked driver Kconfig and Makefiles, the arm64 boot
  protocol, the binding example, runtime-PM ordering, the author’s
  hardware observations, and the test logs. The affected population and
  severity assessment are limited to that evidence.
- **Phase 9.** Compared the findings with the [local stable-kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8). The verdict rests on the verified provider/consumer
  mismatch and observed loss of function. Deployment prevalence and
  complete codec reliability remain unverified.

**YES**

 drivers/clk/qcom/gcc-msm8939.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/qcom/gcc-msm8939.c b/drivers/clk/qcom/gcc-msm8939.c
index ffd7f14fcbaf8..3900a06189ff9 100644
--- a/drivers/clk/qcom/gcc-msm8939.c
+++ b/drivers/clk/qcom/gcc-msm8939.c
@@ -3665,6 +3665,7 @@ static struct clk_branch gcc_venus0_vcodec0_clk = {
 
 static struct clk_branch gcc_venus0_core0_vcodec0_clk = {
 	.halt_reg = 0x4c02c,
+	.halt_check = BRANCH_HALT,
 	.clkr = {
 		.enable_reg = 0x4c02c,
 		.enable_mask = BIT(0),
@@ -3682,6 +3683,7 @@ static struct clk_branch gcc_venus0_core0_vcodec0_clk = {
 
 static struct clk_branch gcc_venus0_core1_vcodec0_clk = {
 	.halt_reg = 0x4c034,
+	.halt_check = BRANCH_HALT,
 	.clkr = {
 		.enable_reg = 0x4c034,
 		.enable_mask = BIT(0),
@@ -3754,6 +3756,7 @@ static struct gdsc venus_core0_gdsc = {
 	.pd = {
 		.name = "venus_core0",
 	},
+	.flags = HW_CTRL_TRIGGER,
 	.pwrsts = PWRSTS_OFF_ON,
 };
 
@@ -3762,6 +3765,7 @@ static struct gdsc venus_core1_gdsc = {
 	.pd = {
 		.name = "venus_core1",
 	},
+	.flags = HW_CTRL_TRIGGER,
 	.pwrsts = PWRSTS_OFF_ON,
 };
 
-- 
2.53.0

