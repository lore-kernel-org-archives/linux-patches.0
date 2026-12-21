Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873309;
	b=OM1L252cZujtqPJSyDH2ddj/JvVaGdD1Xy/iJr+f8jrVmGeWxd2TJxkBHZuDjHo3NPW0
	 KA8jxMuclzP02Wh3hjD5jMPCMKbnna8soUaiZmQaN6uzyjW89NW4bnmq5uOkgevQmhc2v
	 CI/janzEb9PiywSlSD1axn4lGx0utx59FpiNDoCZMIRrrLsE/c2hFkvu858bS64N66mAl
	 hEGFHGxHMP0gQRTII4N3LW8lngissq+JpjDfJ4J9uA3G4abtALuCat1LYLfWPqdYoisb5
	 A4yfmBcY/LYgV8sENo+Ui4NNsKQQzpufagy1STOUYmU5LQA//5kX0cbsxVDMd0btZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bDeEOIHVe5UccgAp7FuQUugY4F2n6JD80NyAFu8WKUQ=;
	b=ZFLVTCZngSbjaoQImyGuiYXQpTTQpsK27xMJy8O0oOQtv5zD8mMLuIPxPCCxLAz4H9Vf
	 GH7VI0OfMEywmOAetAxuaRTvIq9UXJby08ESVX5AvYeZseQuI+3Z9cq/APT8vwa/Wlj00
	 9kRWHE1Obgsrij/1oyJQh2N8Zop2h9yfsTfGI7Z6pL9ZVXvhuEM1A0g1SknYSRetTetO1
	 5J5SNfbwhzniaTPOC1oQP0Gg6RoR0rSnIm/TZjlc42acjPSzwTSnS5H+V2uQLcfqPllBX
	 RfTpPyhLGIcQ43y9krRpt6VZ7LcIENz8ns1md1gq/EzMXDcrU9gDcH6TrVGXcGmGFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maBRnqpd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EC0606A645;
	Mon, 21 Dec 2026 17:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maBRnqpd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418011F000DD;
	Mon, 21 Dec 2026 17:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873309;
	bh=bDeEOIHVe5UccgAp7FuQUugY4F2n6JD80NyAFu8WKUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=maBRnqpdubH9PkZhOniwQwFUldsrSn0jT5ziairEM2A0fAPphhR+1XDU3OFxzh8vW
	 65djUMMQhl4qHYgiN3NwKL8Qk3QYmSBvaXI3bSVXcILNepCghKwEpoJj63ozxMlIgT
	 1OW9W3tfOXhVMWvCSljZlBfMnCDzEcm6QP3kP4o6ig6nu1zjYUcxcJLSblLuo7d7Zf
	 0ULw5ePmzd0d9bEy1Dq9I6WRlvO/hStqKtDxvNR9jW12uSRYHtwJwtVHvR2Gh8pn7k
	 f1/PMRujJ7o3Mvtlv/Slish4+iYo8T1B7FKO44Zk2ORinw3D0DP33aTmSx3P+1whth
	 wixr19CCGpCDw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stefan Binding <sbinding@opensource.cirrus.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Correct Boost values for several laptops with overridden ACPI
Date: Mon, 21 Dec 2026 11:49:36 -0500
Message-ID: <20261221171316.1184659-61-sashal@kernel.org>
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

From: Stefan Binding <sbinding@opensource.cirrus.com>

[ Upstream commit 2aa774d278af74143e979ceaafe2f5dad9aba06f ]

Four laptops have incorrect Peak Boost values:
- 103C8CDD
- 103C8CDE
- 103C8E60
- 103C8F07

Update the values to the correct settings.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
Link: https://patch.msgid.link/20261118120932.61495-1-sbinding@opensource.cirrus.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2aa774d278af` to the checked-out **v7.3.6** tree for
`103C8CDD` and `103C8CDE`. Both boards have an active CS35L41 override
that programs the wrong boost-converter peak current. The correction is
4000 mA for each. The other two upstream board entries are absent from
this driver table. The [two-row backport](/tmp/cs35l41-stable-
review.zF1fhro8/cs35l41-7.3.6.patch) passes `git apply --check --index`
against the checkout.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `ALSA: hda:
  cs35l41` and the action as “Correct.” The stated intent is to correct
  peak boost values on four laptops with overridden ACPI properties.
