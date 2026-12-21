Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874098;
	b=Ge2ZMr3zRh3Qto1hOFFQA6IC5H6TNHemMy0rGny0fdxGL2U3v33i6gwtsDILy6hjhB/W
	 0M6MpH4IwFrtmyUjDrWgpei1mi2jPo+AIW2SFPR3PXueOs7nq1VCNjTEDdh3URRKsmbfN
	 cebEKuDodfspRUlpQg9aqjzo2IhRY9jRS3appM5K3AUNfRtf4tr/M5iOzEzrVwbhTj+3J
	 LGb/cj96o0T8xYO1wCMltPd0ZopCq+Pkx8xVrhpjNYcfBUz6LKBseP5zebDjEuArbbQY2
	 vuOHczFKTQJtBrEMI3kVKb6drniT9uyhSS91t7S8U3xsupKPRaAhxk3RgYvqstMTgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874098;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nrzuIFZuOnkcUM7OcPoBkDleAcQFoO/zAC2M3Z/Pxa4=;
	b=CcSqfCVcu7UVNlwQh8LLedOnhPcW1jyAAJfIP97xHBgCGpcvhZK1RVncjUcYyLqbkw6J
	 BZ9PnOJDB6Ul1PWXGYUt7MUdEqDFYW+m9Mblb0CzAOaoDsmLaCKVUyoSA0tCrP53YbtwO
	 FoV/ZFDG5ycadT35+OG/35hiwH0R1EGvCTNX2pfn8PMwqXL1gfvIweWID/rAbWeDNH7El
	 pfKjedNtBoh61lQFsuefVwNoh3xiu6Wy2bpD/nPUu+wRQMKjmI2im64g5U9yGgyCCz6bP
	 I/LKTCCT4lDP8KNaDeQUsYSwV/WCIuQm1i0el/kJzaxQXUw/MX9XiKrSSLHZ4XSDaog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbdXbbMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0416090868;
	Mon, 21 Dec 2026 17:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbdXbbMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094C01F000DB;
	Mon, 21 Dec 2026 17:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874098;
	bh=nrzuIFZuOnkcUM7OcPoBkDleAcQFoO/zAC2M3Z/Pxa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WbdXbbMIbMtpH5XOQf97aDvY4VN/3eGNnpcCcIEa6Ww0WJ9+mpAwzFaJMNkKeOFn4
	 L8Gl1wnvIU+VDBHuuWDCZkZwXTYpmpF6yIxPw1hyukF18eScWv20YAJETl94HK6XSF
	 hrMPEbEku/qivHcepM3sF8HOiiO/rIj84vGNLGcf2kGN7NsHpXp8X/ZmL+GWFpODPE
	 3cAxS7n3+eD0a0fI3RdWlA/CzBQxdS37isXbZs1c+en6qI/JnC+vr0VRSwXXymDBge
	 MFyBuaKKskZaAaLX7QrIgvcN+YvlKKzaXq+RpeFHnV5szISnVrtaRYTXIkoNpwlFqD
	 TokzILcdnO8Rw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stefano Radaelli <stefano.r@variscite.com>,
	Alexander Herfurtner <alexander.h@variscite.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	patches@opensource.cirrus.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: wm8904: Enable FLL when switching an active SYSCLK to FLL
Date: Mon, 21 Dec 2026 11:56:34 -0500
Message-ID: <20261221171316.1184659-479-sashal@kernel.org>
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

From: Stefano Radaelli <stefano.r@variscite.com>

[ Upstream commit b3f452ff17788e4b4acfdbb11c55f3dbafd3602e ]

When switching SYSCLK from MCLK to FLL, DAPM may keep SYSCLK powered
and skip the PRE_PMU event that normally enables the FLL. This leaves
SYSCLK sourced from a disabled FLL and can cause playback to fail.

Enable FLL_OSC_ENA and FLL_ENA before selecting FLL as the SYSCLK
source when WM8904_CLK_SYS_ENA is already set.

On VAR-SOM-MX8X, playing audio at 48 kHz followed immediately by
8 kHz reproduced an I/O error when switching from MCLK to FLL.
With this change, playback succeeds.

