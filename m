Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875383;
	b=vIs23/Daojs+CIqc6PxM4J+1gzeuEnmWahzPQUP6072Ez0nQqa20k4lmx9lvPJCQnste
	 VcyN8oPjwU0OYERQnHRX3KNzFxuQ0vxsdcZh6HlveTB0599fg+JN1TLBM6tJ62swD0aay
	 KXdQgqu5nMHsTkBseYJC50Y0Nvm5MzFbp1TNzCPAvVi9zpkzz4fgtjvAMYv+dLTP8zO3U
	 QTCOqyaER/wDVx2Q5nD0mGbLXlhcY8eIEa2PXfNzHLctKmqIYyMA3bL64p5SFAOilXECj
	 OfGYuugITwJHWoQIP2UtUN2f4CGdsNmueQP2tfIomTSQsY3epvwUMzahyhf52/vRxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3RbR+an1xS8cs11WHMe57LmWCuTv+5FEZIGEsWkXyvU=;
	b=kNqmgaMdCrcbm2y0UnZqx/Z5S3UTKW+6eMJCENwiCWI5xo7+0I+7bSQ0N1Nt2sj0zuMn
	 DkZrVukg6XqT4bokwbAnD2czbZW0indUQwI0ywP/MEZzvTzwQmHsbmWkWizS+0t7mQ8Kd
	 pF3hPf2GA9Db3RmACwNCUgIHjWyF6vo2MnUhv0nWarZUdlc2mKIM4J4aPpxujvC1JByN4
	 vGqiV0AEv5KAZKo8pLu3GLO4IaOJ/zwjc9QfACsTlrWCbvES6YdXp1PL4Ukswo3XMYhuu
	 x4wnZR+x5GhNxtFMV17hHKB4BwW2BLzwiigEXN/FRzXhJavx/wikpgfR53ts3oR5YLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9Dm7S6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A171861AA32C;
	Mon, 21 Dec 2026 17:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9Dm7S6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE7A1F000DC;
	Mon, 21 Dec 2026 17:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875383;
	bh=3RbR+an1xS8cs11WHMe57LmWCuTv+5FEZIGEsWkXyvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j9Dm7S6qZRme6ivxQn94Cv867P15Cw4zTXz2CxbhqyazmLylfaFN0b+TrZYDaG7aQ
	 S6h3ybtzA9iVOI/zCe9N17rbFYhoTk+pV/SBITnGzG2V3XaUSWJGA7p6HPcX0XX+8W
	 M+erIIptkx5i8uZ+y2ioHVGjHp74iva8JxhAVbR7MHWxFHExFt/rWevyc7qsQJ8pEq
	 xiUxSqGdW5JD1QRiFB/G99zkQv/crsr7Nc9xSvhup+LVZdyMPSqTYkRiFO9l138EOA
	 dCQOqVBzgpjvZupRRgMNV5SWjnJzPAJg9NFok13O4ypVwwmLZ2Vl0i0khBJcK7FkPa
	 PVNhpARMkyMkw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Martin Tsai <Martin.Tsai@amd.com>,
	Anthony Koo <anthony.koo@amd.com>,
	Roman Li <roman.li@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] drm/amd/display: allow skipping link bandwidth clear
Date: Mon, 21 Dec 2026 12:08:25 -0500
Message-ID: <20261221171316.1184659-1190-sashal@kernel.org>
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

From: Martin Tsai <Martin.Tsai@amd.com>

[ Upstream commit f65cda7eacab466bf50965179918e1af9c33b84b ]

[why]
To set link bandwidth with zero could hit error protection
from Sink panel to fail link training and cause screen
corruption.

[how]
To skip link bw cleaning in two conditions:
1. eDP v1.5 or latter, because the last write will take effect.
2. Sink requires not to clear it.

