Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874921;
	b=VQ/pB30W2V7LksLZ7rN5RkeDYCLBxMczMK6QB5Wh1t2jEwWxYpsZj2KZ9lp60EmY1waj
	 XJcmlgIKhe+c8FJzbaPYuxsVTsFwsVmGfmjfc7DS6E42b/5E3AC3dWyZlpJJqXNcSDQod
	 rA2W+gYgK4fo9SQ8YcP4E87GOsiyRHhoFQ132Hs5+sc8WTWRgMiobePSWQFPbXBWwLa4r
	 5tl7NpXc6TFzAK/me3PRA5zwtDYfmXTwU9+UFwM9hADkLx4xn66xoCtdyVdh7BS4iT2Jl
	 9Q30Mmw6nJYycalfyxegn/G46miiuOhrpFpokvERZao9jrGv7b9x47komYuYGyarffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AabJ1Sl5vagCZvXTe2tlTKv2OURxJM4ZAE52vi6aeqM=;
	b=diITUFFs6Xvb9tQd2javNWEpYwFD4x+/Np9KgscgHIpGN1lCz5Sxjdc8xoLkr8CFxk2I
	 CzowA4bfUwomO9yZa5eTyClzkGywZn/xTBsFIHz34Z+B7+oJmQ23omXQ/eRrQM9KQagUx
	 5u710Le3+4J+dN2k1HgGyfg++Rg02t1PEifB+yGSSYTaw5BEUv7SUpGgY2dj0Vq1v26xQ
	 9S45DiWepUqFREjCCxjox4zUVrdhTUNvZtu8xbdhJNRL5CzkO2ervB67EBkZdBMLiQr0c
	 en3jCZZBYr3OXZUAm0P+JkYYuzHI8GloXU/YTPmDxDMN9rO8Cjxsqi7AZLDbTdUTkug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gyxB/xLr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D006161BAC;
	Mon, 21 Dec 2026 17:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyxB/xLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1798B1F000D9;
	Mon, 21 Dec 2026 17:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874921;
	bh=AabJ1Sl5vagCZvXTe2tlTKv2OURxJM4ZAE52vi6aeqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyxB/xLrQQ1Un3AF/Fug/z+ZRapQgq6KpGUyvspb4xeMhZRwYf0trgeNbgP4sIrlY
	 hxfg4eGrYMJrMsvPU36dkCbX21stHEea3ryLF79tJ9s6VoWHJvq5U59kVPEsTf90TE
	 qJPo3J8owxp1SmTQGGxxJFgSsJjLt0yLHpOj+VDkGUSJ+j02POH4U+BA3vFFiiEZEN
	 VgOI4bcPStaXqHqX4YsedWLT2IDGvEj2uWr5BroglawuNxuAHlZ9+I1wL91Kx7tJ+k
	 Fp4hbW0PrtmglIycIjqxf5a2XSRRPqdYBRChXS2KF2YqR5Y+dWUQRKtffdsPuSzxkE
	 mlhXwn2bNkfmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sophiel Zhou <sophiel@zzy040330.moe>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: Enable native DSD for iBasso Macaron
Date: Mon, 21 Dec 2026 12:04:14 -0500
Message-ID: <20261221171316.1184659-939-sashal@kernel.org>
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

From: Sophiel Zhou <sophiel@zzy040330.moe>

[ Upstream commit 326e2cc4a65886d22f9de49a8e484db3d5cf1d29 ]

The iBasso Macaron (USB ID 262a:1a0b) exposes a UAC2 RAW_DATA
playback altsetting (altset 4, bmFormats 0x80000000, 32-bit
subslot), but ALSA reports it as SPECIAL without the DSD_RAW
quirk, preventing native DSD playback.

Add the device to the quirk flags table with QUIRK_FLAG_DSD_RAW.
This makes the altsetting available as DSD_U32_BE.

Tested with quirk_flags=262a:1a0b:dsd_raw and with the quirk
enabled through the device table entry. DSD256 playback works.

