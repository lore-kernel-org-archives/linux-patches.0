Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874144;
	b=3BUF8/I67A7FUcQ31xy5wTMDOqN9ET5zfjoWLjME9UEpiXx669i3pPrlDJkwQvKcCqh6
	 /7vDiv0QbUv4TFjEw7oTsejya8cKs7T+7VyHzrg5j2id6N4KRkJFwKMELDfT43t9vchvO
	 w2lc4JzuvR3y7zKI6OsT6Kg9JjdrsmChJ5zV7HugRtzWc69M0kpt3+H4KSO5PFPL2YIFr
	 SighsRTEezqntwD7/tVZ9oZo71brGeNSmh4bH1vK1uZoz9idhWzqiVm4II0GPHFEKROw7
	 x4NhHnsmlsJJ3fMtDAgT830DcyfkhCShA/gaCcrD0rrkmnsWK9HmHEtnVaqFQnWAjZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5ar7r6Bw2bNL04WC/Oef8uU+e4iHIqmduxWqxjcA7HE=;
	b=5ZjyNBTQSfenVDZO3hJ8qgGRXgKjUNKCrm2LHDP6ctIv5Y3XMX3yMBMWEjMEcYtP9s8z
	 5NZ7npeXueTQpZ7QYOwY0d+BCHpKySnz9xpAzlRA/0cL5eOEFjy+sbWONaiOCYQJOXIpt
	 /6r/BmzQa9jIpucThrh3WkCkBqS2nUSpBmi21V54dwJwmOnRnbPJ9uYddbHujTa4Yuzt/
	 L3tvW8IXlxKEzn7y+Ew9MM+7WOubfUdSRyVXzLQpUxXFwxCsrHQI+hdocxH+yUiK0aAKh
	 ro4VT9sBFOOqnWrAedyWqm5W202LiGlZJAyf+fUBLHf3JIIrgH9lmXQ2v8ThDFHF5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5c90PDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E9360EB262;
	Mon, 21 Dec 2026 17:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5c90PDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38001F000E7;
	Mon, 21 Dec 2026 17:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874144;
	bh=5ar7r6Bw2bNL04WC/Oef8uU+e4iHIqmduxWqxjcA7HE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m5c90PDFtFuxSpGtBt91ri+q2aTceNDNRZjlNnBS7dwSbLWRjbgIq30cFgOxdSNwx
	 XJZnI49rF37xmL6pZ3b56LQEyDHakjc5Eazozy9pMFnqx3KxYZ1J5trTzlphI6xsim
	 2Y0C/7hHxxbzpbjshLKVsW0Yp6u2Ao4v/Q//+n1hRAy3ufREIfhxGeDI4Tl/XXGS7u
	 W71Y7zSy+bYNiwQAaFKkyiV1f4mYL1eF5OV+siaArmoaLcTEs3xnvG+WmukMERbymw
	 D4FyOmU7vmPvSBmqqRqzc/dWqIedZ2S5SSnfTtwbIX1BJGZkucrGVnTbFcVhbGcDCU
	 M6t+mPFFERooQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Viacheslav-Illia Detsyk <detsykvyacheslav@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: yc: Add DMI quirk for Acer Nitro AN16-41
Date: Mon, 21 Dec 2026 11:56:57 -0500
Message-ID: <20261221171316.1184659-502-sashal@kernel.org>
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

From: Viacheslav-Illia Detsyk <detsykvyacheslav@gmail.com>

[ Upstream commit 05998d64426a8f245f267bafee434d8cb00a5cb6 ]

The built-in digital microphone on the Acer Nitro AN16-41 does not work
with the stock driver on the tested system. Adding a DMI override enables
the ACP6x microphone card and allows recording.

Add the board vendor and product name to yc_acp_quirk_table so the existing
ACP6x driver can register the microphone card on this model.