Co-developed-by: Alexander Herfurtner <alexander.h@variscite.com>
Signed-off-by: Alexander Herfurtner <alexander.h@variscite.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Link: https://patch.msgid.link/20261104155832.57738-1-stefano.r@variscite.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b3f452ff1778` to the checked-out Linux 7.3.6 tree.** The
local WM8904 driver can switch a powered SYSCLK to a disabled frequency-
locked loop (FLL). On VAR-SOM-MX8X, the author reproduced a playback I/O
error by following 48 kHz audio immediately with 8 kHz audio and
verified that the patch restored playback. The patch applies unchanged,
and the patched codec object compiles against the local tree. [Original
submission and hardware test](https://patch.msgid.link/20261104155832.57
738-1-stefano.r@variscite.com)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subject prefix is `ASoC: wm8904` and the action is
  `Enable`. The intended change is to start the FLL before switching a
  running codec system clock to it.
- **1.2 Record:** A file-scoped `git log` search located the exact
  subject on `origin/master`. The commit has six trailers, in order:
  `Co-developed-by: Alexander Herfurtner <alexander.h@variscite.com>`,
  `Signed-off-by: Alexander Herfurtner <alexander.h@variscite.com>`,
  `Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>`,
  `Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>`, the
  `Link` below, and `Signed-off-by: Mark Brown <broonie@kernel.org>`.
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or
  stable `Cc` trailers. The hardware test is documented in the body.
  [Commit’s Link trailer](https://patch.msgid.link/20261104155832.57738-
  1-stefano.r@variscite.com)
- **1.3 Record:** The author explains that Dynamic Audio Power
  Management (DAPM) can keep SYSCLK powered between streams. Without a
  new power-up event, the driver misses the event that normally starts
  the FLL. The body identifies the board, rate sequence, I/O error, and
  successful retest. It gives no tested kernel version or stack trace.
  [Original submission](https://patch.msgid.link/20261104155832.57738-1-
  stefano.r@variscite.com)
