Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874230;
	b=h9m2b8zKh64EW4YcEM69osom3xykEc6snsVXmHJYfL2MGhi3ORQDM4igmKqBMM4jp1jY
	 maigmJj3v73+xizQKodhKxJZjrQ8z8Y3PAuBiNYrQSBSrzJ6WTocK6lIIun3B7Vt0qWH7
	 c0drm9zh3BnQZXvUR/d/DzO/1DakEZnn7cwCfJ7MkEa66cJs3zPTGoRiZkfQv7WVO4E0h
	 lkilhFBfi/NBGCJPhmYvB7VeHyg5fMBrbMPato9TDGxDWKTq2NHg6P+Ty/PcOQmUBuZPB
	 I0/kte8cZ8YxgAU7wGS9sl8dVJXs+Dl+/yNvH99DGh0ZoT4udGHOW01klxmobCQhU5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sCn5/pjVQQY2CEUEroylE9RQTIj0oqBgwZiLOJk6SEI=;
	b=lRshjNmLh7O376xJiWsH64F03L8jUnxPHQy7VgAJBuhYJJdLm97NmFE0Bd7pK8Xcfs0g
	 56/UPtxoynkzPuoU7TaWuMXGh0x4zam+JIZZW/fN4e6zDGIxDP4VwvkfpJe3thJRIext2
	 7YrgYCbyd8PqAKbcH42ZKgm7GVv1nBdSQaoE8cgRk6uRZFlg+Rzhh2Vc/zXQBeKVQ2Dgf
	 lU1NFOzPNx58lIQpsscjacP8rNOPikdXa2w7EaBNi8Wmbbnb5kzGNe//jqGnWs8Don2aV
	 TwHlds/PlJj6hZzilJtzD3xQn0c8bcGqlbSwNpYF49FDbx7LMNxjx+JWaiTDokrCTxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9lRtr0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAB66097307;
	Mon, 21 Dec 2026 17:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9lRtr0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6A31F000DC;
	Mon, 21 Dec 2026 17:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874230;
	bh=sCn5/pjVQQY2CEUEroylE9RQTIj0oqBgwZiLOJk6SEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L9lRtr0q3anSBjxVptM1ARq5a8x08sB6irIrSU0ZL9zk0KX1/6XMJVESbsLqlEDZg
	 mZV9MXJy1TLf70M9K/VfUnbppPj4FL0oaz3BUqVV3cYSJAh1yNOrRcmAVHgH/xf8N8
	 DWKmIbBrBfAc/6ZvRhjWziZjyiWlO+Jnw66cNT4fqcxdlADc5Unyn9nsUSYs46w2Z5
	 F0t35gQKU26aaR9WL00z9GFcePL3Oc14/dW8u2dGMYbYXDIQObSTiVP0UGWpVB3hoI
	 LFIrhDHymy2yyPFwgcw22RmCtdTQBW1VSX78HAmF3kTNCk7xPGg8m76r24snqNKBm2
	 8i9YBj3Koz+wA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	harry.wentland@amd.com,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: fix kernel-doc warnings for amdgpu_display_manager
Date: Mon, 21 Dec 2026 11:57:46 -0500
Message-ID: <20261221171316.1184659-551-sashal@kernel.org>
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

From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

[ Upstream commit 5119c2114595b7aadf77649c2b909088a37a86ad ]

scripts/kernel-doc reports missing and excess member descriptions
for struct amdgpu_display_manager:

  struct member 'power_module' not described
  struct member 'hdmi_frl_status_polling_wq' not described
  struct member 'hdmi_frl_status_polling_delay_ms' not described
  struct member 'boot_time_crc_info' not described
  Excess struct member 'dm_boot_time_crc_info' description

