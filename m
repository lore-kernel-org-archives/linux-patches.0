Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875061;
	b=W7JXvaeQ1r14nRgq7PuENJfpI8eUhMIH50i+gsfy0FXD7OPFhSHTXegvd6o44JlrO4HF
	 DRgUlwUqXGnyteos7Kml1i/Ehz1xjWQ3hXd9ylzIvXI9sovZACBsL9gUZxy9if55kLygy
	 lgr5NDTfK+Slj2DNiV8herDyW/O8CvfiiKk170gD+EFmnS3SeO8AZWg6L+nsAv0UrNTTr
	 mhbBvb1I2E962Y84MZDCPKA7IDIUw1X2vbIAc1M+yHMljL4x5dgwu/CgHal0EcM4XDgP7
	 W4v5mpICB16kP3BHAYzW1syqFrhkPjR3zVM77joFhu3QyY1ow70m9c6MlvI9S6iKQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=AhF3dkU1GzZmoD3Ar2lzOdgmlcYiFTO2IkUDaL8M/T4=;
	b=fmjRQXe2s+yfvgM80pQh2LtbKvJVIDLnHCXdll4nLGqm07w7TQIJ25x62cW6YeMssRSi
	 AN8Fx/44MZbvH16Uwwwfe1fj4zsQ2QUctno3LyTpp4r2cLIA8mcYyBdQy3FNlX8Mmy1M2
	 Jipk1CO2PZZ+o5ZzAEWljrkQ6Bq2bRU6wcrBZVO2unRBiSmL0vXK7ek4Un8oAYgbZHGN3
	 r9J8PkLej2HgXSApJ1HMGHyxYteroFuu56JQD9WCacNmhdy4CS0daB1G/PMDrRNYhEfsU
	 zVFuQ6Fom4QWQ2wJLHz5H9tNfrymjy9ilWwQ1AuGJusSQLPiLy5ueAZvIQm7IH8qSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ryhi1EvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0D96073B52;
	Mon, 21 Dec 2026 17:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ryhi1EvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972D81F00AEC;
	Mon, 21 Dec 2026 17:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875061;
	bh=AhF3dkU1GzZmoD3Ar2lzOdgmlcYiFTO2IkUDaL8M/T4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ryhi1EvRN7LoCF2Nyn9XOxQbWWtcsivr1j+IdkkgEfzrkuC/1q/mvgfSIKUyeyjyo
	 efG2zkOF3rj4CigO+/pFreAUvYVtAcN7ZASt6ZwD66TIGM+l7J2EPlBpGDHoNRiUKW
	 4BGKnxvCKh8xAh2HBzjrK+Q5y02ENopsYwRZf51NMvHlZGcZSFsbmpxxoUo9bH/rw+
	 eAMpA47QNW4QwYx5F9L69dU43sz4OadNF8Syq9pAblQSTgaEtx0W7EV3q/UF+1TdPj
	 s3NdUYUCAmnB6Jalvbz91O23vdHFt1pWQ5ZxsHNR1EtH+w+Ldjk+4lM9wOnTQfSlbF
	 aVs8Noyl9YszQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hverkuil@xs4all.nl,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] media: vivid: drop unused 'j' variable
Date: Mon, 21 Dec 2026 12:05:34 -0500
Message-ID: <20261221171316.1184659-1019-sashal@kernel.org>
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

From: Hans Verkuil <hverkuil+cisco@kernel.org>

[ Upstream commit 2dcdfb625c3b8fe87454e19dfbc54b3e3f0ad70e ]

In two places the 'j' index variable was set but never used.
Drop it.

This fixes two compiler warnings:

drivers/media/test-drivers/vivid/vivid-cec.c: In function ‘find_dest_adap’:
drivers/media/test-drivers/vivid/vivid-cec.c:26:25: warning: variable ‘j’ set but not used [-Wunused-but-set-variable=]
   26 |         unsigned int i, j;
      |                         ^
