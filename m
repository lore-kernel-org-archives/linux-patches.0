Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875368;
	b=gkjByWJaEQQDoEDTPRZD/7qERl4+GL0aTpFTnE0IpmnGwRRWTCIWkYFRIpf63W5Pwb4V
	 SdHYXeluly2qu9sY/gfpE5wxRBQx95uko1OiR5nrKA0XeqCPWsW/Orf8fc/zevY3H9k5b
	 k1HFC7XKjajQl/oFgKgCZmLTTG/E1VYV9A5iwsKDI9EsS1ab9he4nyyNKcfyDJaWmmi6V
	 ninzmLvg5rREUuJZULBH5gD7lBxgQ27Dcvg15scADYGQXOyUpo7vja0DF6SWeghNLFGIt
	 kMnZEYM9cy/dGkmdcpOG3t0Q7V64TnNXq3q0+1FSsqrYgqewGZH/lvAwrw0rpcVt3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=TQ2x3rphMEDnQ374zNyfWQ1ogc/ZLHlz86llo0/p/gs=;
	b=IoAOhARl/F8CJr0HP+93iOg67hRt0mQHwnMJNWmvcb5eDZJrlmbWeQoHOLqVQ6h8yDla
	 IVqLfxE/JM1WUTZyAeL2EWmUajLgmyjp9Nc+S4xln0WTrPAm8MWIgaNc5n/CRdQOrmT1a
	 OSuIv0b7/D5FMhxYFuL7onxN87AUJ9UtTKyhw3Jaa3Tl2Tgnobjb0xLlINUi21H6kixTu
	 WuAugfrHY1aZAVbIPnBEvfLOSMv9rMWVoy9vHd4+Ofb6JIZIWxxOKn2NtSI9SldIuukkz
	 NNB6CGnZzG+H5IY1wLgqgCxepScR/X0zFtHGGp58pWPfpWILbz1ZXpzN6ww0G+Z/EhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaUaQo0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D076B6075AF8;
	Mon, 21 Dec 2026 17:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaUaQo0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2FC1F000DD;
	Mon, 21 Dec 2026 17:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875368;
	bh=TQ2x3rphMEDnQ374zNyfWQ1ogc/ZLHlz86llo0/p/gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WaUaQo0D46tnCNSYBTtfun0BzhRkMZlVNT4j9o/U76RuDWZrQTnKJaUSgyMonF6+g
	 E7ssNJXHf6lpkp6cDCbi8exLcF1g7lKTTA1t9YDkDFFlSI8HR6d6+4khbP4rXpj9UA
	 caP3Zq8DDQtDayUmnSli+H9ss8RaVUvM0OklA9BrP+dzdMf8Mr5LYvy4lxrb8TkhGm
	 Sahlhxch0VhZouXOQ3AX5soqmOolSkDct6+PSSQi7JnW5QJE6Fke+ATcQ+WSlCQJSN
	 6exSycwL46/I5zmscbGn/mNjtER/JlTtjZObbvvhI8gPST4HzDpszTACDmEhYOZ2EW
	 pgKgGV1AgVFRA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: acp: Add Lenovo Legion 5 15AGP11 to ACP70 override table
Date: Mon, 21 Dec 2026 12:08:18 -0500
Message-ID: <20261221171316.1184659-1183-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 8f356232d0d563b82f201d75167a84f6c75a4554 ]

The internal DMIC on this ACP 7.0 laptop ("83Q6") captures a constant
minimum sample value with no signal. Add the DMI entry so the ACP70
ACPI flag override is applied.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222230
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261109022621.56376-1-zhangheng@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8f356232d0d5` to the checked-out Linux v7.3.6 tree.** The
Lenovo Legion 5 15AGP11 exposes an ACP microphone that records a
constant minimum value. The owner tested the proposed `83Q6` entry and
confirmed that the unusable capture device disappeared and the internal
microphone recorded normally through the Realtek ALC257 codec. The exact
upstream patch applies cleanly to v7.3.6, and the patched source
compiles. [Hardware
test](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c4)

### Phase 1 — Commit message

- **1.1 — Record:** Subsystem `ASoC: amd: acp:`. Action `Add`. The
  intent is to select the existing ACP70 configuration override for the
  Lenovo Legion 5 15AGP11.
- **1.2 — Record:** The complete trailers are `Closes:
  https://bugzilla.kernel.org/show_bug.cgi?id=222230`, `Signed-off-by:
  Zhang Heng <zhangheng@kylinos.cn>`, `Link:
  https://patch.msgid.link/20261109022621.56376-1-zhangheng@kylinos.cn`,
  and `Signed-off-by: Mark Brown <broonie@kernel.org>`. There is no
  formal `Tested-by` trailer. The reporter documented the test in
  Bugzilla. [Original submission](https://patch.msgid.link/2026110902262
  1.56376-1-zhangheng@kylinos.cn) · [Test
  result](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c4)
