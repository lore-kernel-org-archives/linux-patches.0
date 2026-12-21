Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874654;
	b=bYVjaquVwI/jL8ufCs+nF2QoUsWsPpHVPC7RTyJ3aFcgeHTqPiqRSQHUGnMhukmpVgh5
	 l/DYJLb1W19OcruXhHCiZztsbnwn9YT5Sfsf+j0CK+vv+/dRpZ//fUAkXe8wJQkUpldej
	 R6oFYGrPGA6YY6TZ+68BpHZITi4rvRx/VFeCR9nquRpz1Pl1gjBhtiwehH8zKrqajGiRX
	 MUBNG8Opv2TRMzSrZzM105NQVDnsEqmbuQuZo4Qq18ezoriuCesEaqC61U1UzQBoLY0uw
	 HOoks9AUNCBMeHGWmzjC8uR+eUCuPgMzZuA+XYolGH6CI4foiUIXmieZOPI1zXShHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Fbb/yTG1tcTAbTesH8CtRpkKA0YiHo43UNkyhzWaWsA=;
	b=ZJsgHx+om8iYJS37uOZMQEOzssPpGk5VPHYHSj42GIe1RjLy0yY7yhCX9Rb4MJru7AVu
	 NaRiN3WWnjVL7KSr1w295YA0BIDeO4iIHL3QgJqw6nufojOodEp9qyLH1/T04FavAdI+V
	 3rwO9CgWFYJY+HV8SKhkLq+Hsvgm/KTncc/3s37lWarCNSzKwIZWEUCOTs52O0DjA7HSw
	 5SwhZCBJx7QD6AuCm2p/fulSVenCRPrvFZnKTy0ZhaobOsP+YozahIswGH337kU0FiF8j
	 Q334XvlaHhwiiYJs6kqjPms1eICXL2FQCrwSxSJ7KyoHKkL8csQsDTJ7gqtF4tbKOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVqak4PX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B558460B27F8;
	Mon, 21 Dec 2026 17:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVqak4PX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CC01F000DA;
	Mon, 21 Dec 2026 17:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874654;
	bh=Fbb/yTG1tcTAbTesH8CtRpkKA0YiHo43UNkyhzWaWsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JVqak4PXMNSV77Het4WrBbn891I5oqB14p6q8qqU/Kq/H5XhhynuuDhGMiM2kzpdB
	 YobtPtXay6gTNqTSymOniLKfa5S6N7ZzrBzD72PqOXTVsEcTHF6igRbF5Yaz3RDAls
	 qn8lNpwM0JgteBq4fzIg+8mMLiM9bFemKMGosuNteZoRu9+oRpE4ynoKnr+Gq6jAcE
	 1gQQ2VJeZ/Ai8iTlXp01RVVcxz1R8vebQ/z2Yp0xjaPkA3+b024REN1ZBT1UiSvEL/
	 noEagE0JPLYSspSG1rSAfAoiUa/fgWUb8RAvmtpDlKiSk+kmxeXjos9PkwaMNZOe/9
	 +0gfw+/E1KLqQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	james.schulman@cirrus.com,
	david.rhodes@cirrus.com,
	tanureal@opensource.cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: cs43130: Power the playback path down when the stream closes
Date: Mon, 21 Dec 2026 12:01:42 -0500
Message-ID: <20261221171316.1184659-787-sashal@kernel.org>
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

From: Olivier Louvignes <olivier@mgcrea.io>

[ Upstream commit ef53f23c065dff0e593b6e6fc62cbc543074d1dd ]

With use_pmdown_time set, DAPM keeps the playback path powered and
unmuted for pmdown_time after a stream closes, and the DAC plays
whatever its serial port carries meanwhile: on a HiBy R1 (CS43131 on an
Ingenic X1600 I2S controller), white noise once a stream stops. Drop it
from both component drivers, so that the path powers down as the stream
closes.

