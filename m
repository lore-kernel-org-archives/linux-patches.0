Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873353;
	b=qQl7RlCVulk1wPTA8DM5B/Z11OP+ivT13o9dewrROdH0jqNSagvGDTKDsYWyloBDzRlW
	 gGVjHDslANAVNeaFTm6bBXGdVEtnAbAxr1RoB8dlm5V/GjtO8wyKHsc2NA5NOFRuGu9B/
	 oyQ6xdNFB8HdwCqBqbrDp5Xa3AyTGd0HJPIUeZ7nemBEAncCxsA6AYKbL0x4IDtHHqD/n
	 VzL9d1ykcDTvvzR17w/OKrV9naJrpgi6czJaURyup2uxRG1kJ3QhJ7UV4Bw6uGfgoq4Yq
	 QOZhw0aXzWHlAQwtETi5KXrfnq1MDlRrccnJPGUCz5IWqwM9rqeLR2GsDrJdeDI9JfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=B6ezMQ17EM6/3EhtWZo8qCvDlhP3XmhLMs7y/2Xljv8=;
	b=QCVHgHsfOe4Bx5qgjJlRdS+4OsnODCUn2xQTwlE5O4nUwWGg2dK9vYC0J0y9s1pUyLbL
	 1xHvt+Dja8xCKjIxqw0hMh6PQpNfUwe8joB0QiO62MNetkzGNaxyEucJnXa1CCVynuL1k
	 zfmi3uFkhGK4/ZqvxRGMc3Vt9lL+oR1nvENh6r/0f2BRzWqdztRg8ISNWwvIBkpWsBfI9
	 5W7Sjrmxnkxkwh2YQ68rzLU5AZxwnYLdEn+LNEzCjhMwuxZeXTyniMK1qUaRV+Hn75IKj
	 3U7lso+Wa0CdovB2Sjvx2gjZgqvueNDVRd/tmNlgR6hjK+vmOIje2EjrQ+CfX6Hj8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sf0cXPA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE92606AB39;
	Mon, 21 Dec 2026 17:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sf0cXPA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8131F00AC4;
	Mon, 21 Dec 2026 17:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873353;
	bh=B6ezMQ17EM6/3EhtWZo8qCvDlhP3XmhLMs7y/2Xljv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sf0cXPA8YLhxn/Xg/xQ2GAlj03TB9exBE5H1LrYKM/I6JqcjyZUIob5ViD4StjTPw
	 ++t2zTVHaBCb6OhLKLDtcU1tRr0RVNFYdHnfzBm5wid477A9QOxhY60KoK4prnHpGy
	 PvcvIobCsvkr8DpCtggKLwosZu/OLxvDg1ZejPyO6tWOXaM28no7IXLjf6eS4AdbjI
	 x1q8WYwRS3sq5h4+rQRB8iQD+krvXgSdvcLT3PihLi+Mic6TCqNeZSOQjssXiDJHB+
	 2hktQhNQFhqAHMy/w0E9SFyiywtcJejGyLUVVyXQDwloxwrnDbnHm24GtWmHvn55pv
	 xKUhib+k/ptTw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thierry Reding <treding@nvidia.com>,
	Jon Hunter <jonathanh@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] arm64: tegra: Enable built-in RTC on Jetson AGX Thor
Date: Mon, 21 Dec 2026 11:50:01 -0500
Message-ID: <20261221171316.1184659-86-sashal@kernel.org>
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

From: Thierry Reding <treding@nvidia.com>

[ Upstream commit 17e174fd6dc338fe1d4cc36b69b443ca66088406 ]

The built-in RTC is mostly useful for testing suspend/resume cycles.