- **1.3 — Record:** The message identifies ACP revision 7.0, product
  `83Q6`, and signal-free capture. It attributes the failure to missing
  model coverage in the override table. It gives no kernel release,
  stack trace, or exact firmware property value.
- **1.4 — Record:** This is an explicit functional fix despite the verb
  “Add.” The new entry corrects the driver choice for hardware with a
  demonstrated recording failure.

### Phase 2 — Diff

- **2.1 — Record:** One hunk adds seven lines and removes none in
  `sound/soc/amd/acp-config.c`. It adds one initializer to
  `acp70_acpi_flag_override_table`. No function changes.
- **2.2 — Record:** Before the patch, `83Q6` falls through to
  `snd_amd_acp_acpi_find_config()`, which reads `acp-audio-config-flag`
  and defaults to `FLAG_AMD_LEGACY_ONLY_DMIC`. With the entry,
  `snd_amd_acp_find_config()` returns `0` before that lookup. This
  decision happens during PCI probe. [Local configuration
  logic](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:263)
- **2.3 — Record:** The bug is a missing hardware quirk. The legacy ACP
  probe accepts either of two nonzero legacy flags. Returning `0` makes
  it exit with `-ENODEV` before it can register the unusable capture
  device. [Legacy probe](/home/sasha/linux-cve/sound/soc/amd/acp/acp-
  pci.c:106)
- **2.4 — Record:** The entry follows the adjacent Lenovo entries and
  uses both board vendor `LENOVO` and product name `83Q6`. Both fields
  match the reporter’s firmware data. The residual matching risk is
  narrow: `DMI_MATCH` uses substrings, so another product would also
  match if both strings occurred in its corresponding fields. [Reported
  DMI
  data](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2170513) ·
  [Local DMI matcher](/home/sasha/linux-
  cve/drivers/firmware/dmi_scan.c:847)

### Phase 3 — Git history

- **3.1 — Record:** Blame traces the ACP70 ACPI selection and legacy-
  DMIC default to `8527ecc6cf254`, first released in v6.8.
  `d0426510a9e1` introduced the override table in v7.0. Both are
  ancestors of local `HEAD`. These dates establish the history of the
  mechanism. The first kernel on which this particular laptop failed is
  unknown.
- **3.2 — Record:** There is no `Fixes:` trailer to follow. The report
  establishes a model-specific omission without identifying a regression
  commit.
- **3.3 — Record:** Local file history includes the same override for
  Lenovo Legion 7 `83V9` (`9ad4c2331d23`) and Yoga Pro 7 `83HN`
  (`5d35f9be9b54`). The new entry is independent of their behavior.