drivers/media/test-drivers/vivid/vivid-cec.c: In function ‘vivid_cec_bus_thread’:
drivers/media/test-drivers/vivid/vivid-cec.c:116:25: warning: variable ‘j’ set but not used [-Wunused-but-set-variable=]
  116 |         unsigned int i, j;
      |                         ^

Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2dcdfb625c3b` to the checked-out **Linux v7.3.6** tree. With
vivid CEC enabled, GCC 16.2 compiled the original object at the default
warning level, but `W=1` with `CONFIG_WERROR=y` stopped the build at
both lines named in the commit. Applying only this patch made the entire
vivid driver directory compile under the same strict settings. The
default-build `.text` was byte-for-byte identical before and after.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `media: vivid`, action `drop`. The patch
  removes two unused local counters from vivid’s HDMI CEC emulation.
- **1.2 Record:** The sole trailer is `Signed-off-by: Hans Verkuil
  <hverkuil+cisco@kernel.org>`. The commit has no reporter, tester,
  reviewer, acknowledgment, `Fixes`, `Link`, or stable trailer.
- **1.3 Record:** The author reports `-Wunused-but-set-variable` in
  `find_dest_adap()` at line 26 and `vivid_cec_bus_thread()` at line
  116. Both variables are initialized and incremented without their
  values being consumed. The message gives compiler diagnostics and
  identifies no affected release or runtime symptom.
- **1.4 Record:** The build issue is explicit. The additional
  consequence verified locally is that the warnings become fatal under
  strict Kbuild settings.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `drivers/media/test-drivers/vivid/vivid-
  cec.c`, changes by **+4/−6** across two functions. This is a single-
  driver fix.
- **2.2 Record:** The first supplied hunk removes the declaration,
  initialization, and increment of `j` from destination lookup. The
  second removes the bus thread’s declaration of `j`. The third removes
  its initialization and increment from the successful-transmission
  delivery loop. Both loops still advance `i` and use the existing
  connection mapping to select adapters.
- **2.3 Record:** This is a compiler-diagnostic fix. Neither counter
  supplies an array index, branch condition, function argument, or
  return value. The adapter index comes from
  `output_to_iface_index[output]`. [Destination
  lookup](/home/sasha/linux-cve/drivers/media/test-drivers/vivid/vivid-
  cec.c:36) · [Message delivery](/home/sasha/linux-
  cve/drivers/media/test-drivers/vivid/vivid-cec.c:213)
- **2.4 Record:** Regression risk is very low. The diff removes only
  operations on local unsigned counters. As a cross-check, both default-
  build objects contained the same 3,525 bytes of `.text`.

### Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diff identify
  `4c4dacb052d4`, “media: vivid: loopback based on 'Connected To'
  controls.” It introduced both counters already unused. Ancestry checks
  place it after v6.10, in v6.11-rc1, and in the checked-out HEAD. Its
  first mainline release was v6.11.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspecting
  `4c4dacb052d4` directly confirmed that it added both HDMI loops and
  their `j++` statements.
- **3.3 Record:** Two subsequent commits touched this file on the path
  to HEAD. `812765cd6954` added vendor-command support and
  `4bd8a6147645` corrected its handling. Both changed
  `vivid_received()`. Neither changed the two counters.
- **3.4 Record:** `MAINTAINERS` lists Hans Verkuil as the vivid
  maintainer. His path-limited author history includes the vendor-
  command correction and other vivid fixes. [Vivid maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:29136)
- **3.5 Record:** The candidate references no prerequisite and
  introduces no symbol. A path-limited history search for the affected
  function names found no additional dependency. The candidate’s parent
  and local HEAD have identical blobs for this file.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` found Hans Verkuil’s September 23, 2026
  submission by author and subject. `-a` found one revision, v1. The
  retrieved thread contains one message, with no review objection,
  change request, or stable nomination. Applying the archived patch
  produced the exact committed file. [Original
  submission](https://lore.kernel.org/linux-
  media/41320fe2-0b49-49b9-bbe0-d7107f6f73cd@kernel.org/)
- **4.2 Record:** `b4 dig -w` identified Hans Verkuil and `linux-
  media@vger.kernel.org`. The archived headers confirm that the vivid
  maintainer sent the patch to the media list. No independent reviewer
  appears in the thread.
- **4.3 Record:** There is no linked or attributed external bug report.
  The submission supplies the two compiler diagnostics. The number of
  affected builders is unknown.
- **4.4 Record:** The submission is a single `[PATCH]`. The archive
  search found no later revision or companion patch.
- **4.5 Record:** Searches of the stable archive for the subject and for
  `vivid-cec.c` together with `unused-but-set-variable` both returned
  “No results found.” No stable-specific rationale surfaced in those
  searches.

### Phase 5 — Code semantics

- **5.1 Record:** The affected functions are `find_dest_adap()` and
  `vivid_cec_bus_thread()`.
- **5.2 Record:** The bus thread is the only caller of
  `find_dest_adap()`, which it calls for non-broadcast destinations.
  `vivid_create_instance()` starts the thread with `kthread_run()` when
  a CEC receive adapter or HDMI outputs are present. [Lookup
  call](/home/sasha/linux-cve/drivers/media/test-drivers/vivid/vivid-
  cec.c:170) · [Thread creation](/home/sasha/linux-
  cve/drivers/media/test-drivers/vivid/vivid-core.c:2017)