Tested-by: Jon Hunter <jonathanh@nvidia.com>
Acked-by: Jon Hunter <jonathanh@nvidia.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `17e174fd6dc3` to the checked-out Linux v7.3.6 tree.** The
Jetson AGX Thor Developer Kit inherits a disabled RTC node even though
this kernel already has its driver, clock description, and wake-
interrupt mapping. The patch applies cleanly. I compiled the board
device tree before and after applying it to a temporary copy. The only
difference in the decoded trees was the RTC’s `status` changing from
`"disabled"` to `"okay"`. This qualifies under the requested device-tree
exception for existing hardware.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `arm64: tegra`, action `Enable`. The stated
intent is to enable the built-in RTC on Jetson AGX Thor. |
| 1.2 Tags | `Tested-by: Jon Hunter <jonathanh@nvidia.com>` · `Acked-by:
Jon Hunter <jonathanh@nvidia.com>` · `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. These are the complete trailers. |
| 1.3 Body | The author identifies suspend/resume testing as the main
use. The message gives no affected version, crash trace, or report of a
failed suspend. The observable limitation is that the board DT leaves
this particular alarm source unavailable. |
| 1.4 Hidden fix | This is explicit hardware enablement. The patch and
discussion provide no evidence of a separate RTC driver or suspend
defect. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi`, with four
insertions and zero deletions. One DT hunk, no functions. |
| 2.2 Before and after | The board previously inherited `"disabled"`
from `tegra264.dtsi`. The hunk overrides the status of
`/bus@0/rtc@c2c0000`, making it eligible for normal boot-time device
enumeration. |
| 2.3 Mechanism | The OF platform code checks node availability before
creating a device. The status override lets the existing Tegra RTC
driver match the node’s `nvidia,tegra20-rtc` fallback compatible. |
| 2.4 Quality | The override is at board scope. The compiled comparison
confirms that it preserves the register range, clock, interrupt, and
every other decoded property. Runtime RTC numbering is the main
qualification, discussed in phase 8. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `65ef237e4810` introduced the disabled SoC RTC node, first
released in v6.17. `f369289d46e7` introduced the devkit description,
first released in v7.1. The board inherited the disabled status from its
introduction. |
| 3.2 Introducing fix tag | No `Fixes:` trailer to follow. Blame and
release ancestry establish the provenance independently. |
| 3.3 File history | The local board file has two commits in its
history, the original devkit support and `a93db5724ada`, which added the
PWM fan and surrounding `bus@0` block. The upstream parent also has
GPIO-key and cooling changes. Neither is needed for the RTC override. |
| 3.4 Author | `MAINTAINERS` lists Thierry Reding and Jonathan Hunter
for Tegra architecture support. Reding also authored the local devkit,
PWM, and PCIe DT changes. |
| 3.5 Prerequisites | The SoC node, board description, matching driver,
and PMC wake mapping are present. In particular, `91d5b17fd387` supplied
the Tegra264 wake-event table. Its RTC entry is event 65, matching the
DT interrupt. The candidate stands alone here. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` found one standalone v1. Hunter
asked whether to enable the RTC across Tegra264. Reding explained that
his team uses it for devkit suspend/resume tests and that the
appropriate primary RTC can vary by board. Hunter subsequently tested
and acknowledged board-specific enablement. The five-message thread
contains no NAK or stable nomination. [Original review
thread](https://lore-kernel.gnuweeb.org/linux-
tegra/20260817143205.287870-1-thierry.reding@kernel.org/T/) |
| 4.2 Recipients | `b4 dig -w` identified Thierry Reding, Jon Hunter,
and `linux-tegra@vger.kernel.org`. Both listed Tegra maintainers
participated. |
| 4.3 Bug report | There is no `Reported-by:` or bug-report link. The
discussion documents actual devkit use for testing. It gives no
affected-user count or production failure report. |
| 4.4 Series | The posted patch used six insertions because it supplied
a `bus@0` wrapper. The committed four-line form uses the existing
wrapper and enables the same node. `b4 dig -a` found no other revision
or companion patch. |
| 4.5 Stable discussion | Exact-subject and board-plus-RTC searches
found no matching discussion on the stable archive mirror. A broader
search returned release and review summaries. I found no stable-specific
objection or request. [Stable archive search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3A%22Enable+built-
in+RTC+on+Jetson+AGX+Thor%22) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No functions are modified or added. |
| 5.2 Callers and context | At boot, OF platform population walks the
simple bus. `of_platform_device_create_pdata()` checks availability, and
platform-driver matching can then dispatch to `tegra_rtc_probe()`. |
| 5.3 Callees | The existing probe maps the registers, obtains the IRQ,
enables the clock, marks the device wake-capable, requests the IRQ, and
registers the RTC. The suspend callback enables IRQ wake when device
wakeup is permitted. |
| 5.4 Userspace reachability | Userspace with access to the RTC can
request an alarm through `RTC_WKALM_SET` or `wakealarm`. The RTC core
schedules the alarm and calls the driver’s `tegra_rtc_set_alarm()` when
programming the hardware. |
| 5.5 Similar pattern | The Tegra234 P3701 board description also
enables its internal RTC with a board-level `status = "okay"` override.
[P3701 board DTS](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra234-p3701.dtsi:162) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local state | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The unmodified devkit DTB contains the disabled RTC. Its
SoC node supplies the compatible strings, MMIO range, clock, and PMC
interrupt. [Local RTC node](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra264.dtsi:3290) |
| 6.2 Clean application | `git apply --check` accepted the upstream hunk
with a three-line offset. No edit was necessary. Both before-and-after
DTBs compiled without warnings. |
| 6.3 Equivalent fix | The candidate is not an ancestor of `HEAD`. More
decisively, no local board override enables the RTC, and the compiled
baseline confirms its effective status is `"disabled"`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is an arm64 NVIDIA board
description. The local include search found one consuming board DTS, the
Jetson AGX Thor Developer Kit. |
| 7.2 Activity | The latest 20 NVIDIA DT history entries include
Tegra264 PCIe, PWM, pinctrl, and interrupt changes. The board and its
SoC description are actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users booting the affected devkit DT with Tegra RTC
support. The local arm64 defconfig enables `CONFIG_RTC_CLASS` and
`CONFIG_RTC_DRV_TEGRA`. |
| 8.2 Trigger | The omission takes effect on every boot using that DT.
It becomes visible when someone wants to use the internal RTC, including
for an alarm-driven suspend test. No user action or privilege is needed
to encounter the omission. Alarm programming is subject to access to the
RTC interface. |
| 8.3 Severity | **LOW.** The demonstrated loss is one hardware alarm
source used for testing. The evidence establishes no general suspend
failure, crash, or data loss. |
| 8.4 Trade-off | **Modest, demonstrated benefit and low, board-specific
risk.** Thor’s compiled DT has no numbered RTC alias. The RTC core
allocates an available number, and configurations using the default
`rtc0` for system-time initialization can use this RTC if it receives
that number. Actual probe order was not hardware-verified. [RTC
numbering](/home/sasha/linux-cve/drivers/rtc/class.c:254) · [System-time
RTC default](/home/sasha/linux-cve/drivers/rtc/Kconfig:54) |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on existing hardware and
driver support, a documented use, testing by a Tegra maintainer, clean
application, and a verified single-property effect. The case against is
the limited severity and the potential effect on RTC numbering. The
exact hardware test procedure, runtime RTC number, and suspend/resume
result on this checkout remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — matching hardware resources,
Hunter’s `Tested-by`, and a successful local DTB comparison. |
| Fixes a real user bug | **FAIL** under the ordinary bug-fix criterion.
The maintainers describe optional devkit enablement and identify its
practical use. |
| Fixes an important failure | **FAIL** — the verified limitation is low
severity. |
| Small and contained | **PASS** — four additions in one board include.
|
| No new feature or API beyond the hardware exception | **PASS** — the
existing driver and RTC interfaces already implement the functionality.
|
| Applies to this tree | **PASS** — clean application and successful
compilation. |

**9.3 Record:** The applicable exception is a **device-tree update
enabling already-supported hardware on an existing board**. The
checkout’s written stable rules emphasize real bugs and device IDs. The
review criteria supplied for this decision explicitly admit this
additional DT category. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.4 Record:** The DT exception applies on v7.3.6 with no missing
prerequisite or backport adjustment. The tested devkit use justifies the
limited change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit by path and subject. `git show`
confirmed its identity, author, body, and three trailers. |
| 2 | Inspected the full patch, blob IDs, and `--numstat`. Confirmed one
hunk, one file, `+4/−0`. |
| 3 | Blamed the board context and SoC node, read path-limited board,
driver, PMC, and author histories, and checked release and `HEAD`
ancestry with `merge-base --is-ancestor`. Cross-checked authorship
against `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read all
five messages. Direct lore web requests failed, including an HTTP 403 on
the stable search. The saved mbox and accessible archive mirror supplied
the review and search results. |
| 5 | Traced OF creation, platform matching, RTC probe, alarm dispatch,
and suspend wake handling in the local sources. Checked the binding,
Kconfig, PMC table, board include chain, and sibling-board override. |
| 6 | Checked the Git tag, Makefile version, ancestry, worktree and
index applicability. Applied the patch only to a temporary copy of
`HEAD`’s board sources, compiled both DTBs with `cpp` and the tree’s
`dtc`, and compared their decoded contents. The tracked board file was
unchanged. |
| 7 | Inspected the board model, NVIDIA DT Makefile, include references,
and latest 20 path-limited NVIDIA DT commits. |
| 8 | Checked the arm64 defconfig, RTC wake-alarm interfaces, compiled
aliases, RTC number allocation, and system-time selection. Physical
suspend/resume and device numbering were not independently tested. |
| 9 | Compared these findings with the checkout’s stable rules and the
requested hardware-enablement exception. |

**YES**

 arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi b/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi
index d9c2d85d9b917..4a7df22584c5f 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi
@@ -14,6 +14,10 @@ chosen {
 	};
 
 	bus@0 {
+		rtc@c2c0000 {
+			status = "okay";
+		};
+
 		pwm@c6a0000 {
 			status = "okay";
 		};
-- 
2.53.0