Signed-off-by: Sophiel Zhou <sophiel@zzy040330.moe>
Link: https://patch.msgid.link/20261124090051.37375-1-sophiel@zzy040330.moe
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `326e2cc4a658` to the checked-out Linux `v7.3.6` tree.** Its
USB-audio driver reports the iBasso Macaron’s raw playback setting as
`SPECIAL`, so applications cannot select native DSD. The patch enables
an existing format quirk for exactly `262a:1a0b`. The author verified
DSD256 playback on the device, and the backported source compiled
locally.

There is one application detail. The committed diff fails a plain `git
apply --check` because a neighboring Fosi Audio entry is absent from
`v7.3.6`. A three-way application succeeds cleanly and produces a byte-
for-byte match with the author’s original submission, which applies
directly. The Fosi patch is unnecessary.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: usb-audio`. Action `Enable`. The intent
is to expose native DSD playback on the iBasso Macaron. |
| 1.2 Tags | `Signed-off-by: Sophiel Zhou <sophiel@zzy040330.moe>`, the
`Link:` to the original patch, and `Signed-off-by: Takashi Iwai
<tiwai@suse.de>` are the complete trailers. The hardware test is
described in the body. [Original patch](https://patch.msgid.link/2026112
4090051.37375-1-sophiel@zzy040330.moe) |
| 1.3 Body | The author reports that playback alternate setting 4
advertises UAC2 `bmFormats=0x80000000` with a 32-bit subslot. ALSA
exposes it as `SPECIAL` by default. The author verified DSD256 playback
both with `quirk_flags=262a:1a0b:dsd_raw` and with the table entry. The
message gives no affected kernel version. [Upstream commit](https://linu
x.googlesource.com/linux/kernel/git/tiwai/sound/%2B/326e2cc4a65886d22f9d
e49a8e484db3d5cf1d29) |
| 1.4 Hidden fix | “Enable” describes a hardware compatibility fix. The
DAC already accepts the stream, and the driver already supports the
format. The missing device match prevents applications from selecting
it. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `sound/usb/quirks.c`, **2 insertions, 0
deletions**. It adds one initializer to `quirk_flags_table[]`. No
function changes. |
| 2.2 Before and after | During normal probe, the table lookup
previously found no Macaron entry. With the new entry, it sets
`QUIRK_FLAG_DSD_RAW`. When the parser examines the raw alternate
setting, it exposes `DSD_U32_BE` in place of `SPECIAL`. |
| 2.3 Mechanism | The driver requires both the device quirk and the
alternate setting’s `fp->dsd_raw` marker. The Macaron’s descriptor
supplies the latter. The patch supplies the former. [UAC2
parser](/home/sasha/linux-cve/sound/usb/format.c:60) · [DSD format
selection](/home/sasha/linux-cve/sound/usb/quirks.c:2113) |
| 2.4 Quality | The entry matches one vendor/product pair. The raw-
setting check limits its effect within that device. The patch changes no
transfer code, locking, allocation, or public interface. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `3a572d94bcff` introduced the raw-capable alternate-
setting marker in the v4.18 development cycle. `68e851ee4cfd` moved
generic raw DSD detection into quirk flags in the v5.15 cycle. Both are
ancestors of local HEAD. Blame identifies the mechanism’s history. It
cannot date when the missing Macaron entry first affected a user. |
| 3.2 Fixes target | No `Fixes:` trailer identifies a regression-
introducing commit. |
| 3.3 Related changes | Local history includes equivalent DSD quirks for
the ddHiFi TC44C (`c84bd6c810d1`), Cambridge Audio streamers
(`4e1462e7cd6a`), and HiBy FC4 (`d24b03248ac6`). The upstream Fosi
change (`e3abb0377619`) adds a separate product ID. |
| 3.4 Author | The author-filtered `sound/usb/` history through the
candidate returned only this commit for Sophiel Zhou. `MAINTAINERS`
lists signatory Takashi Iwai as a sound maintainer. [SOUND
maintainers](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | The table macro, flag, UAC2 parser, and
`DSD_U32_BE` format all exist locally. The Fosi entry affects patch
context only. The isolated application and compilation confirmed the
Macaron change stands alone. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` found one standalone v1 dated
November 24, 2026. The retrieved thread contains the submission and
Iwai’s acceptance. It contains no objection, revision request, or stable
nomination. [Submission](https://patch.msgid.link/20261124090051.37375-
1-sophiel@zzy040330.moe) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87zeuy9z40.wl-tiwai@suse.de/)
|
| 4.2 Recipients | Zhou sent the patch to `linux-sound@vger.kernel.org`
and copied Jaroslav Kysela, Takashi Iwai, and herself. Both listed sound
maintainers received it. Iwai replied and signed the commit. |
| 4.3 Bug report | The submission itself documents the failure and the
two successful hardware tests. The search found no separate reporter.
The number of affected users is unknown. |
| 4.4 Series | The original mail and `b4 dig -a` show a single patch.
Its two added lines match the committed change. |
| 4.5 Stable discussion | Stable-archive searches by device name and USB
ID returned no matches. A control query against the same archive
returned the `Linux 7.3.6` thread. The verdict rests on the code and
hardware evidence. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The relevant consumers are
`snd_usb_init_quirk_flags_table()` and
`snd_usb_interface_dsd_format_quirks()`. |
| 5.2 Callers | `usb_audio_probe()` creates the card through
`snd_usb_audio_create()`, which calls `snd_usb_init_quirk_flags()` to
load the table. During stream enumeration, `parse_audio_format_i_type()`
calls the DSD helper. [Probe and initialization](/home/sasha/linux-
cve/sound/usb/card.c:792) · [Format parser](/home/sasha/linux-
cve/sound/usb/format.c:158) |
| 5.3 Callees and effects | The lookup ORs the matched flags into
`chip->quirk_flags`. For this device, the DSD helper returns
`SNDRV_PCM_FMTBIT_DSD_U32_BE` when `fp->dsd_raw` is set. The parser uses
that result as the alternate setting’s format mask. [Table
lookup](/home/sasha/linux-cve/sound/usb/quirks.c:2739) |
| 5.4 Userspace reachability | The UAC2 stream parser reads `bmFormats`
and registers the resulting stream format. On PCM open,
`setup_hw_info()` exposes the substream’s format mask. A playback
application with PCM-device access can then request the format through
`SNDRV_PCM_IOCTL_HW_PARAMS`. [Descriptor parsing](/home/sasha/linux-
cve/sound/usb/stream.c:782) · [PCM format exposure](/home/sasha/linux-
cve/sound/usb/pcm.c:1119) · [PCM ioctl](/home/sasha/linux-
cve/sound/core/pcm_native.c:3444) |
| 5.5 Similar patterns | The adjacent ddHiFi TC44C uses the same flag
under the same vendor ID, `262a`, with a different product ID, `9302`.
[Local table](/home/sasha/linux-cve/sound/usb/quirks.c:2530) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | HEAD is exactly `v7.3.6`, commit `1a0388846138e`.
The stock driver contains the `SPECIAL` fallback and the DSD quirk path.
A search of `sound/usb/` found neither a Macaron match nor a vendor-wide
`262a` match. |
| 6.2 Backport difficulty | Context-only difference. Plain application
of the committed hunk fails. `git apply --cached --3way` against the
exact HEAD file succeeds, as does direct application of the mailed v1.
Both produce identical source with exactly two added lines. The
resulting `quirks.o` compiled against the local kernel headers. |
| 6.3 Equivalent fixes | The local device table, DSD helper, and path-
limited history search found no equivalent Macaron fix. A user can set
the existing module parameter manually, as the author did in the first
test. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL for this change.** The affected code is
in ALSA’s USB-audio driver, and the new match is specific to one DAC. |
| 7.2 Activity | The latest 20 local `sound/usb/` commits show active
maintenance, including changes to stream quirks, mixer parsing, and
device controls. The file history includes comparable native-DSD
entries. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Macaron users on kernels built with
`CONFIG_SND_USB_AUDIO=y` or `m`. The workspace’s current `.config`
disables this driver. The source-tree decision covers builds that enable
it. [Driver configuration](/home/sasha/linux-cve/sound/usb/Kconfig:13) |
| 8.2 Trigger | Connect the DAC with the default quirks and attempt
native DSD playback. The wrong format follows from descriptor parsing at
probe and is visible to a playback user with ordinary PCM-device access.
No race or fault injection is involved. |
| 8.3 Severity | **MEDIUM**, a functional loss for this device. The user
cannot select its native DSD playback format. The reported successful
DSD256 test demonstrates the practical impact of correcting it. |
| 8.4 Trade-off | **High benefit for affected users, very low regression
risk.** The entry removes the need for a manual override. Exact device
matching and the per-setting raw-data check constrain the behavior
change. |