Reviewed-by: Anthony Koo <anthony.koo@amd.com>
Signed-off-by: Martin Tsai <Martin.Tsai@amd.com>
Signed-off-by: Roman Li <roman.li@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the eDP revision check to the checked-out Linux v7.3.6 tree**
(`1a0388846138`). This tree writes zero to `DP_LINK_BW_SET` immediately
before selecting an indexed link rate. AMD reports that some panels
react to that write by failing link training and displaying a corrupted
image. On eDP 1.5 and later, writing `DP_LINK_RATE_SET` selects the rate
on its own. [Local training code](/home/sasha/linux-cve/drivers/gpu/drm/
amd/display/dc/link/protocols/link_dp_training.c:1130) · [AMD
submission](https://lore.kernel.org/amd-
gfx/20261002193240.3441018-9-Roman.Li@amd.com/)

The full upstream commit, `f65cda7eacab`, applies and compiles here. I
recommend the **one-file backport** that guards the zero write by eDP
revision. The commit also adds a per-sink setter, but no in-tree caller
enables it. I compiled both forms and verified that they emit the same
register sequence for the settings this checkout supplies.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amd/display`, verb `allow`. The stated
  intent is to let link training skip clearing the bandwidth register.
- **1.2 Record:** `Reviewed-by: Anthony Koo <anthony.koo@amd.com>`,
  `Signed-off-by: Martin Tsai <Martin.Tsai@amd.com>`, `Signed-off-by:
  Roman Li <roman.li@amd.com>`, `Tested-by: Dan Wheeler
  <daniel.wheeler@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. There are no `Fixes`, `Reported-by`,
  `Acked-by`, `Link`, or `Cc` trailers.
- **1.3 Record:** The author identifies the zero write as the trigger
  for sink error protection, failed training, and visible corruption.
  The body identifies eDP 1.5 or later and sinks requiring an override.
  It gives no kernel release, failing panel model, trace, or
  reproduction procedure.
- **1.4 Record:** Despite the enabling language in the subject, the
  revision check changes normal training immediately. Only the separate
  per-sink override needs a caller. [Original
  patch](https://lore.kernel.org/amd-
  gfx/20261002193240.3441018-9-Roman.Li@amd.com/)

### Phase 2 — Diff

- **2.1 Record:** Five files, **25 insertions and 5 deletions**, all in
  AMD Display Core. `dc/core/dc_link_exports.c` adds 5 lines, `dc/dc.h`
  adds 3, `dc/dc_dp_types.h` adds 1,
  `dc/link/protocols/link_dp_training.c` adds 15 and removes 5, and
  `include/link_service_types.h` adds 1.
- **2.2 Record:** The export and header hunks define and declare
  `dc_link_set_skip_link_bw_clear()`. Two structure hunks add a Boolean
  to the persistent overrides and the per-attempt settings.
  `override_training_settings()` copies it. In
  `dpcd_set_link_settings()`, the patch moves zero initialization to the
  declaration and guards the write to `0x100`. The eDP MUX read still
  precedes rate selection, the indexed rate still goes to `0x115`, and
  the direct-rate branch still writes its calculated rate to `0x100`.
- **2.3 Record:** This is a hardware protocol sequencing fix. The outer
  branch already requires DPCD revision 1.3 or later and
  `use_link_rate_set`. Within it, the candidate clears `0x100` only when
  the override is false and the eDP revision is 1.4b or earlier.
- **2.4 Record:** The revision gate is narrow and independently
  supported by the local i915 implementation, which also documents last-
  write selection for eDP 1.5. One compatibility detail deserves
  recording. AMD’s detection code interprets a nonzero readback from
  `0x100` as a direct rate. Whether any affected panel retains a stale
  nonzero value after selection through `0x115` is unverified. [i915
  training code](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp_link_training.c:1169) · [AMD
  readback code](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/link/link_detection.c:587)

### Phase 3 — Git history

- **3.1 Record:** Blame initially identifies `630168a97314`, which moved
  the training code. Following it into the predecessor file identifies
  `8628d02f60d4` as the commit that explicitly wrote zero in the
  indexed-rate branch. Ancestry checks place that change first in v5.2
  and confirm it is in this checkout.