- **5.3 Record:** Lookup uses `cec_has_log_addr()`. The bus thread
  checks queued transfers with `xfer_ready()`, adjusts timing with
  `adjust_sfts()`, reports completion through
  `cec_transmit_attempt_done()`, and delivers messages through
  `cec_received_msg()`. None consumes `j`.
- **5.4 Record:** A permitted `CEC_TRANSMIT` ioctl can queue a message
  through `cec_transmit_msg_fh()`. The CEC core thread invokes vivid’s
  transmit callback, which wakes the vivid bus thread. This establishes
  runtime reachability. The build failure itself occurs before any ioctl
  or device operation. [Ioctl dispatch](/home/sasha/linux-
  cve/drivers/media/cec/core/cec-api.c:532) · [Core
  callback](/home/sasha/linux-cve/drivers/media/cec/core/cec-adap.c:598)
  · [Vivid wakeup](/home/sasha/linux-cve/drivers/media/test-
  drivers/vivid/vivid-cec.c:309)
- **5.5 Record:** Nearby HDMI loops have legitimate uses for `j`.
  `vivid_update_power_present()` uses it as a bit position, and
  `vivid_update_connected_outputs()` passes it to
  `v4l2_phys_addr_for_input()`. The patch correctly leaves those
  counters in place. [Power-present mask](/home/sasha/linux-
  cve/drivers/media/test-drivers/vivid/vivid-ctrls.c:484) · [Physical-
  address calculation](/home/sasha/linux-cve/drivers/media/test-
  drivers/vivid/vivid-vid-cap.c:1598)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. Both declarations and both increments are present. The
  local file matches the candidate preimage `2d15fdd5d999e` byte for
  byte.
- **6.2 Record:** `git apply --check` succeeded. Applying the diff in a
  temporary build tree produced the expected postimage `8d301578e2eb9`.
  No adjustment is needed.
- **6.3 Record:** The path-limited history search found no equivalent
  warning fix. Compiling the local preimage reproduced both diagnostics.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL.** Vivid is a virtual media test driver.
  Its Makefile includes `vivid-cec.o` when `CONFIG_VIDEO_VIVID_CEC=y`,
  which depends on `CONFIG_VIDEO_VIVID`. [Kconfig](/home/sasha/linux-
  cve/drivers/media/test-drivers/vivid/Kconfig:25) ·
  [Makefile](/home/sasha/linux-cve/drivers/media/test-
  drivers/vivid/Makefile:9)
- **7.2 Record:** The driver is actively maintained. The latest 20 path-
  limited commits include release cleanup, format handling, and
  streaming fixes. The narrower CEC-file history shows that the two
  counters persisted since their introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is builders who enable vivid
  CEC and this warning. The test used an isolated x86-64 configuration
  with `CONFIG_VIDEO_VIVID=y`, `CONFIG_VIDEO_VIVID_CEC=y`, and
  `CONFIG_WERROR=y`.
- **8.2 Record:** At the default warning level, Kbuild explicitly
  suppresses `-Wunused-but-set-variable`. `W=1` removes that
  suppression. With GCC 16.2 and warnings treated as errors, compiling
  `vivid-cec.o` then failed at lines 26 and 116. The trigger is a build
  configuration and requires no runtime user action. [Warning
  selection](/home/sasha/linux-cve/scripts/Makefile.warn:111) ·
  [Warnings-as-errors handling](/home/sasha/linux-
  cve/scripts/Makefile.warn:201)
- **8.3 Record:** **MEDIUM for affected builders.** The strict build
  stops. The default-warning build succeeds, and neither counter affects
  CEC behavior.
- **8.4 Record:** The benefit is concrete and limited to affected
  builds. The risk is very low given the exact preimage match, the
  successful strict rebuild, and the identical default-build machine
  code.

### Phase 9 — Synthesis

- **9.1 Record:** **For backporting:** a reproduced build failure, clean
  application, successful strict rebuild of the whole driver directory,
  and identical default-build `.text`. **Against:** the driver is
  optional and the default warning level suppresses the diagnostic.
  **Unverified:** prevalence among downstream builders and behavior on
  untested toolchains. Neither is needed to establish the observed
  failure.
- **9.2 Record:** The local stable rules explicitly recognize build
  errors. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both counters are unused. The