- **1.2 Record:** The complete trailers are `Signed-off-by: Stefan
  Binding <sbinding@opensource.cirrus.com>`, the `Link` to the
  submission, and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`,
  or stable `Cc` trailers. [Original submission](https://patch.msgid.lin
  k/20261118120932.61495-1-sbinding@opensource.cirrus.com)
- **1.3 Record:** Binding identifies incorrect settings for four
  specific board IDs. The message gives no audible symptom, hardware
  measurement, crash, reproducer, or affected version.
- **1.4 Record:** This is an explicit hardware configuration fix. The
  diff changes the values the author identifies as incorrect.

### Phase 2 — Diff analysis

- **2.1 Record:** `git show --numstat` reports four insertions and four
  deletions in `sound/hda/codecs/side-codecs/cs35l41_hda_property.c`.
  All edits are in `cs35l41_config_table[]`. No function changes.
- **2.2 Record:** The upstream diff makes the following changes. The
  last row also loses a stray leading space.

| ACPI subsystem ID | Upstream change | Verified override in v7.3.6 |
|---|---:|---|
| `103C8CDD` | 4100 → 4000 mA | Present at 4100 mA |
| `103C8CDE` | 3900 → 4000 mA | Present at 3900 mA |
| `103C8E60` | 4000 → 3500 mA | Absent |
| `103C8F07` | 3900 → 4000 mA | Absent |

- **2.3 Record:** The edited field is `boost_peak_milliamp`. Both old
  local values pass the driver's range check, so probe can succeed while
  programming a limit 100 mA too high on one board and 100 mA too low on
  the other. [Field and local rows](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda_property.c:29) ·
  [Register programming](/home/sasha/linux-
  cve/sound/soc/codecs/cs35l41-lib.c:1060)
- **2.4 Record:** The adapted diff changes only those two integer
  literals. Both replacements are representable exactly in the
  hardware's 50 mA steps. The board-specific electrical targets come
  from Binding's submission. [CS35L41 binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/sound/cirrus,cs35l41.yaml:42)

### Phase 3 — Git history

- **3.1 Record:** `git blame` and `git show` trace both local values to
  `33e5e648e631`. Release-tag inspection found them absent at v6.8 and
  present at v6.9-rc1. `git merge-base --is-ancestor` confirms the
  introducing commit is in local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. A path-limited
  history search across the old and current filenames found no
  intervening correction to either local value.
- **3.3 Record:** The local file history includes the directory move
  `6014e9021b28`, the separate HP Dragonfly boost-type fix
  `6389dbd5c4a2`, and Lenovo quirks. Upstream, `e72cc359a603` introduced
  the `103C8E60` override at 4500 mA and `85ef6509bfc1` introduced
  `103C8F07` at 3900 mA. `e0f6c0c60adc` subsequently changed `103C8E60`
  to 4000 mA and changed only indentation on the `103C8F07` row. All
  three commits failed the ancestry test against local `HEAD`.
- **3.4 Record:** The property file credits Binding as its author. Path-
  limited author history confirms he added the original local entries
  and contributed other CS35L41 board fixes. `get_maintainer.pl`
  identifies Takashi Iwai and Jaroslav Kysela as sound maintainers.
- **3.5 Record:** The two local corrections need no prerequisite. Each
  replaces an existing upstream-identical row. The later commits account
  for the two inapplicable edits.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 2aa774d278af` matched the submission by
  exact patch ID. `b4 dig -a` found one revision, v1. The thread
  retrieved with `b4 dig -m` contains the patch and Iwai's reply
  accepting it. There was no objection, revision request, or stable
  nomination in that thread. [Patch](https://patch.msgid.link/2026111812
  0932.61495-1-sbinding@opensource.cirrus.com) · [Maintainer
  reply](https://lore.kernel.org/linux-sound/87pkw2wb2v.wl-
  tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` lists Binding, Kysela, Iwai, `linux-
  sound`, `linux-kernel`, and the Cirrus patches list. Iwai replied. The
  thread records no independent hardware test.
- **4.3 Record:** The commit's link leads to the patch submission. A
  November lore search for CS35L41 and “Peak Boost” returned the
  submission and its reply. A separate user report, affected-user count,
  and playback symptom remain unverified.
- **4.4 Record:** The submission is a single patch. An author-and-
  subsystem archive search also found separate suspend/resume work. The
  matching thread and diff establish no dependency on that series.
- **4.5 Record:** Direct web retrieval failed, raw HTTP requests
  encountered access errors, and a `lei` query timed out. A subsequent
  successful archive search returned “No results found” on the stable
  list for the patch subject and for a November search on the four IDs.
  A control query on the same archive returned results.

### Phase 5 — Code semantics

- **5.1 Record:** No functions were edited. The changed table's reader
  is `generic_dsd_config()`, identified by source search.
- **5.2 Record:** `cs35l41_hda_read_acpi()` calls
  `cs35l41_add_dsd_properties()`. Its model table maps `CSC3551` plus
  either local subsystem ID to `generic_dsd_config()`. When the override
  succeeds, the driver bypasses firmware `_DSD` parsing. [Model
  matches](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda_property.c:512) · [ACPI
  handling](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda.c:1938)
- **5.3 Record:** For internal boost, `generic_dsd_config()` copies the
  field into `hw_cfg->bst_ipk`. `cs35l41_hda_apply_properties()` calls
  `cs35l41_init_boost()`, which passes it to `cs35l41_boost_config()`
  for encoding and a masked write to `CS35L41_BSTCVRT_PEAK_CUR`.
  [Configuration copy](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda_property.c:350) · [Boost
  initialization](/home/sasha/linux-
  cve/sound/soc/codecs/cs35l41-lib.c:1140)
- **5.4 Record:** The I²C and SPI probe functions call the common HDA
  probe. The local Realtek fixup for these two boards selects two I²C
  amplifiers. The incorrect value is reached during normal device
  initialization, without a userspace action. [Board
  fixup](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:3821) ·
  [Probe applies properties](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda.c:2052)
- **5.5 Record:** Nearby HP entries already use 4000 mA with the same
  inductor and capacitor values. This confirms the setting is supported.
  The evidence for choosing it on these two IDs is the vendor author's
  correction. [Nearby configurations](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda_property.c:78)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile agrees. `git grep` found both affected
  local rows and both model matches. The other IDs do appear in the
  Realtek codec table, but neither has a CS35L41 current override in
  this checkout. [CS35L41 rows](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda_property.c:86) · [Realtek
  board table](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:7837)
- **6.2 Record:** `git apply --check` rejected the full upstream diff
  because rows in its hunk are missing here. I generated a two-row diff
  from the exact upstream replacements, checked it against the working
  tree and index, and applied it to a temporary copy. The resulting file
  matched the expected contents byte for byte. [Verified
  backport](/tmp/cs35l41-stable-review.zF1fhro8/cs35l41-7.3.6.patch)
- **6.3 Record:** Path-limited history searches and inspection of `HEAD`
  found no equivalent current correction. The reviewed source file
  matches `HEAD`.

### Phase 7 — Subsystem and maintainers

- **7.1 Record:** **Peripheral.** This is the ALSA HDA side-codec driver
  for a Cirrus smart amplifier. The local Realtek table identifies
  `103C8CDD` as HP Spectre and `103C8CDE` as HP OmniBook Ultra Flip
  Laptop 14t. Those are the model names supported by this checkout.
  [Local model names](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:7837)
- **7.2 Record:** The last 20 path-limited side-codec commits show
  active maintenance, including CS35L41 probe cleanup and TAS2781 fixes.
  Blame establishes that the two current settings themselves are
  longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The local impact is limited to the two matching board
  IDs with the CS35L41 HDA driver enabled. The driver Kconfig and
  Realtek fixups confirm the relevant I²C configuration.
- **8.2 Record:** A successful amplifier probe on either matching board
  selects the value deterministically. The value is a static board
  property. No direct unprivileged control of it was identified in the
  traced path.
- **8.3 Record:** **Medium hardware-correctness issue.** I compiled the
  local configuration table and boost-programming function with a mock
  register map. The original code wrote `0x42` for `103C8CDD` and `0x3e`
  for `103C8CDE`. With the backport, both wrote `0x40`, the encoding of
  4000 mA. Physical measurements, audible effects, and hardware damage
  are unverified.
- **8.4 Record:** The benefit is a demonstrably corrected register
  setting on two supported boards. Regression risk is low because the
  patch changes two board-specific constants through an existing, tested
  encoding path. The hardware test gap limits what can be claimed about
  the listening experience.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting is the two live, incorrect
  overrides, the original driver's author's correction, maintainer
  acceptance, and the verified register writes. The upstream diff needs
  a small adaptation. Physical validation and the user-visible severity
  remain open.
- **9.2 Record:** I checked the requested criteria against the local
  stable rules, which explicitly include hardware quirks and allow
  adjusted backports. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact upstream replacements.
Before-and-after register test passed with mocked I/O. Physical hardware
testing is unverified. |
| Fixes a real bug | PASS | The normal probe path programs the two
incorrect current limits. |
| Important issue | PASS | A board-specific boost-converter current
limit is a hardware operating parameter covered by the quirk rule. |
| Small and contained | PASS | Two insertions and two deletions in one
local data table. |
| No new features or APIs | PASS | Only existing integer initializers
change. |
| Applies to the local tree | PASS | The supplied two-row backport
passes the index and working-tree application checks. |

- **9.3 Record:** The applicable exception is a hardware-specific
  correction to an existing driver quirk.
- **9.4 Record:** Carry the two 4000 mA replacements on v7.3.6. They
  correct every affected override present in this checkout without
  requiring the later board-support commits.

**YES**

 sound/hda/codecs/side-codecs/cs35l41_hda_property.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index 46744457b8550..2dabc8dc9a7e6 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -83,18 +83,18 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "103C8C4F", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8C50", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8C51", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
-	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
-	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E11", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E12", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E13", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E3A", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E3B", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
-	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3500, 24 },
 	{ "103C8E61", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E62", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8E75", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
- 	{ "103C8F07", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8F07", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "103C8F57", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "104312AF", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
 	{ "10431433", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
-- 
2.53.0