Suggested-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Link: https://patch.msgid.link/20261106214230.17417-1-olivier@mgcrea.io
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `ef53f23c065d` to the checked-out **Linux v7.3.6** tree. Both
codec descriptions request delayed power-down here. Removing that
request fixed audible white noise after playback closed on the
reporter’s HiBy R1. The exact patch applies cleanly, and the patched
codec object compiles locally. The main trade-off is that a rapid reopen
can now incur a full DAC power-up on some chips. [Hardware test and
original submission](https://lore.kernel.org/all/20261106214230.17417-1-
olivier@mgcrea.io/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ASoC / cs43130**, action **power down**. Shut down the
playback path when the stream closes. |
| 1.2 | `Suggested-by` and `Reviewed-by` both name Charles Keepax
`<ckeepax@opensource.cirrus.com>`. The two `Signed-off-by` trailers name
Olivier Louvignes `<olivier@mgcrea.io>` and Mark Brown
`<broonie@kernel.org>`. The remaining trailer is `Link`. There is no
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
[Commit](https://git.kernel.org/broonie/sound/c/ef53f23c065d) · [Link tr
ailer](https://patch.msgid.link/20261106214230.17417-1-
olivier@mgcrea.io) |
| 1.3 | The author reports white noise after playback stops on a HiBy R1
with a CS43131 and Ingenic X1600 I²S controller. The powered, unmuted
DAC continues to play what its serial input carries during the delay.
The commit body gives no kernel version or crash trace. |
| 1.4 | This is an explicit audio correctness fix. The observed failure
is unwanted output after the application has finished playback. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `sound/soc/codecs/cs43130.c`, **0 additions, 2 deletions**. The
only modified objects are `soc_component_dev_cs43130_digital` and
`soc_component_dev_cs43130_analog`. No function body changes. |
| 2.2 | Each hunk removes `.use_pmdown_time = 1` from one static
initializer. The field then defaults to zero. On normal playback
teardown, ASoC can send the stop event immediately if no other component
on the runtime requests the delay. |
| 2.3 | The bug is a hardware power-sequencing policy error. The
existing `cs43130_pcm_event()` already sets the PCM mute bits before
power-down. The patch makes that sequence run when playback is torn down
on the affected link. [PCM mute sequence](/home/sasha/linux-
cve/sound/soc/codecs/cs43130.c:1267) · [ASoC stop
decision](/home/sasha/linux-cve/sound/soc/soc-dapm.c:4681) |
| 2.4 | The change uses the driver’s existing per-chip register
sequences. Its material regression risk is more frequent power cycling
across short gaps between streams. ASoC documents pop suppression
between tracks as the reason for the delay. [Delayed-work
rationale](/home/sasha/linux-cve/sound/soc/soc-core.c:425) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | The delayed behavior dates to the original driver,
`8f1e5bf9b440`, first released in v4.14. Its legacy codec descriptor
left `ignore_pmdown_time` clear. Blame attributes today’s analog flag to
`97b566066ffc`, which preserved that behavior during the v4.17 component
conversion. The digital copy came from `839e231a53b8`, which split the
descriptors in v6.12. All three commits are ancestors of local `HEAD`. |
| 3.2 | No `Fixes` target was supplied. The introducing driver,
conversion, and descriptor split were verified directly. |
| 3.3 | Recent local file history includes `e6eb5e269d88` for mutex
guards and `910714d4e79b` for I²C initializers. Neither changes the
playback-delay decision. The submitted v3 is standalone. |
| 3.4 | Louvignes also submitted CS43130 clock-reference and frame-
layout changes, `9c4dc9a07388` and `132ac7e51e25`. `MAINTAINERS` lists
David Rhodes and Richard Fitzgerald for Cirrus audio codecs, and Liam
Girdwood and Mark Brown for ASoC. [Cirrus entry](/home/sasha/linux-
cve/MAINTAINERS:6245) · [ASoC entry](/home/sasha/linux-
cve/MAINTAINERS:25662) |
| 3.5 | No prerequisite is needed. In particular, `9c4dc9a07388`
addresses clock accounting during `hw_params` and `hw_free`. The
candidate only changes the component flags, and it applies and compiles
against the local source without that clock patch. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v3 by patch ID. `-a` returned v3 alone.
Following the author’s earlier submission recovered v1 and v2 under
their previous title. Brown requested a rebase of v1. In v2, Keepax
raised a concern that a new `mute_stream()` callback might bypass chip-
specific mute sequences and suggested removing `use_pmdown_time`. He
reviewed the resulting v3. I found no later revision or objection to v3
in the retrieved discussion. [v1 thread](https://lore.kernel.org/all/202
61023152722.15912-2-olivier@mgcrea.io/) · [Keepax’s v2 review](https://l
ore.kernel.org/all/at9rdZn3HA84d1iA@opensource.cirrus.com/) · [v3 review
](https://lore.kernel.org/all/avGZLYM7b8EOt5p+@opensource.cirrus.com/) |
| 4.2 | `b4 dig -w` confirmed that Brown, Girdwood, Rhodes, Fitzgerald,
Keepax, `linux-sound`, and the Cirrus patches list received v3. Keepax
supplied the review, and Brown supplied the maintainer sign-off. |
| 4.3 | Louvignes tested the final change on the R1. He reported that
the noise disappeared, codec bias returned to standby within **0.5
seconds**, and a stream restarted in **0.08 seconds**. A faint power-
down pop remained. This is one firsthand hardware report. The earlier
submission names v7.3 as its test base; the final test note does not
identify an exact kernel build. [Final test results](https://lore.kernel
.org/all/20261106214230.17417-1-olivier@mgcrea.io/) · [Earlier test repo
rt](https://lore.kernel.org/all/20261023202941.87999-2-
olivier@mgcrea.io/) |
| 4.4 | The earlier two-patch series addressed two audible failures.
Patch 1 corrected clock accounting after rejected hardware parameters
and concerned noise **during** playback. Patch 2 evolved into this
standalone fix for noise **after close**. [Earlier series](https://lore.
kernel.org/all/20261023202941.87999-1-olivier@mgcrea.io/) |
| 4.5 | I found no stable nomination or stable-specific objection in the
retrieved threads or search results. Some targeted archive requests
failed, so the stable-list search is not exhaustive. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The two component descriptors are the complete change. The
relevant consumers are the codec’s I²C probe and ASoC’s runtime power-
down decision. |
| 5.2 | `cs43130_i2c_probe()` registers the analog descriptor for
CS43130/CS43131 and the digital descriptor for CS43198/CS4399.
`snd_soc_dapm_stream_stop()` consults
`snd_soc_runtime_ignore_pmdown_time()` during playback teardown. [Probe
selection](/home/sasha/linux-cve/sound/soc/codecs/cs43130.c:2611) ·
[Runtime check](/home/sasha/linux-cve/sound/soc/soc-pcm.c:390) |
| 5.3 | A zero timeout or link-level override already bypasses the
delay. Otherwise, **any** component requesting it keeps it in effect.
ASoC either queues delayed work or sends `SND_SOC_DAPM_STREAM_STOP`
immediately. DAPM then updates widget power and runs the codec’s
existing mute sequence when the PCM widget powers down. [Stop
branches](/home/sasha/linux-cve/sound/soc/soc-dapm.c:4681) · [PCM
widget](/home/sasha/linux-cve/sound/soc/codecs/cs43130.c:1423) |
| 5.4 | A verified ordinary PCM path is `snd_pcm_release()` →
`snd_pcm_release_substream()` → `do_hw_free()` → `soc_pcm_hw_free()` →
`__soc_pcm_hw_free()` → `soc_pcm_hw_clean()` →
`snd_soc_dapm_stream_stop()`. This occurs on final release of a
configured playback substream. An application with access to the PCM
device can reach it through normal use. [ALSA
release](/home/sasha/linux-cve/sound/core/pcm_native.c:2776) · [ASoC
hardware cleanup](/home/sasha/linux-cve/sound/soc/soc-pcm.c:1127) |
| 5.5 | Nearby Cirrus drivers make different choices. CS4349 requests
the delay; CS42L42 omits it. The evidence supports changing the
CS43130-family driver specifically. [CS4349](/home/sasha/linux-
cve/sound/soc/codecs/cs4349.c:251) · [CS42L42](/home/sasha/linux-
cve/sound/soc/codecs/cs42l42.c:589) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
Both active opt-ins are present. The local ASoC default timeout is
**5,000 ms**. [Digital descriptor](/home/sasha/linux-
cve/sound/soc/codecs/cs43130.c:2402) · [Analog
descriptor](/home/sasha/linux-cve/sound/soc/codecs/cs43130.c:2418) ·
[Timeout default](/home/sasha/linux-cve/sound/soc/soc-core.c:67) |
| 6.2 | `git apply --check --cached --verbose` accepted both upstream
hunks with a 14-line offset. The indexed driver blob matched `HEAD`. A
temporary copy of the patched codec compiled with `W=1` against the
checkout’s generated headers. No backport adjustment was necessary. |
| 6.3 | Both flags and the delayed-stop branch remain in the local
source. Path-limited history and inspection of the local DAI operations
found no equivalent fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL**, a Cirrus ASoC codec driver. The patch changes
one hardware family’s playback behavior. |
| 7.2 | The 20 most recent commits under `sound/soc/codecs` show active
maintenance, including power-down GPIO and runtime-PM fixes. The CS43130
file’s own history shows the delayed behavior substantially predates
that activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is hardware- and configuration-specific.
`CONFIG_SND_SOC_CS43130` depends on I²C. Four chip IDs use the edited
descriptors. The audible failure and successful fix were verified on the
**CS43131**. [Kconfig](/home/sasha/linux-
cve/sound/soc/codecs/Kconfig:1102) · [Hardware report](https://lore.kern
el.org/all/20261106214230.17417-1-olivier@mgcrea.io/) |
| 8.2 | The reported trigger is ordinary playback close while the serial
input carries audible noise during the power-down delay. No special
privilege beyond access to the PCM device is required. The frequency on
other boards is unverified. |
| 8.3 | **MEDIUM** severity. The hardware report describes loud unwanted
output during a routine playback operation. The author directly verified
that the final patch eliminated the post-close noise. |
| 8.4 | **High benefit on the reported device, with a bounded but
material timing risk.** A quick reopen can incur a full power cycle that
ASoC previously could cancel. On CS43130 and CS4399, the existing PCM
power-down sequence sleeps **130 ms**, and DAC power-up includes a
**1,000 ms** sleep. The R1’s measured restart time applies only to its
CS43131. The trade-off favors the fix given the confirmed audio failure,
successful device test, and reuse of the reviewed power sequence. [PCM
power-down](/home/sasha/linux-cve/sound/soc/codecs/cs43130.c:1267) ·
[DAC power-up](/home/sasha/linux-cve/sound/soc/codecs/cs43130.c:1332) ·
[Cancellation on prepare](/home/sasha/linux-cve/sound/soc/soc-
pcm.c:1072) |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For:** firsthand failure and successful retest, confirmed
mechanism in v7.3.6, Cirrus review, two-line scope, clean application
and object build. **Against:** a faint residual pop on the R1 and
additional power-cycle latency on rapid reopen. **Unverified:** audible
behavior on the other three chips, an independent hardware run on
exactly v7.3.6, and exhaustive stable-list history. |
| 9.2 | **1. Correct and tested — PASS**, supported by the runtime logic
and the author’s v3 hardware test. **2. Real user bug — PASS**, white
noise after close. **3. Important issue — PASS**, a directly observed
audio malfunction of medium severity. **4. Small and contained — PASS**,
two deletions in one driver. **5. No new feature or API — PASS**,
existing component policy only. **6. Local applicability — PASS**, both
hunks apply and the patched object builds. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 | This qualifies as a hardware-specific playback sequencing fix
under the ordinary real-bug rule. It needs no device-ID, build, or
documentation exception. |
| 9.4 | The verified improvement on a normal playback path justifies the
backport to this checkout. |

### Verification

- **Phase 1.** Matched the supplied subject and blob IDs against `git
  show ef53f23c065d`. Checked the author, full body, and every trailer.
- **Phase 2.** Read the complete two-hunk diff and `--numstat`. Compared
  both initializers, the runtime flag test, and the codec’s mute and
  power callbacks.
- **Phase 3.** Ran line-limited `git blame`, inspected the three
  historical commits, checked their ancestry against `HEAD`, and
  compared adjacent release tags. Read path-limited file, author, and
  subject histories and the relevant `MAINTAINERS` entries.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the v1, v2,
  and v3 mailboxes and searched lore by author, subject, and stable-list
  address. Direct web fetches failed, but `b4` retrieved the original
  messages and reviews. The broad stable archive query returned no
  relevant discussion; narrower requests returned HTTP 503 or no match.
- **Phase 5.** Traced the ALSA release and hardware-free callbacks, ASoC
  stop decision, delayed worker, DAPM widget registration, codec mute
  writes, and probe chip selection. Compared the CS4349 and CS42L42
  flags.
- **Phase 6.** Verified the tag, Makefile version, driver blob, both
  local flag values, and absence of an equivalent fix. Dry-ran the exact
  diff. The first temporary object build lacked the local
  `cirrus_legacy.h` header; after copying that header from `HEAD`, `make
  W=1` produced the patched x86-64 codec object. This was an object-only
  build. The reviewed source remained unchanged.
- **Phase 7.** Inspected the latest 20 codec-subsystem commits and the
  CS43130-specific history.
- **Phase 8.** Checked the Kconfig dependency, default timeout, quick-
  reopen cancellation, chip-specific sleeps, and the author’s
  measurements. No local hardware test was performed.
- **Phase 9.** Compared the findings with the checked-out stable rules
  and verified that the candidate is in the locally available mainline
  history.

**YES**

 sound/soc/codecs/cs43130.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/codecs/cs43130.c b/sound/soc/codecs/cs43130.c
index 48d88dad4ceb0..27b9819b1c9a1 100644
--- a/sound/soc/codecs/cs43130.c
+++ b/sound/soc/codecs/cs43130.c
@@ -2399,7 +2399,6 @@ static const struct snd_soc_component_driver soc_component_dev_cs43130_digital =
 	.set_sysclk		= cs43130_component_set_sysclk,
 	.set_pll		= cs43130_set_pll,
 	.idle_bias_on		= 1,
-	.use_pmdown_time	= 1,
 	.endianness		= 1,
 	/* Don't take into account the ending analog widgets and routes */
 	.dapm_widgets		= hp_widgets,
@@ -2415,7 +2414,6 @@ static const struct snd_soc_component_driver soc_component_dev_cs43130_analog =
 	.set_sysclk		= cs43130_component_set_sysclk,
 	.set_pll		= cs43130_set_pll,
 	.idle_bias_on		= 1,
-	.use_pmdown_time	= 1,
 	.endianness		= 1,
 	.dapm_widgets		= hp_widgets,
 	.num_dapm_widgets	= ARRAY_SIZE(hp_widgets),
-- 
2.53.0