- **3.2 Record:** The candidate has no `Fixes` target. Inspection of the
  introducing diff independently established the origin. Later commit
  `8edb94562a15` added the MUX reread, and `64266f0a45c8` extended the
  indexed-rate condition to DPCD 1.3. Both behaviors are visible
  locally.
- **3.3 Record:** Recent local changes include `b1cb2fc14002` for
  training-failure logging and `5e08102d1d33` for initial eDP ASSR
  failure. Neither removes the zero write. The candidate was submitted
  in a batch, but the training fix applies independently.
- **3.4 Record:** Martin Tsai is a recurring AMD display contributor.
  His local history includes `068312559d33`, another link-training
  change. The listed Display Core maintainers are Harry Wentland and Leo
  Li. Alex Deucher, the committer, is a listed Radeon/AMDGPU maintainer.
  [Display Core maintainers](/home/sasha/linux-cve/MAINTAINERS:1112) ·
  [AMDGPU maintainers](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** No prerequisite commit was identified. The local tree
  already reads the eDP revision, defines `DP_EDP_14b`, and supports
  indexed link rates. The new setter has no caller in the candidate
  tree, and the automatic revision check has no dependency on it.

### Phase 4 — Mailing list and testing

- **4.1 Record:** `b4 dig`, `-a`, and `-w` encountered archive server
  errors. I recovered the original email through a lore mirror and
  verified its patch ID against the Git diff. The subject search
  returned one submission, **08/17 on October 2, 2026**. The thread
  shows no reply to patch 08, objection, later revision, or reviewer
  request for stable. [Patch](https://lore.kernel.org/amd-
  gfx/20261002193240.3441018-9-Roman.Li@amd.com/) · [Thread
  overview](https://lore-kernel.gnuweeb.org/amd-
  gfx/20261002193240.3441018-1-Roman.Li@amd.com/)
- **4.2 Record:** Roman Li sent the patch to `amd-gfx`. Both listed
  Display Core maintainers were copied, along with Anthony Koo and Dan
  Wheeler. Koo supplied the review. Wheeler reported testing the series
  on two APU and two discrete-GPU systems, including three eDP panel
  configurations. His report does not identify which panel, if any,
  reproduced this specific fault. [Series test report](https://www.mail-
  archive.com/amd-gfx@lists.freedesktop.org/msg152664.html)
- **4.3 Record:** The AMD submission links no separate bug report, and a
  symptom search found the patch itself. The affected AMD user count is
  unknown. There is independent precedent for this register-write
  problem in i915 commit `23b392b94acb`, which closed a report of a
  laptop’s internal 4K OLED display producing no output. That report
  concerns Intel hardware. [Intel issue
  9081](https://gitlab.freedesktop.org/drm/intel/-/issues/9081)
- **4.4 Record:** The 17-patch batch also covered HDMI, DSC, cursor
  handling, and other display changes. No sibling supplies a caller
  required by the revision check. Applying and compiling patch 08 alone
  verified its independence. [Series cover letter](https://lore-
  kernel.gnuweeb.org/amd-gfx/20261002193240.3441018-1-Roman.Li@amd.com/)
- **4.5 Record:** Exact-subject and `skip_link_bw_clear` searches of the
  stable archive mirror returned no matches. A broader symptom query
  encountered an anti-bot page, so discussion under unrelated wording
  remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The affected functions are the new
  `dc_link_set_skip_link_bw_clear()` and the existing
  `override_training_settings()` and `dpcd_set_link_settings()`.
- **5.2 Record:** The new setter has zero in-tree callers. Normal
  training and AUX-less training both call
  `override_training_settings()`. `dpcd_set_link_settings()` has six
  direct call sites covering normal 8b/10b training, early-TPS2 retimer
  training, 128b/132b training, fixed-VS/PE retimer training, DPIA
  configuration, and a compliance test-pattern path.
- **5.3 Record:** The setter makes one assignment. The override helper
  copies the preference into the current attempt. The hardware-facing
  function uses `core_link_read_dpcd()` and `core_link_write_dpcd()`.
  Link construction zeroes the preferences, so older panels retain the
  clear by default. [Link initialization](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/link/link_factory.c:543)
- **5.4 Record:** A modeset that enables an eDP stream reaches
  `enable_link_edp()` → `enable_link_dp()` →
  `perform_link_training_with_retries()` → `dp_perform_link_training()`
  → the encoding-specific trainer → `dpcd_set_link_settings()`. Local
  eDP rate selection sets `use_link_rate_set` when it chooses from the
  supported-rate table. This establishes a normal display path
  independent of debugfs or the new setter. [eDP
  enable](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2161) · [Indexed-
  rate selection](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/l
  ink/protocols/link_dp_capability.c:795)
- **5.5 Record:** The i915 indexed-rate path writes the lane count and
  selected rate without first clearing the bandwidth register. AMD’s MUX
  workaround rereads the *supported-rate table*, a separate operation
  that both backport forms preserve. [i915 sequence](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp_link_training.c:1170)

### Phase 6 — Local applicability

- **6.1 Record:** Both `git describe HEAD` and the Makefile identify
  **v7.3.6**. The checkout contains the unconditional zero write at line
  1143 and the indexed-rate write at line 1147. [Local write
  sequence](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/link/pr
  otocols/link_dp_training.c:1143)
- **6.2 Record:** The full patch applies cleanly, including with the
  supplied 20 lines of context. The only displacement is 21 lines in
  `dc.h`. Both changed C translation units compiled on x86-64 with
  `CONFIG_DRM_AMDGPU=m` and `CONFIG_DRM_AMD_DC=y`. The revision-only
  form also compiled.
- **6.3 Record:** Local source inspection and path-limited history
  searches found no equivalent guard. The existing ASSR and training-
  logging fixes address different operations.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT.** The affected code is AMD Display Core’s
  DisplayPort link training. The practical impact is specific to users
  whose AMD-driven panel takes the affected training path. [Display
  configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/Kconfig:7)
- **7.2 Record:** The subsystem is active. The 20 most recent local AMD
  display commits include fixes to connector detection, clocks, register
  programming, and tracing. The zero-write sequence itself is
  longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The automatic fix benefits AMD systems using indexed
  link rates on susceptible eDP 1.5-or-later panels. No older panel
  gains a sink-specific exception in this checkout because nothing
  enables the override.
- **8.2 Record:** The write occurs whenever training reaches that
  branch. How often a particular panel rejects it is unknown. Userspace
  can initiate the modeset through a DRM master. The atomic modeset
  ioctl enforces that permission. [DRM ioctl
  permissions](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714)
- **8.3 Record:** **HIGH functional severity for an affected panel.**
  AMD identifies failed link training and visible screen corruption. The
  evidence concerns display output and does not establish memory
  corruption, data loss, or a system crash.
- **8.4 Record:** **High benefit on affected hardware, low backport
  risk.** The stable change can be limited to one conditional around one
  AUX write. The mock-I/O checks preserved the MUX read, indexed-rate
  write, and direct-rate sequence across the tested cases. Physical-
  panel behavior remains outside those tests.

### Phase 9 — Stable decision

- **9.1 Record:** The local write sequence, AMD’s failure description,
  the independent i915 precedent, the series testing, and the clean
  local builds favor backporting. The full candidate also introduces an
  unused DC interface. The failing AMD panel model, incident frequency,
  and physical validation on v7.3.6 remain unknown.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The revision rule agrees with
i915. AMD reported eDP series testing. Local builds and mocked register-
sequence tests passed. |
| Fixes a real user-visible bug | PASS | AMD identifies sink protection,
failed training, and corrupted display output. The triggering write is
present locally. |
| Important issue | PASS | A failed link can compromise the built-in
display. |
| Small and contained | PASS | The full patch is +25/−5 within one
driver. The revision-only form tested here is +5/−3 in one file. |
| No new features or APIs | FAIL for the full diff; PASS for the
recommended backport | The full diff declares a new DC-facing setter
with zero in-tree callers. The revision-only backport adds no interface.
|
| Applies to this tree | PASS | The complete patch applied cleanly. Both
forms compiled against v7.3.6. |

- **9.3 Record:** The revision gate qualifies as a **hardware
  interoperability workaround**. It directly removes the transaction AMD
  identifies as the trigger.
- **9.4 Record:** Backport the revision-gated fix to this tree. Keeping
  the existing zero initialization and guarding the `DP_LINK_BW_SET`
  write with `edp_rev <= DP_EDP_14b` delivers the locally reachable fix
  in one file.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and trailers with `git show` on
`f65cda7eacab`. Checked the checkout identity and project-memory
location. There was no matching memory index. |
| 2 | Read every hunk, checked per-file `--numstat`, and compared
register addresses and revision values with `drm_dp.h`. The standard
diff has eight hunks and 78 changed-or-context lines. |
| 3 | Ran line-limited blame across all five files, followed the
training-code move, inspected the introducing diff and predecessor, and
checked release ancestry. Reviewed path-limited file, function, and
author history. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. After server errors, fetched the
original email from the mirror. Its patch ID and the Git patch ID both
equal `58119c73d4abd8d6c69ac17a04de6a59fd685731`. Checked recipients,
the series thread, Wheeler’s test report, stable archive searches, and
the separate Intel issue. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and function
bodies to trace callers, callees, modeset dispatch, settings
initialization, rate selection, readback, and the i915 comparison. |
| 6 | Ran `git apply --check --verbose` with standard and supplied
context. Applied the candidate in an isolated copy and built both
objects. An initial scratch copy exhausted `/tmp` inodes before
compilation. The retry on the workspace filesystem completed, and `nm`
confirmed the expected functions. |
| 7 | Checked `MAINTAINERS`, AMD display Kconfig and Makefiles, and the
20 most recent path-limited subsystem commits. |
| 8 | Ran the extracted register-programming function with mocked DPCD
I/O across 32 input combinations each for the original, full candidate,
and revision-only forms. All expected sequences passed. Checked the DRM
master requirement in the ioctl table. |
| 9 | Built the revision-only form, checked its one-file diff, removed
the scratch copies, and confirmed the tracked AMD display tree matches
`HEAD`. Hardware reproduction, the exact failing AMD panel, and
exhaustive stable-list discussion remain **unverified**. |

**YES**

 .../drm/amd/display/dc/core/dc_link_exports.c |  5 +++++
 drivers/gpu/drm/amd/display/dc/dc.h           |  3 +++
 drivers/gpu/drm/amd/display/dc/dc_dp_types.h  |  1 +
 .../dc/link/protocols/link_dp_training.c      | 20 ++++++++++++++-----
 .../amd/display/include/link_service_types.h  |  1 +
 5 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
index 4a316ddd36dcc..6602383122a2f 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
@@ -263,6 +263,11 @@ void dc_link_set_preferred_training_settings(struct dc *dc,
 			lt_overrides, link, skip_immediate_retrain);
 }
 
+void dc_link_set_skip_link_bw_clear(struct dc_link *link, bool skip)
+{
+	link->preferred_training_settings.skip_link_bw_clear = skip;
+}
+
 bool dc_dp_trace_is_initialized(struct dc_link *link)
 {
 	return link->dc->link_srv->dp_trace_is_initialized(link);
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 871063f809dcf..b21c0058dd102 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -2890,6 +2890,9 @@ void dc_link_set_preferred_training_settings(struct dc *dc,
 		struct dc_link *link,
 		bool skip_immediate_retrain);
 
+/* Configure the sink-specific policy for future DP link training. */
+void dc_link_set_skip_link_bw_clear(struct dc_link *link, bool skip);
+
 /* return - true if FEC is supported with connected DP RX, false otherwise */
 bool dc_link_is_fec_supported(const struct dc_link *link);
 
diff --git a/drivers/gpu/drm/amd/display/dc/dc_dp_types.h b/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
index d0ba9ad67a3e9..b0e91b321f432 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
@@ -203,6 +203,7 @@ struct dc_link_training_overrides {
 	bool *enhanced_framing;
 	bool *mst_enable;
 	bool *fec_enable;
+	bool skip_link_bw_clear;
 };
 
 union payload_table_update_status {
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
index 04eedec8a230c..3be36d1063ded 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
@@ -724,6 +724,8 @@ void override_training_settings(
 {
 	uint32_t lane;
 
+	lt_settings->skip_link_bw_clear = overrides->skip_link_bw_clear;
+
 	/* Override link spread */
 	if (!link->dp_ss_off && overrides->downspread != NULL)
 		lt_settings->link_settings.link_spread = *overrides->downspread ?
@@ -1095,7 +1097,7 @@ enum dc_status dpcd_set_link_settings(
 	struct dc_link *link,
 	const struct link_training_settings *lt_settings)
 {
-	uint8_t rate;
+	uint8_t rate = 0;
 	enum dc_status status;
 
 	union down_spread_ctrl downspread = {0};
@@ -1129,7 +1131,7 @@ enum dc_status dpcd_set_link_settings(
 
 	if (link->dpcd_caps.dpcd_rev.raw >= DPCD_REV_13 &&
 			lt_settings->link_settings.use_link_rate_set == true) {
-		rate = 0;
+
 		/* WA for some MUX chips that will power down with eDP and lose supported
 		 * link rate set for eDP 1.4. Source reads DPCD 0x010 again to ensure
 		 * MUX chip gets link rate set back before link training.
@@ -1140,9 +1142,17 @@ enum dc_status dpcd_set_link_settings(
 			core_link_read_dpcd(link, DP_SUPPORTED_LINK_RATES,
 					supported_link_rates, sizeof(supported_link_rates));
 		}
-		status = core_link_write_dpcd(link, DP_LINK_BW_SET, &rate, 1);
-		if (status != DC_OK)
-			DC_LOG_ERROR("%s:%d: core_link_write_dpcd (DP_LINK_BW_SET) failed\n", __func__, __LINE__);
+
+		/*
+		 * It doesn't need to clear 0x100 in below two conditions:
+		 * 1. eDP v1.5 or later, because the last write will take effect in Sink.
+		 * 2. Sink requires not to clear 0x100.
+		 */
+		if (!lt_settings->skip_link_bw_clear && link->dpcd_caps.edp_rev <= DP_EDP_14b) {
+			status = core_link_write_dpcd(link, DP_LINK_BW_SET, &rate, 1);
+			if (status != DC_OK)
+				DC_LOG_ERROR("%s:%d: core_link_write_dpcd (DP_LINK_BW_SET) failed\n", __func__, __LINE__);
+		}
 
 		status = core_link_write_dpcd(link, DP_LINK_RATE_SET,
 				&lt_settings->link_settings.link_rate_set, 1);
diff --git a/drivers/gpu/drm/amd/display/include/link_service_types.h b/drivers/gpu/drm/amd/display/include/link_service_types.h
index da74ed66c8f9d..798d832388284 100644
--- a/drivers/gpu/drm/amd/display/include/link_service_types.h
+++ b/drivers/gpu/drm/amd/display/include/link_service_types.h
@@ -73,6 +73,7 @@ struct link_training_settings {
 	enum dc_pre_emphasis *pre_emphasis;
 	enum dc_post_cursor2 *post_cursor2;
 	bool should_set_fec_ready;
+	bool skip_link_bw_clear;
 	union dc_dp_ffe_preset *ffe_preset;
 
 	uint16_t cr_pattern_time;
-- 
2.53.0