- **1.4 Record:** This is an explicit functional fix despite the subject
  verb. The same playback operation failed before the change and
  succeeded afterward on the reported hardware.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git show --numstat` and the diff show one hunk in
  `wm8904_configure_clocking()`, with **14 insertions and zero
  deletions** in `sound/soc/codecs/wm8904.c`. [Local clock configuration
  function](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:314)
- **2.2 Record:** The MCLK branch clears both FLL enable bits. The old
  FLL branch sets the source-selection bit without starting the FLL. The
  new branch checks the saved `WM8904_CLK_SYS_ENA` bit, then sets
  `WM8904_FLL_OSC_ENA` followed by `WM8904_FLL_ENA` before the final
  source-register update. An inactive SYSCLK still gets its FLL startup
  from DAPM. [Local source-selection logic](/home/sasha/linux-
  cve/sound/soc/codecs/wm8904.c:325)
- **2.3 Record:** This is a hardware clock-sequencing defect on the
  normal stream-configuration path. DAPM returns early when a supply’s
  power state is unchanged, so the missing startup follows directly from
  the local code. [DAPM power-state check](/home/sasha/linux-
  cve/sound/soc/soc-dapm.c:2205)
- **2.4 Record:** The two masked updates use the same registers, masks,
  and order as the codec’s existing `PRE_PMU` handler. The guard also
  runs when reconfiguring an already active FLL source. In that case it
  requests the same enabled bit values. The patch adds no lock, delay,
  allocation, or interface. Like the existing handler, it does not
  propagate errors from these register updates. [Existing FLL startup
  sequence](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:660)

### Phase 3 — Git history

- **3.1 Record:** `git blame` on the source-selection and DAPM lines,
  followed by inspection of the original file, traces the sequence to
  `a91eb199e4dc`, *ASoC: Initial WM8904 CODEC driver*. Ancestry checks
  place it after v2.6.33 and in v2.6.34-rc1, v2.6.34, and local `HEAD`.
  **v2.6.34** was the first final release containing the logic.
- **3.2 Record:** The candidate has no `Fixes` target to follow. The
  introduction above was established independently from blame, original
  source, and tag ancestry.
- **3.3 Record:** The 20-entry local file history and the candidate-
  parent comparison showed no prerequisite series. The parent differs
  from the local driver in DAI format advertisement and a DRC allocation
  expression. Neither difference touches the clock function.
- **3.4 Record:** An author-filtered `sound/soc` history search found
  Stefano Radaelli’s earlier `d075cef4af63`, a simple-card SYSCLK
  ordering change. This establishes prior work on ASoC clock
  configuration. Local `MAINTAINERS` lists Liam Girdwood and Mark Brown
  for ASoC. [ASoC maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** A file-scoped FLL/SYSCLK history search found
  `13409d27cb39`, which added automatic clock selection, and
  `2a0bda276c64`, which handles a zero-frequency request. Both are in
  the local history. Neither supplies the missing active-FLL enable
  sequence. All identifiers used by the candidate already exist locally.
  [Local clock and register definitions](/home/sasha/linux-
  cve/sound/soc/codecs/wm8904.h:13)

### Phase 4 — Mailing list and review

- **4.1 Record:** `b4 dig -c b3f452ff1778` matched the submission by
  exact patch ID. `-a` found **v1, 1/1**. `-m` retrieved three messages:
  the submission, Charles Keepax’s review, and Mark Brown’s upstream
  application notice. The thread contains no objection, requested
  revision, or stable nomination. Direct web and HTML fetches failed,
  but the complete thread was readable through `b4`. [Submission](https:
  //patch.msgid.link/20261104155832.57738-1-stefano.r@variscite.com) · [
  Review](https://patch.msgid.link/autcy3Wqks3Q2WXv@opensource.cirrus.co
  m)
- **4.2 Record:** `b4 dig -w` confirmed that both ASoC maintainers,
  Charles Keepax, `linux-sound`, `linux-kernel`, and the Cirrus patches
  list were included. Keepax personally supplied the `Reviewed-by`.
- **4.3 Record:** A lore query for the codec, board, and playback
  symptom returned the submission and its quoted review. The evidence
  establishes one tested board. The review adds no independent hardware
  test or affected-user count.
- **4.4 Record:** The revision listing, original subject, and maintainer
  reply all identify a single-patch submission. Author searches also
  found separate WM8904 board-support work. The clock fix has no series
  companion.
- **4.5 Record:** Stable-list public-inbox searches for the exact
  subject and for `wm8904` with `VAR-SOM-MX8X` returned “No results
  found.” A broader `wm8904` query returned other stable messages,
  confirming the archive was responding. I found no stable-specific
  technical objection or nomination in those searches.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Semcode was unavailable. Diff inspection identified
  one modified function, `wm8904_configure_clocking()`.
- **5.2 Record:** `git grep` found two direct callers,
  `wm8904_hw_params()` and `wm8904_set_sysclk()`. Both are registered
  codec DAI callbacks. [Hardware-parameters caller](/home/sasha/linux-
  cve/sound/soc/codecs/wm8904.c:1399) · [Clock-selection
  caller](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:1913) · [DAI
  operations](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:2029)
- **5.3 Record:** The function reads `WM8904_CLOCK_RATES_2`, updates
  masked clock-control bits, and records the resulting rate. In
  automatic mode, `wm8904_set_sysclk()` selects the FLL when the
  requested clock differs from MCLK. `wm8904_set_fll()` programs the FLL
  and restores its *previous* enable state, which can be off after MCLK
  use. [FLL state restoration and automatic
  selection](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:1854)
- **5.4 Record:** The PCM `HW_PARAMS` ioctl reaches the ASoC hardware-
  parameters handler, which dispatches to the codec DAI and then
  `wm8904_hw_params()`. The simple-card link callback can also set the
  codec SYSCLK from the requested sample rate. These are ordinary PCM
  operations available to a process with access to the playback device.
  [PCM ioctl](/home/sasha/linux-cve/sound/core/pcm_native.c:3444) ·
  [ASoC dispatch](/home/sasha/linux-cve/sound/soc/soc-pcm.c:1243) ·
  [Simple-card clock selection](/home/sasha/linux-
  cve/sound/soc/generic/simple-card-utils.c:499)
- **5.5 Record:** Searching the local driver for both enable bits found
  the analogous oscillator-first sequence in `sysclk_event()` and the
  saved-state restoration in `wm8904_set_fll()`. The former establishes
  the expected startup order. The latter explains why programming a
  frequency alone does not repair this transition.

### Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, `make -s
  kernelversion` returned `7.3.6`, and `HEAD` was `1a0388846138`. The
  checked-out FLL branch selects the clock without enabling it.
  [Affected line in this checkout](/home/sasha/linux-
  cve/sound/soc/codecs/wm8904.c:341)
- **6.2 Record:** The exact upstream diff passed `git apply --check
  --index --verbose`. I applied it to a temporary copy of the local
  driver and compiled `wm8904.o` against the checkout’s prepared x86-64
  build tree. The compile succeeded without a backport adjustment.
- **6.3 Record:** The local source, recent file history, and targeted
  clock-fix search showed no equivalent fix. I also tested the original
  and patched local function with mocked register I/O. With SYSCLK
  active, the original selected FLL with both enable bits clear. The
  patched function issued the two enables in order and had both bits set
  at selection. With SYSCLK inactive, both versions deferred startup.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, specific to the ASoC WM8904-family I²C
  codec driver. Kconfig and the codec Makefile gate it on
  `CONFIG_SND_SOC_WM8904`. [Kconfig](/home/sasha/linux-
  cve/sound/soc/codecs/Kconfig:2659) · [Build rule](/home/sasha/linux-
  cve/sound/soc/codecs/Makefile:853)
- **7.2 Record:** The last 20 local `sound/soc/codecs` commits showed
  active maintenance, including October clock-gating and power-down
  fixes. The WM8904 sequence itself is longstanding, as established by
  blame.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of this codec driver
  on systems that switch from MCLK to FLL while SYSCLK remains powered.
  The hardware report confirms VAR-SOM-MX8X.
- **8.2 Record:** The observed trigger was immediate 48 kHz → 8 kHz
  playback. The driver opts into delayed playback power-down, and ASoC
  can queue that power-down, consistent with SYSCLK remaining active
  between streams. The trigger requires ordinary PCM device access. Its
  frequency across installations is unknown. [Codec power-down
  setting](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:2255) · [ASoC
  delayed playback stop](/home/sasha/linux-cve/sound/soc/soc-
  dapm.c:4681)
- **8.3 Record:** **MEDIUM severity.** The affected playback operation
  fails with an I/O error. The report establishes loss of audio for that
  operation and successful playback after the change. [Hardware report](
  https://patch.msgid.link/20261104155832.57738-1-
  stefano.r@variscite.com)
- **8.4 Record:** **High benefit for affected systems, low regression
  risk.** The patch restores a demonstrated playback operation using the
  driver’s established power-up order. The active-clock guard, clean
  application, successful object build, and register-order test support
  that assessment.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the reproduced
  hardware failure and recovery, matching local defect, independent code
  review, clean application, and successful local checks. The regression
  consideration is an additional pair of masked updates on active FLL
  configurations. **Unverified:** the reporter’s exact kernel build,
  prevalence beyond the reported board, and physical playback on local
  7.3.6 hardware. The local checks covered compilation and register
  sequencing.
- **9.2 Record:** The candidate is an ancestor of the local
  `origin/master` mainline ref. I checked the six requested criteria
  against the checkout’s stable rules. [Local stable-kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing startup order, author’s
hardware retest, local register-order test |
| Fixes a real user bug | PASS | Reproduced playback I/O error |
| Important issue | PASS | An ordinary playback request fails completely
on affected hardware |
| Small and contained | PASS | 14 added lines, one function, one driver
|
| No new features or APIs | PASS | Uses existing clock bits and register
API |
| Applies to the local tree | PASS | Exact diff passed the index and
working-tree check, and the patched object compiled |

- **9.3 Record:** No exception is needed. This corrects the existing
  driver’s clock sequencing and qualifies as an ordinary user-visible
  bug fix.
- **9.4 Record:** Backport the upstream change unchanged to this
  checkout.

**YES**

 sound/soc/codecs/wm8904.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/codecs/wm8904.c b/sound/soc/codecs/wm8904.c
index 9e5782e50f475..c2b3da5cf249e 100644
--- a/sound/soc/codecs/wm8904.c
+++ b/sound/soc/codecs/wm8904.c
@@ -338,6 +338,20 @@ static int wm8904_configure_clocking(struct snd_soc_component *component)
 		dev_dbg(component->dev, "Using %dHz FLL clock\n",
 			wm8904->fll_fout);
 
+		/* The SYSCLK may already be on; if source changes to FLL, ensure
+		 * FLL is enabled before selecting it as SYSCLK source.
+		 */
+		if (clock2 & WM8904_CLK_SYS_ENA) {
+			snd_soc_component_update_bits(component,
+						      WM8904_FLL_CONTROL_1,
+						      WM8904_FLL_OSC_ENA,
+						      WM8904_FLL_OSC_ENA);
+			snd_soc_component_update_bits(component,
+						      WM8904_FLL_CONTROL_1,
+						      WM8904_FLL_ENA,
+						      WM8904_FLL_ENA);
+		}
+
 		clock2 |= WM8904_SYSCLK_SRC;
 		rate = wm8904->fll_fout;
 		break;
-- 
2.53.0