Signed-off-by: Viacheslav-Illia Detsyk <detsykvyacheslav@gmail.com>
Link: https://patch.msgid.link/20261105151839.13524-1-detsykvyacheslav@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `05998d64426a8` to the checked-out Linux v7.3.6 tree.** The
Acer Nitro AN16-41 lacks the DMI entry that selects its built-in
microphone card. The author verified on hardware that the card was
absent before the change and captured clear speech afterward. The seven-
line upstream commit applies cleanly to this checkout, and the patched
machine-driver object builds with `W=1`. [Original submission and
hardware test](https://lore.kernel.org/all/20261105151839.13524-1-
detsykvyacheslav@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | The subsystem is `ASoC: amd: yc`. The verb is “Add.” The stated
intent is to select the existing ACP6x microphone card on the Acer Nitro
AN16-41. |
| 1.2 | The complete trailers are `Signed-off-by: Viacheslav-Illia
Detsyk <detsykvyacheslav@gmail.com>`, the submission link, and `Signed-
off-by: Mark Brown <broonie@kernel.org>`. There are no other trailers.
[Commit Link trailer](https://patch.msgid.link/20261105151839.13524-1-
detsykvyacheslav@gmail.com) |
| 1.3 | The author reports that the built-in digital microphone cannot
record with the stock driver on the tested laptop. The missing board-
vendor/product match prevents the existing driver from selecting the
card through DMI. The commit body gives no affected-version range or
firmware trace. |
| 1.4 | The subject describes a table addition, but the body explicitly
identifies the lost function and its restoration. This is a hardware bug
fix. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, seven insertions, zero deletions. The only
changed object is `yc_acp_quirk_table` in
`sound/soc/amd/yc/acp6x-mach.c`. No function changes. |
| 2.2 | Before the patch, the Nitro entries at the insertion point
recognize ANV15-41 and AN17-41. Afterward, a board vendor containing
`RB` and a product name containing `Nitro AN16-41` also select
`&acp6x_card` during machine-driver probe. |
| 2.3 | The mechanism is a missing hardware quirk. When probe reaches
the DMI lookup without a card selected, a miss leads to `-ENODEV`. The
new match supplies the card used by the existing registration call.
[Local probe](file:///unused) |
| 2.4 | Regression risk is low. Both DMI fields must match, and the
entry uses the same card as the adjacent Nitro models. `DMI_MATCH` uses
substring matching, so a firmware product name with a suffix can also
match. [DMI matching implementation](/home/sasha/linux-
cve/drivers/firmware/dmi_scan.c:847) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the table and lookup to `fa991481b8b22`, first
present in v5.16. The neighboring ANV15-41 and AN17-41 entries came from
`7186b81807b4a` and `22728415a9cc8`. Those commits date the mechanism
and neighboring entries. The first kernel release on which an AN16-41
user experienced the failure is unverified. |
| 3.2 | There is no `Fixes:` target to investigate. The evidence
identifies an omitted model match. |
| 3.3 | Recent local file history includes the AN17-41 internal-
microphone quirk and other model-specific additions. An upstream
cleanup, `cf09d02dc0c49`, removed duplicate entries elsewhere in the
table. The AN16-41 change works independently of it. |
| 3.4 | The author search found this candidate as Detsyk’s only commit
under `sound/soc/amd` in the inspected upstream history. `MAINTAINERS`
identifies Vijendar Mukunda as AMD ASoC maintainer, Venkata Prasad
Potturu as reviewer, and Mark Brown as an ASoC maintainer. |
| 3.5 | The patch references only the existing DMI fields, table, and
card. File-history searches and the local application and compilation
checks found no missing prerequisite. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `-a` found one v1.
The retrieved thread contains the submission and Mark Brown’s acceptance
reply, with no objection, requested revision, or stable nomination.
[Maintainer reply](https://lore.kernel.org/all/179422141209.3711751.4109
815932235536585.b4-ty@b4/) |
| 4.2 | `b4 dig -w` and the message headers confirm the patch went to
Mukunda and Brown, with Potturu, Liam Girdwood, `linux-sound`, and
`linux-kernel` copied. Brown’s reply confirms acceptance. The recipients
supplied no separate review or test trailers. |
| 4.3 | The author tested upstream machine-driver sources against Ubuntu
`7.0.0-38-generic` headers with Ubuntu PCI/DMA drivers. Without the
entry the card was absent. With it, the author recorded ten seconds
through PipeWire and verified clear speech by listening. Suspend/resume
and shutdown/startup also worked with the quirk in the installed Ubuntu
driver. Those power-cycle tests did not cover the newly built module.
[Hardware test details](https://lore.kernel.org/all/20261105151839.13524
-1-detsykvyacheslav@gmail.com/) |
| 4.4 | The submission is a standalone patch. Brown’s reply identifies
it as `[1/1]`, and the author/subject search found no companion ASoC
patch. |
| 4.5 | The stable-list model search returned Realtek headset-microphone
context and release mail. I found no stable-specific nomination or
objection concerning this ACP6x internal-microphone change. [Stable-list
search](https://lore.kernel.org/stable/?q=AN16-41) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No function is added or modified. `acp6x_probe()` is the sole
consumer of the changed table. |
| 5.2 | In PDM mode, `snd_acp6x_probe()` registers the `acp_yc_mach`
platform device. The platform driver binds it and invokes
`acp6x_probe()`. The lookup runs during device initialization. [PCI
registration](/home/sasha/linux-cve/sound/soc/amd/yc/pci-acp6x.c:240) ·
[Machine-driver binding](/home/sasha/linux-
cve/sound/soc/amd/yc/acp6x-mach.c:998) |
| 5.3 | `acp6x_probe()` checks the firmware properties, calls
`dmi_first_match()`, retrieves the selected card, and passes it to
`devm_snd_soc_register_card()`. A successfully evaluated `_WOV` of zero
returns `-ENODEV` before the lookup. The quirk preserves that firmware
decision. [Probe implementation](/home/sasha/linux-
cve/sound/soc/amd/yc/acp6x-mach.c:940) |
| 5.4 | The card has one capture-only `DMIC capture` link connecting the
PDM DMA driver to `dmic-codec`. An ordinary recording application
encounters the result of probe through the available capture device. The
author’s PipeWire test verified that path on hardware. [Capture
link](/home/sasha/linux-cve/sound/soc/amd/yc/acp6x-mach.c:31) |
| 5.5 | Both adjacent Nitro quirks use board vendor `RB`, a model-
specific product string, and `&acp6x_card`. A before/after table check
selected the new card for AN16-41, preserved both neighboring matches,
and rejected the tested wrong-vendor and wrong-model controls. |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports **v7.3.6**, commit `1a0388846138e`.
The local driver has the card and DMI fallback but lacks the AN16-41
entry. The inspected source file matches its `HEAD` blob. |
| 6.2 | The upstream commit’s normal diff passes `git apply --check
--index` with a seven-line offset. The supplied 20-line-context
rendering fails a strict check because it includes unrelated Lenovo
entries absent locally. It passes with `-C3`. No code adjustment or
Lenovo prerequisite is needed. |
| 6.3 | The local AMD sound source and path-limited history searches
found no equivalent match. The tree does have an AN16-41 Realtek quirk
for a **headset** microphone. That entry does not register the ACP6x
built-in microphone card. [Realtek quirk](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:7369) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | AMD Yellow Carp ASoC machine driver. Criticality is
**PERIPHERAL** by affected population. For the matching laptop, the lost
function is built-in microphone capture. |
| 7.2 | The last 20 local commits under `sound/soc/amd/yc` show active
maintenance, including microphone quirks, a DMA close-path fix, and a
resume fix. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is hardware- and configuration-specific.
`CONFIG_SND_SOC_AMD_YC_MACH` depends on AMD ACP6x support and ACPI.
[Kconfig](/home/sasha/linux-cve/sound/soc/amd/Kconfig:105) |
| 8.2 | The failure occurs when the machine driver probes the affected
laptop and reaches the DMI fallback without a selected card. It requires
no recording-time race. A user with audio access encounters the missing
capture device when trying to record. |
| 8.3 | **MEDIUM** overall severity, with complete loss of the built-in
microphone on the reported system. The hardware evidence establishes
functional loss and recovery on one laptop. |
| 8.4 | **High benefit for affected users, low regression risk.** The
patch restores a demonstrated use case through an existing registration
path. The residual scope concern is firmware variants sharing both DMI
substrings. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The evidence for backporting is the before/after
hardware test, the missing local match, the established sibling quirks,
and the successful local apply and object-build checks. The limits are
the single reported laptop and lack of a recording test on this exact
checkout. I found no conflicting local fix or technical dependency.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Two-field match follows the
sibling pattern. The author verified audible capture, and the patched
local object compiled. |
| Fixes a real user-visible bug | PASS | The microphone card was absent
before the quirk on the tested laptop. |
| Important issue | PASS | An entire built-in input device is unusable.
The stable rules explicitly include hardware quirks. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| Small and contained | PASS | Seven added lines in one static table. |
| No new feature or API | PASS | Selects an existing capture card
without changing an interface. |
| Applies to the local tree | PASS | The standard upstream diff passes
the index check without edits. |

**9.3 Record:** The applicable exception is a model-specific hardware
quirk in an existing driver.

**9.4 Record:** Backport the upstream commit as written to v7.3.6.

### Verification

- **Phase 1.** Path-limited subject searches located `05998d64426a8` on
  `origin/master`. `git show` verified the authorship, message, and
  complete trailers.
- **Phase 2.** `git show --numstat --patch`, `git diff --check`, and
  inspection of the DMI implementation verified the seven-line change,
  both substring predicates, and their combined matching semantics.
- **Phase 3.** Line-range blame, path-limited file/function/author logs,
  `git show`, `MAINTAINERS`, and `git merge-base --is-ancestor` verified
  the driver history, sibling entries, maintainer roles, and presence of
  the original driver in v5.16 and local `HEAD`.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch ID
  match, revision, recipients, and two-message thread. Direct web
  fetches failed. The `b4` mbox supplied both original messages, and
  `lei` retrieved the archive search results and stable-list context.
- **Phase 5.** `git grep` and source inspection traced PCI registration,
  platform probe, DMI matching, ASoC registration, and the capture-only
  link. Five before/after DMI cases passed.
- **Phase 6.** `git describe`, Makefile version fields, blob hashes,
  ancestry and path-history checks, and both patch-context checks
  established local applicability. I applied the patch to a temporary
  copy and compiled `acp6x-mach.o` against the checkout’s prepared
  x86-64 headers with `W=1`. The resulting object contains all three
  Nitro strings. The tracked driver file remained clean.
- **Phase 7.** The AMD ASoC `MAINTAINERS` entry and the last 20 YC
  commits verified subsystem ownership and activity.
- **Phase 8.** Kconfig, the YC Makefile, the probe branches, and the
  author’s listening test support the population, trigger, and severity
  assessment.
- **Phase 9.** I checked the six criteria against the local stable
  rules, upstream ancestry, hardware report, diff, and local apply/build
  results. **Unverified:** the first affected AN16-41 release, behavior
  across all firmware variants, and runtime recording on this exact
  v7.3.6 checkout. The local test was an object build, not a hardware
  boot.

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index baaf9d0a46a97..9fe154de2ec69 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -416,6 +416,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-41"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN16-41"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