### Phase 9 — Decision

| Step | Record: |
|---|---|
| 9.1 Evidence | The local failure path, author’s hardware tests,
maintainer acceptance, equivalent device entries, and compiled backport
support inclusion. The only application issue is neighboring context,
resolved and verified. Independent playback on local hardware and the
first affected release remain unverified. |
| 9.2 Stable rules | **1. Correct and tested — PASS**: code trace,
author’s two hardware tests, local object build. **2. Real user bug —
PASS**: native DSD is unavailable by default. **3. Important issue —
PASS**: loss of a working hardware mode fits the explicit hardware-quirk
criterion. **4. Small and contained — PASS**: two added lines in one
table. **5. No new feature or API — PASS**: reuses an existing flag and
PCM format. **6. Applies locally — PASS**: verified three-way
application and directly applicable mailed patch. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exception | Exact device-ID addition enabling an existing hardware
quirk. |
| 9.4 Decision | Include the two-line Macaron entry in this tree. |

### Verification

- **Phase 1.** Used path-limited subject history to locate the commit,
  read its full message and trailers with `git show`, and confirmed its
  ancestry in `origin/master`. The local `Makefile` and exact release
  tag independently identify the target as `v7.3.6`.
- **Phase 2.** Checked the patch, `--stat`, and `--numstat`. Read the
  UAC2 raw-data definition, format parser, DSD helper, device-match
  macro, and table lookup to verify the before-and-after behavior.