patched strict build passed. |
| Fixes a real bug affecting users | PASS | The original CEC object
failed to compile in the tested configuration. |
| Important issue | PASS | A reproducible build stop qualifies under the
build-error rule. |
| Small and contained | PASS | One file, two functions, +4/−6. |
| No new features or APIs | PASS | Only local counter operations are
removed. |
| Applies to this tree | PASS | Exact preimage, clean apply, expected
postimage. |

- **9.3 Record:** The **build-fix exception** applies.
- **9.4 Record:** The verified build benefit and very low regression
  risk justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by a path-limited subject search. `git show`
confirmed its author, subject, diagnostics, and sole trailer. |
| 2 | Inspected the full diff, `--numstat`, both function bodies, and
every occurrence of `j` in the file. Compared the default-build `.text`
sections with `objcopy`. |
| 3 | Ran line-limited blame, inspected the introducing and intervening
diffs, checked ancestry against release tags and HEAD, and searched file
and author history. Checked the author against `MAINTAINERS`. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. The exact patch-ID
lookup failed, and direct HTML access was unavailable. The
author/subject lookup and compressed lore thread succeeded. Restoring
stripped blank context markers reproduced the Git patch ID, and applying
the archived mail reproduced the committed blob. Both stable-inbox
queries returned zero matches. |
| 5 | Used `git grep` and source inspection to trace callers, adapter
operations, queueing, wakeup, and sibling loops. Semcode was
unavailable. |
| 6 | Checked `git describe`, the Makefile version, blob IDs, file
history, and `git apply --check`. Verified the postimage in a temporary
tree and confirmed the checkout’s driver file was untouched. |
| 7 | Read vivid Kconfig, Kbuild, and `MAINTAINERS`, and inspected the
latest 20 vivid history entries. |
| 8 | Verified GCC 16.2 and the generated configuration. The original
default-warning object passed. The original `W=1` build exited 2 with
both reported errors. The patched `W=1` object and driver directory
passed. The driver archive contained `vivid-cec.o`. [Prepatch compiler
output](/tmp/vivid-cec-review.AoxABvSz/before-strict.log) |
| 9 | Checked the findings against the checkout’s stable rules. Testing
covered the affected object and driver directory. A full kernel link,
boot, and CEC runtime test were outside the verification performed. |

**YES**

 drivers/media/test-drivers/vivid/vivid-cec.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/media/test-drivers/vivid/vivid-cec.c b/drivers/media/test-drivers/vivid/vivid-cec.c
index 2d15fdd5d999e..8d301578e2eb9 100644
--- a/drivers/media/test-drivers/vivid/vivid-cec.c
+++ b/drivers/media/test-drivers/vivid/vivid-cec.c
@@ -23,7 +23,7 @@ struct xfer_on_bus {
 static bool find_dest_adap(struct vivid_dev *dev,
 			   struct cec_adapter *adap, u8 dest)
 {
-	unsigned int i, j;
+	unsigned int i;
 
 	if (dest >= 0xf)
 		return false;
@@ -33,13 +33,12 @@ static bool find_dest_adap(struct vivid_dev *dev,
 	    cec_has_log_addr(dev->cec_rx_adap, dest))
 		return true;
 
-	for (i = 0, j = 0; i < dev->num_inputs; i++) {
+	for (i = 0; i < dev->num_inputs; i++) {
 		unsigned int menu_idx =
 			dev->input_is_connected_to_output[i];
 
 		if (dev->input_type[i] != HDMI)
 			continue;
-		j++;
 		if (menu_idx < FIXED_MENU_ITEMS)
 			continue;
 
@@ -113,7 +112,7 @@ static void adjust_sfts(struct vivid_dev *dev)
 int vivid_cec_bus_thread(void *_dev)
 {
 	u32 last_sft;
-	unsigned int i, j;
+	unsigned int i;
 	unsigned int dest;
 	ktime_t start, end;
 	s64 delta_us, retry_us;
@@ -210,13 +209,12 @@ int vivid_cec_bus_thread(void *_dev)
 		if (first_status == CEC_TX_STATUS_OK) {
 			if (xfers_on_bus[first_idx].adap != dev->cec_rx_adap)
 				cec_received_msg(dev->cec_rx_adap, &first_msg);
-			for (i = 0, j = 0; i < dev->num_inputs; i++) {
+			for (i = 0; i < dev->num_inputs; i++) {
 				unsigned int menu_idx =
 					dev->input_is_connected_to_output[i];
 
 				if (dev->input_type[i] != HDMI)
 					continue;
-				j++;
 				if (menu_idx < FIXED_MENU_ITEMS)
 					continue;
 
-- 
2.53.0