- **3.4 — Record:** Zhang Heng is a repeat AMD audio contributor. Local
  history includes the `83HN` fix and ASUS ACP70 quirk `de0be324fcb9`.
  `MAINTAINERS` lists Vijendar Mukunda for AMD ASoC and Mark Brown for
  the broader ASoC layer. [AMD ASoC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:1047) · [ASoC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 — Record:** The required table, DMI macros, and zero-flag
  handling all exist in v7.3.6. No prerequisite commit or companion
  patch is needed.

### Phase 4 — Mailing list and hardware report

- **4.1 — Record:** `b4 dig` found an exact patch-ID match. Its revision
  search found one standalone v1, submitted November 9, 2026. The two-
  message thread contains the submission and Mark Brown’s acceptance. It
  contains no objection, requested change, or stable nomination. [Submis
  sion](https://patch.msgid.link/20261109022621.56376-1-
  zhangheng@kylinos.cn) · [Maintainer
  reply](https://lore.kernel.org/linux-
  sound/179427225317.3711751.17308143655014772269.b4-ty@b4/)
- **4.2 — Record:** `b4 dig -w` and the message headers identify Mark
  Brown as the direct recipient, with `linux-sound`, `linux-kernel`, and
  Zhang Heng copied. Brown’s reply confirms maintainer acceptance.
- **4.3 — Record:** One hardware owner, Jake Worden, documented the
  failure on two Ubuntu kernel builds. Direct ALSA capture with PipeWire
  stopped produced `-32768` in every 16-bit sample. After applying the
  same entry, `arecord` captured real audio through the ALC257 and the
  `acp-pdm-mach` card disappeared. The test used an Ubuntu kernel based
  on 7.0.14 and retained the reporter’s HDA options. The Bugzilla patch
  attachment has the same patch ID as the candidate. [Original
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c0) ·
  [Before-and-after
  result](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c4)
- **4.4 — Record:** The submission and maintainer reply identify a
  single patch, `[1/1]`. Archive searches for the author, model, and bug
  number found the same thread.
- **4.5 — Record:** The archive searches returned no stable-list
  discussion for `83Q6` or `15AGP11`. Some direct archive requests
  failed, so this establishes only what the searches found. The decision
  rests on the hardware test and local code.

### Phase 5 — Code semantics

- **5.1 — Record:** The only changed symbol is the table. Its direct
  consumer is `snd_amd_acp_find_config()`.
- **5.2 — Record:** A source search found 12 direct callers, all PCI
  probes. Six are in AMD ASoC drivers for generic ACP, ACP7x, PS,
  Renoir, Vangogh, and YC. Six are in AMD SOF drivers for ACP63, ACP70,
  ACP7x, Rembrandt, Renoir, and Vangogh. The reporter identified the
  generic legacy `snd_acp_pci` driver on this machine.
- **5.3 — Record:** For revision `0x70`, the selector calls
  `dmi_check_system()`. A match returns `0`; a miss invokes the ACPI
  helper. Downstream, `acp_machine_select()` can register `acp-pdm-mach`
  when the legacy-DMIC flag and PDM-device condition are set.
  [Selector](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:275) ·
  [Machine registration](/home/sasha/linux-cve/sound/soc/amd/acp/acp-
  legacy-common.c:467)
- **5.4 — Record:** PCI probe selects the configuration before creating
  the ACP platform and machine devices. Users encounter the resulting
  fault by recording from the exposed ALSA PCM device. The reporter
  demonstrated that path with direct hardware capture. [Probe and device
  creation](/home/sasha/linux-cve/sound/soc/amd/acp/acp-pci.c:180) ·
  [Hardware
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c0)
- **5.5 — Record:** Local entries for `83W5`, `83V9`, and `83HN` use the
  same `LENOVO` board-vendor and product-name pattern. [Neighboring
  entries](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:48)

### Phase 6 — Local applicability

- **6.1 — Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local tree contains the affected probe and
  override table, and the table lacks `83Q6`. The workspace `.config`
  disables `CONFIG_SND_SOC`, so that particular build configuration does
  not exercise the driver.
- **6.2 — Record:** `git apply --check --verbose` accepted the exact
  upstream diff against the checkout. I also applied it to an isolated
  copy of the local source and compiled `acp-config.o` with the
  checkout’s v7.3.6 Kbuild headers. The resulting x86-64 object contains
  `83Q6`. No adjustment was needed.
- **6.3 — Record:** Searches for `83Q6` and `15AGP11` in local sound
  code and the target file’s history found no equivalent ACP fix. The
  existing sibling entries do not match the reported product name.

### Phase 7 — Subsystem

- **7.1 — Record:** **PERIPHERAL** under the requested scale. The change
  concerns AMD ASoC driver selection for a specific laptop model. [AMD
  ASoC ownership](/home/sasha/linux-cve/MAINTAINERS:1047)
- **7.2 — Record:** The last 20 local changes under `sound/soc/amd/`
  include hardware quirks, DMA cleanup fixes, and probe/remove fixes.
  The subsystem and its quirk tables are actively maintained.

### Phase 8 — Impact and risk

- **8.1 — Record:** The affected population is users of matching Lenovo
  hardware running the ACP audio drivers. The reported device is PCI
  `1022:15e2`, revision `0x70`. [Hardware
  inventory](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c0)
- **8.2 — Record:** Probe establishes the bad device selection.
  Recording exposes it under ordinary use, both after cold boot and
  after resume on the reported machine. A user with access to the
  capture device can observe it through ALSA. No timing race is
  involved.
  [Reproduction](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c0)
- **8.3 — Record:** **MEDIUM severity.** The advertised microphone input
  delivers no usable audio. The owner confirmed restoration of normal
  recording. [Test
  result](https://bugzilla.kernel.org/show_bug.cgi?id=222230#c4)
- **8.4 — Record:** **High benefit for affected users, low regression
  risk.** The change removes a demonstrated recording failure through an
  existing, hardware-tested override. The main residual risk is the two-
  field substring match described in step 2.4.

### Phase 9 — Synthesis

- **9.1 — Record:** Evidence for backporting includes direct hardware
  reproduction, a successful same-entry retest, verified DMI values, an
  existing local implementation, a clean apply, and a successful object
  build. The limitations are the substring match and the absence of a
  hardware run using this exact v7.3.6 build. The precise BIOS property
  value and total affected population remain unverified.
- **9.2 — Record:** The six requested criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reported DMI fields match, the
owner verified recording, and the patched local object compiles. |
| Fixes a real user bug | PASS | Direct hardware capture returned one
constant value before the change. |
| Important issue | PASS | A hardware quirk restores usable internal
microphone capture. |
| Small and contained | PASS | Seven additions in one table, with zero
deletions. |
| No new feature or API | PASS | Uses the existing override and driver-
selection interface. |
| Applies to this tree | PASS | The upstream diff passes `git apply
--check` on v7.3.6. |

- **9.3 — Record:** The applicable stable exception is a hardware-
  specific quirk in an existing driver.
- **9.4 — Record:** The hardware evidence and local applicability
  support taking the commit unchanged.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Identified the checkout with `git describe`, `git rev-parse`, and
the Makefile. A path-limited subject search located the commit on
`origin/master`; `git show` verified its body and trailers. The project-
specific memory directory had no `memory/` index. |
| 2 | `git show --numstat` and the diff confirmed `+7/−0`. Read the
local selector, ACPI helper, flag constants, `DMI_MATCH` definition, and
DMI matcher to verify the before-and-after behavior. |
| 3 | Ran line-limited `git blame`, inspected the origin and sibling
commits, and used `git merge-base --is-ancestor` against `HEAD` and
release tags. Path-limited file, function, and author histories
established the prerequisites and contributor record. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read the
saved thread. Read Bugzilla, its comments and patch attachment, and the
linked Launchpad DMI inventory. Compared attachment and commit with `git
patch-id --stable`; both produced `316a51cb103c`. Direct web requests
encountered access errors, and an initial archive API query failed to
initialize. The saved thread, direct Bugzilla requests, and subsequent
archive searches supplied the evidence. Stable-specific model searches
returned 404 or no hits; a control query returned stable-list mail. |
| 5 | Semcode was unavailable. Used `git grep`, Kconfig, and source
inspection to enumerate the 12 probe callers, trace legacy machine
registration and ALSA capture, and compare neighboring entries. |
| 6 | Verified the target file matched `HEAD`, checked recent history
and model-name searches, ran the clean-apply check, and compiled the
patched translation unit in isolation. Two archive build-error hits
referred to a different CI merge, `d986a3c94d54`; the local patched
object compiled successfully. |
| 7 | Read the relevant `MAINTAINERS` entries and the last 20 path-
limited AMD ASoC commits. |
| 8 | Cross-checked the reporter’s PCI revision, DMI fields, capture
samples, and post-patch device selection against the local probe
conditions. The hardware retest was on the reporter’s Ubuntu build.
Runtime behavior on a physical 83Q6 running this exact checkout remains
unverified. |
| 9 | Compared the evidence with the checkout’s stable rules.
`checkpatch.pl` reported zero errors and zero warnings. |

**YES**

 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index 22ab20802f995..841c94824efdf 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -65,6 +65,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "83HN"),
 		},
 	},
+	{
+		/* Lenovo Legion 5 15AGP11 (ACP 7.0) */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83Q6"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC"),
-- 
2.53.0