- **Phase 3.** Ran bounded `git blame` on the parser, DSD gate, and
  surrounding table entries. Checked release ancestry with `git merge-
  base --is-ancestor`. Inspected the file history, author history, Fosi
  diff, comparable quirks, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` and its `-a`, `-w`, and `-m` modes. The
  initial patch-ID lookup returned a server error. Author/subject
  matching recovered the thread, and I read both messages. Direct
  archive web requests failed, including an HTTP 403 on the stable
  search. Searches through `liblore` recovered the sound-list results
  and returned no device-specific stable match. The stable control query
  succeeded.
- **Phase 5.** Traced local definitions and call sites from USB probe
  through UAC2 parsing, stream registration, PCM open, and hardware-
  parameter selection. Confirmed the existing `DSD_U32_BE` userspace
  format definition and sibling device entries.
- **Phase 6.** Searched local code and history by product name and ID.
  Tested the committed diff with ordinary and extended context, tested
  three-way application in an isolated index, and applied the mailed
  patch to a temporary copy. Compared the results byte-for-byte. Built
  the patched `quirks.o` and verified its symbols. The inspected
  checkout files had no diff against HEAD.
- **Phases 7–8.** Inspected the latest 20 subsystem commits, Kconfig,
  the driver Makefile, `.config`, PCM format checks, and attached USB
  IDs. No Macaron was attached. Playback verification comes from the
  author’s report.
- **Phase 9.** Compared the verified scope, test evidence, user impact,
  and application results with the checked-out stable rules. Neither the
  unknown first affected release nor the unknown user count is needed to
  establish applicability to `v7.3.6`.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 55842484c706e..735e114962676 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2722,6 +2722,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x262a, 0x9302, /* ddHiFi TC44C */
 		   QUIRK_FLAG_DSD_RAW),
+	DEVICE_FLG(0x262a, 0x1a0b, /* iBasso Macaron */
+		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x2772, 0x0502, /* Musical Fidelity M6s DAC */
 		   0), /* for avoiding QUIRK_FLAG_DSD_RAW with vendor match */
 	DEVICE_FLG(0x2912, 0x30c8, /* Audioengine D1 */
-- 
2.53.0