Add @power_module to the main struct doc, document
hdmi_frl_status_polling_wq/work/delay_ms with separate inline
comments, and rename @dm_boot_time_crc_info to @boot_time_crc_info
to match the actual member name.

Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5119c2114595` to the checked-out `v7.3.6` tree.** I
reproduced all five distinct kernel-doc warnings on the local header.
With warnings treated as errors, the checker exited `3`. The upstream
patch applied without adjustment, the same check then exited `0` with no
warnings, and the generated documentation contained the corrected member
descriptions. The preprocessed C header was identical before and after.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amd/display`, action `fix`. The stated
intent is to correct kernel-doc warnings for `struct
amdgpu_display_manager`. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Omokefe
Emmanuel Onanaroghene <emmaonana18@gmail.com>` and `Signed-off-by: Alex
Deucher <alexander.deucher@amd.com>`. There are no reporter, tester,
reviewer, fixes, link, or stable trailers. |
| 1.3 Body | The message identifies four missing member descriptions and
one excess description. The power module lacks an entry, the FRL
workqueue description names the delayed-work member, the delay lacks an
entry, and the CRC description names the type instead of the member. The
message gives no affected version or runtime failure. |
| 1.4 Hidden fix | The subject describes the defect accurately. Both
hunks change documentation comments exclusively. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One header,
`drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h`, with 13 insertions
and 2 deletions. No function or declaration changes. |
| 2.2 Hunk behavior | The first hunk adds `@power_module` to the main
struct comment. The second gives `hdmi_frl_status_polling_wq`,
`hdmi_frl_status_polling_work`, and `hdmi_frl_status_polling_delay_ms`
their own descriptions and renames `@dm_boot_time_crc_info` to
`@boot_time_crc_info`. |
| 2.3 Mechanism | Kernel-doc matches descriptions to member names. The
old FRL label already matched the delayed-work member, which explains
why the checker flagged the queue and delay while displaying the queue
description under the work item. |
| 2.4 Quality | The corrected names match the declarations. The driver
initializes the polling delay to 200 ms and passes the field through
`msecs_to_jiffies()` when queuing the work. The patched header passes
strict kernel-doc checking and produces identical preprocessed C. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `b034c5b0d831` introduced the CRC label mismatch in the
v7.1 development cycle. `3c108046e1d6` added the undocumented power
member and `5c9b8b27a883` added the FRL declarations and mismatched
label in the v7.2 cycle. All three are ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer. The three introducing diffs
independently confirm the origins above. |
| 3.3 File history | Recent local header changes include IRQ register
locking and display-module changes. The local header retained all three
documentation defects. |
| 3.4 Author | The author-filtered AMD display history returned this
candidate on `origin/master` and no commits on local `HEAD`. The
checkout lists Alex Deucher, the committer and second signatory, as a
Radeon/AMDGPU DRM maintainer. |
| 3.5 Prerequisites | All referenced members exist locally. Applying the
candidate alone fixed every reported warning. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the exact patch ID. It found one
revision, v1, dated September 15, 2026. Alex Deucher replied that he had
applied it. The two-message thread contains no change request,
objection, or stable nomination. [Original submission](https://lore.kern
el.org/all/20260915005421.20570-1-emmaonana18@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/all/CADnq5_Orei9+6ZjCC2jTt8jrPM+w6jx5i1Wo
LxZWj9treOdzXQ@mail.gmail.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that AMD Display Core
maintainers Harry Wentland and Leo Li, reviewer Rodrigo Siqueira, and
AMDGPU maintainers Alex Deucher and Christian König were copied. The
submission went to `amd-gfx`, `dri-devel`, and `linux-kernel`. |
| 4.3 Reports | Independent kernel test robot documentation-build
reports contain the same diagnostics. The September 23 report lists all
five. The number of affected human users is unknown. [September 5
report](https://lore.kernel.org/all/202609051521.dVjPj9Zw-
lkp@intel.com/) · [September 23 report](https://lore.kernel.org/all/2026
09231806.ILZP6Fy0-lkp@intel.com/) |
| 4.4 Series | `b4 dig -a` found a standalone `[PATCH]` v1. The author-
and-subject archive search also returned only that submission. |
| 4.5 Stable discussion | The stable archive returned no matches for
either the exact subject or the combination of
`hdmi_frl_status_polling_delay_ms` and `kernel-doc`. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function was added or modified. The documented
object is `struct amdgpu_display_manager`. |
| 5.2 Callers | There are no changed runtime callers. The AMDGPU Display
Manager manual directly includes this header with a `kernel-doc`
directive. [Display Manager manual source](/home/sasha/linux-
cve/Documentation/gpu/amdgpu/display/display-manager.rst:11) |
| 5.3 Callees | No changed callees. The documentation consumer parses
the header and renders its member descriptions. |
| 5.4 Reachability | Running `scripts/kernel-doc` as an unprivileged
user reproduced the problem without GPU hardware or a running AMDGPU
driver. |
| 5.5 Similar patterns | The same struct documents `hpd_rx_offload_wq`
directly above its declaration. Earlier local commit `a10ea0ff90c1`
corrected an analogous `@replay_mode` label in this header. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The local header contains the power member, all three
FRL members, and the mismatched CRC label. [Power
member](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:592) · [FRL and
CRC members](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:731) |
| 6.2 Difficulty | `git apply --check` passed against the checkout. The
unmodified upstream diff also applied to a temporary copy of the `HEAD`
header. |
| 6.3 Equivalent fix | Earlier kernel-doc fixes touched other labels.
The five diagnostics reproduced on `HEAD`, establishing that those fixes
did not resolve this defect. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem, AMDGPU Display Core. The
affected output is the driver’s developer documentation. |
| 7.2 Activity | The latest 20 local display-subsystem commits cover
trace events, display timing, link handling, and other driver fixes. The
header also has recent changes, and the clean application test accounts
for that churn. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Documentation readers, builders, and CI jobs that
check this header. |
| 8.2 Trigger | Parsing the unpatched header reproduced the warnings.
Ordinary ReST generation completed with diagnostics. Enabling `-Werror`
made the header check fail. |
| 8.3 Severity | **LOW** overall. The generated member reference is
inaccurate, and strict validation fails reproducibly. No runtime failure
is implicated by the diff. |
| 8.4 Trade-off | Modest, demonstrated benefit and very low regression
risk. The fix restores accurate output and a passing check using comment
edits alone. |

### Phase 9 — Synthesis

**9.1 Record:** The local reproduction, independent build reports,
corrected rendered output, and clean application support the backport.
The limiting factor is impact: the benefit is confined to documentation
and its validation. A full Sphinx manual build was not run, so the
passing result applies specifically to this header.

**9.2 Record:** The local stable rules require a real benefit and
exclude trivial edits without one. This patch clears a demonstrated
checker failure. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Correct member names,
verified ReST output, strict check passes. |
| 2. Fixes a real problem | PASS | Both local testing and independent
documentation builds produced the diagnostics. |
| 3. Serious failure | FAIL | Low-severity documentation and validation
issue. |
| 4. Small and contained | PASS | One header, two hunks, 13 insertions
and 2 deletions. |
| 5. No new features or APIs | PASS | Only comments changed.
Preprocessed C was identical. |
| 6. Applies to this tree | PASS | Clean application and successful
post-application validation on `v7.3.6`. |

**9.3 Record:** The requested documentation-fix exception applies. The
change corrects substantive member descriptions and clears five
diagnostics.

**9.4 Record:** The verified documentation benefit and clean, comment-
only backport justify inclusion in this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, and `git describe
HEAD`. The matching project directory had no memory index. A path-
limited subject lookup located the commit on `origin/master`. `git show`
confirmed its message and two trailers. |
| 2 | Checked raw blob IDs, `--stat`, `--numstat`, both hunks, and `diff
--check`. Inspected FRL initialization and scheduling. Compared
preprocessor output before and after, byte for byte. |
| 3 | Ran line-limited blame, inspected the three introducing diffs, and
checked ancestry against release tags and `HEAD`. Reviewed path-limited
header history, author history, related-subject searches, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both archived
messages. Direct web and Atom requests failed. Lore’s mbox search
succeeded for the author, warning text, and both stable-list queries.
Read the diagnostic lines in both robot reports. |
| 5 | Inspected the local header, connector code, manual directive,
Sphinx kernel-doc implementation, and earlier `replay_mode` fix.
Generated ReST before and after and checked the member descriptions. |
| 6 | Inspected the local declarations, checked that the target header
had no working-tree changes, ran `git apply --check` in the checkout,
and applied the patch to an isolated copy of the `HEAD` file. |
| 7 | Checked the AMD Display Core and Radeon/AMDGPU entries in
`MAINTAINERS` and the latest 20 path-limited display commits. |
| 8 | Ran the checker as UID 1000. Strict mode emitted five distinct
warnings twice and exited `3` before patching. After patching it emitted
none and exited `0`. Ordinary ReST generation exited `0` in both cases.
|
| 9 | Compared the measured scope, strict-check results, and
applicability with the checkout’s stable rules and the requested
documentation exception. Full-manual build status and the human user
count remain unverified. |

**YES**

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index 881c8d1c3cc0d..e550e7b5de475 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -330,6 +330,7 @@ struct hpd_rx_irq_offload_work {
  * @backlight_link: Link on which to control backlight
  * @backlight_caps: Capabilities of the backlight device
  * @freesync_module: Module handling freesync calculations
+ * @power_module: Module handling power calculations
  * @hdcp_workqueue: AMDGPU content protection queue
  * @fw_dmcu: Reference to DMCU firmware
  * @dmcu_fw_version: Version of the DMCU firmware
@@ -728,16 +729,26 @@ struct amdgpu_display_manager {
 		char reply_data[0x40];  // Cannot include dmub_cmd here
 	} fused_io[8];
 	/**
-	 * @hdmi_frl_status_polling_work:
+	 * @hdmi_frl_status_polling_wq:
 	 *
 	 * workqueue for 200ms frl status polling
 	 */
 	struct workqueue_struct *hdmi_frl_status_polling_wq;
+	/**
+	 * @hdmi_frl_status_polling_work:
+	 *
+	 * Delayed work for 200ms HDMI FRL status polling.
+	 */
 	struct delayed_work hdmi_frl_status_polling_work;
+	/**
+	 * @hdmi_frl_status_polling_delay_ms:
+	 *
+	 * Delay, in milliseconds, between HDMI FRL status polls.
+	 */
 	unsigned int hdmi_frl_status_polling_delay_ms;
 
 	/**
-	 * @dm_boot_time_crc_info:
+	 * @boot_time_crc_info:
 	 *
 	 * Buffer info for the boot time crc.
 	 */
-- 
2.53.0

