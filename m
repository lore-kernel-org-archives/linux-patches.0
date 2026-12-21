Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873568;
	b=uze/Dz1QN8Xy74Nb6u7MjOe+iaBGVRCBnDq6EcioecGHJGiVWL732Yuna+wpGR1ZRP67
	 2f5DbyZouFKtPpRLb3R64/c1YybsQOqoJBRAoxRIxjQczkTJG6T5YpxQm7ilpRB9r8G/Y
	 mEYrFYW74syjZ1aPIblQ5oQpm1ukBf+p1gFk3iYCgOO8H/wNhA97pQugizIbSaO2+DiLp
	 nZNLjb41Vb9eoSB0P8a+1THKUTLb0ZjBw2LhHPKyoFa+g+78Gjvg1/gah3kctd3o2gkF0
	 hTxTOwV1q/voX5h26Dd/4ZRlEIQnnl13qBYsr8fZeSAVYzmqqekD1c9TAMUCAtZBfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=olc8gHw/3qTjaqEn3gHJy8DBZlK97aiN3U2WGaTi5YY=;
	b=iCG9Rieib3URa73qCuH9v4gYhcwdoxFxbfmGNDPJImWaNGAEeP+JehY7lNAdbQrYcTXu
	 cDw3jQPfjZHSFN12EWZerIysFHuchxdbkR1/c1ZlzBXQP0WBh488uUt7eVR6ZtGENCNI/
	 3eENYckELIJAdwx0jp6sUBVajche1Wge2EHfYGybGDLHXHKj/3+4PLDrv6lsGSUSmUSB8
	 WqEetY4cDKvs0jBWSgEHXM/gWyc91MCc9YNKQyfzVkBOgil7Dh/9V32amdwpMDgOWiPhr
	 sXb/uu1xJ7Tlh5iCFDqEhAFcyOVX8kH/dK5bT0VdiIpEt39MyNtGq036pxR/q3q8W5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0DrI6jn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB59606CBA0;
	Mon, 21 Dec 2026 17:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0DrI6jn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7CD1F008B3;
	Mon, 21 Dec 2026 17:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873568;
	bh=olc8gHw/3qTjaqEn3gHJy8DBZlK97aiN3U2WGaTi5YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W0DrI6jnpFRPPJxErnfBY/Gwr4lX6BiHNThtCY2jSrRsBRRb/Y63Rkm7VB3889gbi
	 HcL3+2fgeCDwRPQxzOzUGPLLcsvx3DtBfp7iHGyUvwNuWUTlGU2a+di+lH5T2SpRpH
	 dBpTNRJMaDPrKWvQdPNwSUe1sLjJ9c/6TPJDhY8GJvOpkQa+YB5iKOXrq6nRYdEK2f
	 rXBh7P+RpOjLYOhzDL5tGhZ9t4usp9n5FTHGsaYr1kXbjLne2aWGFUwwoqc+GURFPk
	 1dbTN5jO1nIyD4NZLwzmnGXLhZ/fyJNgZWSuksMe+TR5mpJqqjHOIqpiInpa5Xo1nP
	 5CCxv4Y3rmK1A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	corbet@lwn.net,
	alsa-devel@alsa-project.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: sound: hdspm: clean up driver doc.
Date: Mon, 21 Dec 2026 11:51:54 -0500
Message-ID: <20261221171316.1184659-199-sashal@kernel.org>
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

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit 4d4bc656580bcc448f8e6d6b3b3a903120eb29bb ]

Do some overall document cleanups:

- add driver name for clarification
- fix some punctuation issues
- correct some capitalization
- correct some grammar
- convert a few words from German to English
- eliminate double use of "note:"
- unindent Precise Pointer bullets so that they are not part of the Hint
- drop precise_ptr documentation since it has been modified to be
  "always on"

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260914195806.1544938-1-rdunlap@infradead.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4d4bc656580b` to the checked-out **Linux v7.3.6** tree under
the documentation exception. The HDSPM card guide tells users they can
set `precise_ptr`, but the local driver has no such module parameter.
Following the guide during module loading produces an unknown-parameter
warning and leaves pointer behavior unchanged. The patch removes that
advice, applies cleanly, and passes a standalone Sphinx build. [Card
guide](/home/sasha/linux-cve/Documentation/sound/cards/hdspm.rst:355) ·
[Driver parameters](/home/sasha/linux-cve/sound/pci/rme9652/hdspm.c:147)
· [Module loader](/home/sasha/linux-cve/kernel/module/main.c:3377)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `docs: sound: hdspm`. Action **clean up**. The stated
intent is to correct the driver guide and remove obsolete pointer
configuration instructions. |
| 1.2 | Complete trailers, in order: `Signed-off-by: Randy Dunlap
<rdunlap@infradead.org>`, `Link: https://patch.msgid.link/20260914195806
.1544938-1-rdunlap@infradead.org`, `Signed-off-by: Takashi Iwai
<tiwai@suse.de>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailers. |
| 1.3 | The body describes an obsolete switch, editorial corrections,
and a translation. It gives no affected release, crash, reproducer, or
user report. Its “always on” explanation is too broad for this checkout.
The local implementation selects the calculation by card type. |
| 1.4 | The cleanup includes a factual fix. The guide gives an option
name, type, and enable/disable instructions for a setting the driver no
longer registers. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `Documentation/sound/cards/hdspm.rst`, with **40
insertions and 69 deletions**. No functions, driver code, build files,
or interfaces change. |
| 2.2 | By original hunk start: **6** adds the module name and edits the
introduction. **18, 29** correct channel and sample-format wording.
**67** deletes the two-mode pointer explanation, hint, and on/off
bullets. **104, 112, 127, 145, 165, 179** edit controller, latency,
clock, sync, and TX descriptions. **200, 222** translate or standardize
Safe Mode wording. **240, 250, 280, 315** edit mixer, line-out,
external-rate, and status text. **352** deletes the `precise_ptr`
parameter entry and edits the monitoring note. **375** normalizes the
final note directive and wording. |
| 2.3 | The defect is a mismatch between the documented configuration
and the driver. The final diff deletes the pointer bullets entirely. The
commit message’s reference to unindenting them describes v1. |
| 2.4 | The substantive deletion is correct across the driver’s card
types. The revised guide also avoids repeating the overly broad “always
on” claim. Runtime regression risk is negligible. The remaining edits
are largely editorial. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the original text trace the pointer instructions to
`5470440a2a1f`, first released in v2.6.13. They became stale when
`0dca1793063c` removed the parameter, first released in v2.6.39.
`c79b5bb0a36f` later converted the guide to reStructuredText. |
| 3.2 | There is no `Fixes` target. The driver history independently
identifies `0dca1793063c`, whose diff deletes both
`module_param_array(precise_ptr, …)` and the driver’s configurable
branch. It is an ancestor of local `HEAD`. |
| 3.3 | The reStructuredText conversion is the only commit in local
`HEAD` history for the current guide path. A relevant driver follow-up,
`483cee77d2be`, introduced the card-specific pointer calculation still
present here. |
| 3.4 | `MAINTAINERS` lists Randy Dunlap as a documentation reviewer.
His sound documentation history includes a TAS675x build-warning fix
(`e82c19d6a508`) and a sound-card heading fix (`1e9eb5c09076`). Takashi
Iwai is a listed sound maintainer. |
| 3.5 | The fix is standalone. Both the parameter removal and the later
card-specific implementation are ancestors of this checkout. No
prerequisite cherry-pick is needed. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` found v2 by author and subject after its patch-ID
search returned a server error. On v1, Dunlap asked whether the option
existed. Iwai identified `0dca1793063c` and asked him to clean up the
obsolete instructions. Dunlap did so in v2. Applying the archived v2
produced exactly the committed file blob. [v1
discussion](https://lore.kernel.org/all/87cxufombl.wl-tiwai@suse.de/) ·
[v2 submission](https://lore.kernel.org/all/20260914195806.1544938-1-
rdunlap@infradead.org/) |
| 4.2 | `b4 dig -w` identified Jonathan Corbet, Shuah Khan, Jaroslav
Kysela, Takashi Iwai, and the `linux-kernel`, `linux-doc`, and `linux-
sound` lists. The v2 headers confirm the same recipients. Iwai replied
to v2 confirming upstream application. [Maintainer
reply](https://lore.kernel.org/all/87mrtggikn.wl-tiwai@suse.de/) |
| 4.3 | The commit link leads to the patch submission. The retrieved
threads contain the author’s observation and maintainer confirmation.
They provide no independent user report or affected-user count. |
| 4.4 | The archive shows two revisions of a single patch. `b4 dig -a`
listed only v1, but the v2 submission, reply, and matching result blob
establish which revision was committed. Neither thread contains a NAK or
a stable nomination. |
| 4.5 | A separate stable-list discussion is **unverified**. Direct
stable archive searches returned HTTP 403, including on retry, and an
indexed search returned no results. This did not affect the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No functions are modified. The relevant implementation for
checking the documentation is `hdspm_hw_pointer()`. |
| 5.2 | Its callers include the ALSA PCM pointer callback, the running-
stream reset path, and the MADI and AES32 proc readers. The driver
registers the PCM callback for both playback and capture. |
| 5.3 | `hdspm_hw_pointer()` reads the status register through
`hdspm_read()`. RayDAT and AIO use `HDSPM_BufferPositionMask` and
convert bytes to samples. The default branch uses `HDSPM_BufferID` to
select zero or one period. Neither branch consults a user setting.
[Pointer implementation](/home/sasha/linux-
cve/sound/pci/rme9652/hdspm.c:1466) |
| 5.4 | The user-visible path is module loading. `parse_args()` checks
the module’s registered parameters. For `precise_ptr`, the unknown-
parameter handler warns, ignores the argument, and returns success. The
option cannot select a pointer mode. [Argument
parser](/home/sasha/linux-cve/kernel/params.c:117) · [Loader call
site](/home/sasha/linux-cve/kernel/module/main.c:3560) |
| 5.5 | The general ALSA configuration guide separately advertises
`precise_ptr` for `snd-hdspm`. The candidate also leaves
`line_outs_monitor` and `enable_monitor` in the card guide, although the
driver registers neither. The correction is useful but partial. [General
ALSA guide](/home/sasha/linux-cve/Documentation/sound/alsa-
configuration.rst:1159) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The guide advertises pointer selection at lines 70–93 and 355–360. The
driver registers only `index`, `id`, and `enable`. |
| 6.2 | **Clean apply.** The local guide and the upstream parent have
the identical blob `5373e51ed076f`. `git apply --check --index`
succeeded without adjustments. |
| 6.3 | The local file still contains both obsolete passages, and the
path-limited history shows no equivalent correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in impact. This is the ALSA guide for a specific
RME PCI audio driver. Its audience is people configuring or maintaining
`snd-hdspm`. [Driver Kconfig](/home/sasha/linux-
cve/sound/pci/Kconfig:625) |
| 7.2 | The sound documentation and `rme9652` driver directory both have
recent activity in local history, including an HDSPM PCI ID addition.
The card guide itself has had no local edit since its 2016 conversion. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is readers of this card guide,
particularly administrators configuring `CONFIG_SND_HDSPM=m`. |
| 8.2 | The concrete trigger is passing the documented option when
loading the module. Direct module loading requires `CAP_SYS_MODULE`. No
race or special timing is involved. The frequency of users following the
advice is unknown. |
| 8.3 | **LOW severity.** The requested setting has no effect and
generates a warning. The review established no crash, data loss, or
audio failure attributable to this documentation defect. |
| 8.4 | **Modest benefit, negligible runtime risk.** The patch removes
an instruction that cannot work. Its main costs are the volume of
accompanying copyedits and the conflicting advice left in the general
guide. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the verified configuration
error, the sound maintainer’s request to correct it, the exact local
preimage, and successful rendering. The case against is low severity,
two guides that will still disagree, and a diff exceeding the local
stable rules’ 100-line limit. User incidence and separate stable-list
discussion remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Driver source confirms the
option is absent. The patched page built with Sphinx warnings treated as
errors, and the rendered HTML omits the option. |
| Fixes a real user-facing bug | PASS | The local guide instructs users
to set an option the module loader ignores. |
| Fixes an important runtime issue | FAIL | The verified consequence is
ineffective configuration and a warning. |
| Small and contained | FAIL | Scope is one guide, but 109 changed lines
exceed the checkout’s 100-line limit even before context. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| Introduces no feature or API | PASS | The entire diff is
reStructuredText. |
| Applies to this tree | PASS | Exact preimage match and successful
indexed apply check. |

**9.3 Record:** The requested **documentation-fix exception** applies.
Removing a nonexistent configuration option gives this patch a concrete
benefit beyond spelling and formatting.

**9.4 Record:** For v7.3.6, that correction warrants the backport under
the stated exception. The hardware-specific implementation also makes
the final patch’s choice to remove the switch description technically
sound.

### Verification

- **Phase 1.** Checked the repository root, detached `HEAD`, release
  tag, and Makefile version. Located the upstream commit with a path-
  limited subject search and read its full message and trailers. The
  matching project directory had no memory directory.
- **Phase 2.** Inspected the full commit diff, hunk headers, numeric
  diffstat, and before/after blobs. `git diff --check` passed. The
  standard three-line-context diff contains 261 hunk-body lines.
- **Phase 3.** Ran line-limited blame on the guide and pointer helper,
  inspected the original guide, searched `hdspm.c` history for
  `precise_ptr`, and read the removal and hardware follow-up commits.
  Release-tag and `HEAD` ancestry checks established the dates of
  applicability. Path-limited file and author histories and
  `MAINTAINERS` established authorship and subsystem roles.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes.
  Direct web opens failed, but the Lore mbox endpoints returned the
  three-message v1 thread and two-message v2 thread. Applied both
  archived patches to temporary copies of the local file. Only v2
  produced the committed blob `deba922679422`. Separate stable-list
  searches remained inconclusive.
- **Phase 5.** Searched the local source and guides for the option,
  pointer helper, callers, PCM registration, and monitoring parameters.
  Read the register-access helper, module parameter parser, unknown-
  argument callback, and dynamic-debug fallback to verify how the loader
  handles the option.
- **Phase 6.** Compared `HEAD`, working-file, and upstream-parent blob
  IDs. Checked the candidate with `git apply --check --index`, searched
  local file history for an equivalent fix, and confirmed the guide
  remained unmodified.
- **Phase 7.** Read the sound and documentation maintainer entries,
  driver Kconfig and Makefile, and card-guide index. Inspected the last
  20 path-limited commits for sound documentation and the driver
  directory.
- **Phase 8.** Checked the module-load capability gate and warning path.
  Severity is based on source inspection. No hardware or module-load
  test was performed, and the retrieved discussions give no incidence
  data.
- **Phase 9.** Read the checked-out stable rules and built both page
  versions independently with `sphinx-build -W`. Both passed. The
  rendered candidate names `snd-hdspm` and omits `precise_ptr`. This was
  a standalone page test.

**YES**

 Documentation/sound/cards/hdspm.rst | 109 ++++++++++------------------
 1 file changed, 40 insertions(+), 69 deletions(-)

diff --git a/Documentation/sound/cards/hdspm.rst b/Documentation/sound/cards/hdspm.rst
index 5373e51ed076f..deba922679422 100644
--- a/Documentation/sound/cards/hdspm.rst
+++ b/Documentation/sound/cards/hdspm.rst
@@ -6,9 +6,11 @@ Software Interface ALSA-DSP MADI Driver
 
 2004 - winfried ritsch
 
+driver name - snd-hdspm
+
 
 Full functionality has been added to the driver. Since some of
-the Controls and startup-options  are ALSA-Standard and only the
+the Controls and startup options are ALSA-Standard, only the
 special Controls are described and discussed below.
 
 
@@ -18,7 +20,7 @@ Hardware functionality
 Audio transmission
 ------------------
 
-* number of channels --  depends on transmission mode
+* number of channels -- depends on transmission mode
 
 		The number of channels chosen is from 1..Nmax. The reason to
 		use for a lower number of channels is only resource allocation,
@@ -29,29 +31,29 @@ Audio transmission
 * Single Speed -- 1..64 channels 
 
 .. note::
-		 (Note: Choosing the 56channel mode for transmission or as
+		 Choosing the 56-channel mode for transmission or as
 		 receiver, only 56 are transmitted/received over the MADI, but
 		 all 64 channels are available for the mixer, so channel count
-		 for the driver)
+		 for the driver.
 
 * Double Speed -- 1..32 channels
 
 .. note::
-		 Note: Choosing the 56-channel mode for
-		 transmission/receive-mode , only 28 are transmitted/received
+		 Choosing the 56-channel mode for
+		 transmission/receive-mode, only 28 are transmitted/received
 		 over the MADI, but all 32 channels are available for the mixer,
-		 so channel count for the driver
+		 so channel count for the driver.
 
 
 * Quad Speed -- 1..16 channels 
 
 .. note::
 		 Choosing the 56-channel mode for
-		 transmission/receive-mode , only 14 are transmitted/received
+		 transmission/receive-mode, only 14 are transmitted/received
 		 over the MADI, but all 16 channels are available for the mixer,
-		 so channel count for the driver
+		 so channel count for the driver.
 
-* Format -- signed 32 Bit Little Endian (SNDRV_PCM_FMTBIT_S32_LE)
+* Format -- signed 32-bit Little Endian (SNDRV_PCM_FMTBIT_S32_LE)
 
 * Sample Rates --
 
@@ -67,30 +69,6 @@ Audio transmission
 
 * fragments -- 2
 
-* Hardware-pointer -- 2 Modi
-
-
-		 The Card supports the readout of the actual Buffer-pointer,
-		 where DMA reads/writes. Since of the bulk mode of PCI it is only
-		 64 Byte accurate. SO it is not really usable for the
-		 ALSA-mid-level functions (here the buffer-ID gives a better
-		 result), but if MMAP is used by the application. Therefore it
-		 can be configured at load-time with the parameter
-		 precise-pointer.
-
-
-.. hint::
-		 (Hint: Experimenting I found that the pointer is maximum 64 to
-		 large never to small. So if you subtract 64 you always have a
-		 safe pointer for writing, which is used on this mode inside
-		 ALSA. In theory now you can get now a latency as low as 16
-		 Samples, which is a quarter of the interrupt possibilities.)
-
-   * Precise Pointer -- off
-					interrupt used for pointer-calculation
-				
-   * Precise Pointer -- on
-					hardware pointer used.
 
 Controller
 ----------
@@ -104,7 +82,7 @@ hwdep-interface.
 Also all 128+256 Peak and RMS-Meter can be accessed via the
 hwdep-interface. Since it could be a performance problem always
 copying and converting Peak and RMS-Levels even if you just need
-one, I decided to export the hardware structure, so that of
+one, I decided to export the hardware structure, so that if
 needed some driver-guru can implement a memory-mapping of mixer
 or peak-meters over ioctl, or also to do only copying and no
 conversion. A test-application shows the usage of the controller.
@@ -112,9 +90,9 @@ conversion. A test-application shows the usage of the controller.
 * Latency Controls --- not implemented !!!
 
 .. note::
-	   Note: Within the windows-driver the latency is accessible of a
-	   control-panel, but buffer-sizes are controlled with ALSA from
-	   hwparams-calls and should not be changed in run-state, I did not
+	   Within the Windows driver the latency is accessible via
+	   Control Panel, but buffer sizes are controlled with ALSA from
+	   hwparams calls and should not be changed in run-state. I did not
 	   implement it here.
 
 
@@ -127,12 +105,12 @@ conversion. A test-application shows the usage of the controller.
   * Values -- "Master" "Slave"
 
 .. note::
-		  !!!! This is a hardware-function but is in conflict with the
-		  Clock-source controller, which is a kind of ALSA-standard. I
+		  !!!! This is a hardware function but is in conflict with the
+		  Clock-source controller, which is a kind of ALSA-standard. It
 		  makes sense to set the card to a special mode (master at some
-		  frequency or slave), since even not using an Audio-application
+		  frequency or slave), since even not using an Audio application
 		  a studio should have working synchronisations setup. So use
-		  Clock-source-controller instead !!!!
+		  Clock-source controller instead !!!!
 
 * Clock Source  
 
@@ -145,11 +123,11 @@ conversion. A test-application shows the usage of the controller.
     "Internal 96.0 kHz"
 
 		 Choose between Master at a specific Frequency and so also the
-		 Speed-mode or Slave (Autosync). Also see  "Preferred Sync Ref"
+		 Speed-mode or Slave (Autosync). Also see "Preferred Sync Ref".
 
 .. warning::
-       !!!! This is no pure hardware function but was implemented by
-       ALSA by some ALSA-drivers before, so I use it also. !!!
+       !!!! This is not a pure hardware function but was implemented by
+       ALSA by some ALSA drivers before, so I use it also. !!!
 
 
 * Preferred Sync Ref
@@ -165,7 +143,7 @@ conversion. A test-application shows the usage of the controller.
 		 chosen. If it is not available another is used if possible.
 
 .. note::
-		 Note: Since MADI has a much higher bit-rate than word-clock, the
+		 Since MADI has a much higher bit-rate than word-clock, the
 		 card should synchronise better in MADI Mode. But since the
 		 RME-PLL is very good, there are almost no problems with
 		 word-clock too. I never found a difference.
@@ -179,12 +157,12 @@ conversion. A test-application shows the usage of the controller.
 
   * Values -- 0 1
 
-		 Using 64-channel-modus (1) or 56-channel-modus for
+		 Using 64-channel mode (1) or 56-channel mode for
 		 MADI-transmission (0).
 
 
 .. note::
-		 Note: This control is for output only. Input-mode is detected
+		 This control is for output only. Input mode is detected
 		 automatically from hardware sending MADI.
 
 
@@ -200,7 +178,7 @@ conversion. A test-application shows the usage of the controller.
 		 Don't use to lower 5 Audio-bits on AES as additional Bits.
         
 
-* Safe Mode oder Auto Input
+* Safe Mode or Auto Input
 
   * Name -- "Safe Mode"
 
@@ -222,7 +200,7 @@ conversion. A test-application shows the usage of the controller.
   * Values -- optical coaxial
 
 
-		 Choosing the Input, optical or coaxial. If Safe-mode is active,
+		 Choosing the Input, optical or coaxial. If Safe mode is active,
 		 this is the preferred Input.
 
 Mixer
@@ -240,7 +218,7 @@ Mixer
 		 Here as a first value the channel-index is taken to get/set the
 		 corresponding mixer channel, where 0-63 are the input to output
 		 fader and 64-127 the playback to outputs fader. Value 0
-		 is channel muted 0 and 32768 an amplification of  1.
+		 is channel muted 0 and 32768 an amplification of 1.
 
 * Chn 1-64
 
@@ -250,14 +228,14 @@ Mixer
 
 * Line Out
 
-  * Name  -- "Line Out"
+  * Name -- "Line Out"
 
   * Access -- Read Write
 
   * Values -- 0 1
 
 		 Switching on and off the analog out, which has nothing to do
-		 with mixing or routing. the analog outs reflects channel 63,64.
+		 with mixing or routing. The analog outs reflects channel 63,64.
 
 
 Information (only read access)
@@ -280,7 +258,7 @@ Information (only read access)
 
 
 		 Should be "Autosync Rate", but Name used is
-		 ALSA-Scheme. External Sample frequency liked used on Autosync is
+		 ALSA-Scheme. External Sample frequency like used on Autosync is
 		 reported.
 
 
@@ -315,19 +293,19 @@ Information (only read access)
 
 		 Sync-Reference is either "WordClock", "MADI" or none.
 
-* RX 64ch --- noch nicht implementiert
+* RX 64ch --- not yet implemented
 
-       MADI-Receiver is in 64 channel mode oder 56 channel mode.
+       MADI-Receiver is in 64-channel mode or 56-channel mode.
 
 
-* AB_inp   --- not tested 
+* AB_inp --- not tested
 
 		 Used input for Auto-Input.
 
 
 * actual Buffer Position --- not implemented
 
-	   !!! this is a ALSA internal function, so no control is used !!!
+	   !!! This is an ALSA internal function, so no control is used !!!
 
 
 
@@ -352,22 +330,15 @@ Calling Parameter
 
      note: ALSA-standard
 
-* precise_ptr int array (min = 1, max = 8)
-
-     Enable precise pointer, or disable.
-
-.. note::
-     note: Use only when the application supports this (which is a special case).
-
 * line_outs_monitor int array (min = 1, max = 8)
 
      Send playback streams to analog outs by default.
 
 .. note::
-	  note: each playback channel is mixed to the same numbered output
+	  Each playback channel is mixed to the same numbered output
 	  channel (routed). This is against the ALSA-convention, where all
 	  channels have to be muted on after loading the driver, but was
-	  used before on other cards, so i historically use it again)
+	  used before on other cards, so I historically use it again.
 
 
 
@@ -375,5 +346,5 @@ Calling Parameter
 
      Enable Analog Out on Channel 63/64 by default.
 
-.. note ::
-      note: here the analog output is enabled (but not routed).
+.. note::
+      Here the analog output is enabled (but not routed).
-- 
2.53.0

