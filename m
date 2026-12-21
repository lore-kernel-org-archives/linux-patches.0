Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873954;
	b=fRlGOW06UayjmPn1muq12NpAYwcxOpcZUz0FFxnVETV15W8cYwMLhE69igKWp3ptAm57
	 FD4fqHhku/l8x9LAgsXRwGnCtAggrxm7i3e1cwdLDRJgkVd6bfadEtsIAYpXm+pAS6g9Q
	 zRIbOPigUSTsG07KLkZVfCWzBaQUvmB2Z5jqLOA4KpRJqpRoerAxVUlNAeGcyD4QVpDTF
	 rJevJ4zRMX6g6Bc3YXGsW2DAM84FJ5pGraXYafdQOTGYjIeAR5g+3ZS4TFgYVtOKaL7Vh
	 H/oQi7+AulgaitZLaczryFcshpfyyndVk/B4atfVPe/qbUMnohineH9Qa8o8hsnVHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NFePdN0DfdLKtOR6YKBoKgP/cXPZS0bcEErufleZ1BU=;
	b=3iIbJH3MTKrYD8G2vymGFs35T/GUm2MfTqITx49cZTSbthY/mIACBasKLXTbmeL7F0LO
	 SQsHe6IbLepwLqf4gNZT517wUJ05bKEn3NCLW03zETr4vBxXIdHuSgq+O28RJLfSTdhJI
	 XA7O7w/QnliEhFB3RBtpf+U59bNFQ8kfbGXST1gwW1Bxsmp9OptLGM2q4u0KS3VIhCuIZ
	 5uqZGPKC+aLT4viW5qTG4RwkaR20wsylhIQ0Z0d+i5OR7vfvWDJuZWNvLslvi7w2NaL/Y
	 8NWpTLTKc3sxb658B1vwPRIQWtO3/br2VYHikk7lx5eZSbh+jxKawofxvf9PqePgw6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNRBsvfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E33606AB26;
	Mon, 21 Dec 2026 17:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNRBsvfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABC81F000DB;
	Mon, 21 Dec 2026 17:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873954;
	bh=NFePdN0DfdLKtOR6YKBoKgP/cXPZS0bcEErufleZ1BU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZNRBsvfzKuTEMfRIDwS365pN45z4DM7kLrjqA/T5AKguH21r6IJRzTxsDG7kNLkv8
	 G/lOTYbPBm9G4KpQU9N3ObHvHD7X6VXySvkj3E+HuSxhmwP99T+9n1uXD8galiOD6x
	 bwuOS3fJpEitopaRpmZ2NdiUcid39e6fIeYWIoMK59pl15aukonJos6M53deJPO+0I
	 +H1ZdXvG0uJGR5F4ytxdMz3C3LODZLX3jaNOVE1+NMvnoSU3H8vkoJGjsouOj+0gJ9
	 KUBz+P/So0od6pzcIZi8KsXl/Ts5DymCRcOxAkBY59Oqv7iOw6X3dUr7karHc7kAX/
	 pgJj7yS0I6c5g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alvin Lee <Alvin.Lee2@amd.com>,
	Wenjing Liu <wenjing.liu@amd.com>,
	Chenyu Chen <chen-yu.chen@amd.com>,
	Daniel Wheeler <daniel.wheeler@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Return success status from check_mode_supported
Date: Mon, 21 Dec 2026 11:55:20 -0500
Message-ID: <20261221171316.1184659-405-sashal@kernel.org>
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

From: Alvin Lee <Alvin.Lee2@amd.com>

[ Upstream commit 636417afb038849157b2a5dc55d75e63d19557bd ]

[Description]
dml21_top_utm_check_mode_supported must return the success status from
the mode support result otherwise the caller will believe that mode
support always returns true. This can cause issues where mode support
returns true, where mode programming returns false.

Reviewed-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Alvin Lee <Alvin.Lee2@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `636417afb0388` to the checked-out Linux v7.3.6 tree.** Its
AMD DCN 6.0 display path can tell a compositor that a configuration
passed validation even after the driver determined it was unsupported.
The caller uses the Boolean return value, so the correct result already
stored in `is_supported` never reaches it. The one-line patch applies
cleanly and fixes that discrepancy. [UTM support
check](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml21
/src/dml2_top/dml2_top_utm.c:287) · [Caller](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_wrapper_fpu.c:221)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amd/display`, verb **Return**. The stated
intent is to return the outcome of display-mode validation. |
| 1.2 Tags | `Reviewed-by: Wenjing Liu
<wenjing.liu@amd.com>`<br>`Signed-off-by: Alvin Lee
<Alvin.Lee2@amd.com>`<br>`Signed-off-by: Chenyu Chen <chen-
yu.chen@amd.com>`<br>`Tested-by: Daniel Wheeler
<daniel.wheeler@amd.com>`<br>`Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`<br>These are all the trailers. |
| 1.3 Body | The author describes a support check that returns true even
when mode programming rejects the configuration. The message gives no
affected version, hardware configuration, crash trace, or reproduction
steps. |
| 1.4 Hidden fix | The subject describes the implementation. The body
explicitly identifies the functional bug, and the local caller confirms
it. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpu/drm/amd/display/dc/dml2_0/dml21
/src/dml2_top/dml2_top_utm.c`. One hunk, one insertion, one deletion, in
`dml2_top_utm_check_mode_supported()`. |
| 2.2 Before and after | The function validates the worksheet and sets
`in_out->is_supported = (status == DML2_STATUS_OK)`. The old return is
always `true`. The new return uses the same comparison as the output
field. Only non-OK results change. |
| 2.3 Mechanism | Incorrect status propagation. The validator can report
a concrete resource failure, including display-pipe demand exceeding the
available pipe count. The old return discards that failure. |
| 2.4 Quality | The patch reuses the result already computed by the
driver. It adds no calculation, locking, allocation, or interface
change. Full mode programming still performs additional checks that can
independently fail. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes the unconditional return to
`7f7d7ea1fa515`, **drm/amd/display: Add new sources for DCN6**. Ancestry
checks place its first mainline release in v7.3. It was present by
v7.3-rc1 and is an ancestor of this checkout. |
| 3.2 Fixes target | No `Fixes:` trailer. Blame and the file-creation
diff independently identify the introducing commit. |
| 3.3 Related changes | The local file history contains only its
introduction. The candidate’s upstream history also contains
`489b83bbba5a3`, which corrected a spelling error in an assertion
message elsewhere in the file. |
| 3.4 Author | Alvin Lee is a recurring AMD display contributor. Local
history includes `d434acd1ca8d8`, a DCN6 bandwidth change. `MAINTAINERS`
lists Austin Zheng and Jun Lei for DML and final signer Alex Deucher for
AMDGPU. |
| 3.5 Dependencies | The status variable, enum constant, validator, and
caller are present locally. The spelling change and other patches in the
submission are unnecessary for this fix. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Original and revisions | `b4 dig` and `b4 dig -a` encountered
archive server errors. A direct archive search found the September 8
posting. Its patch ID matches the Git commit exactly. The subject search
found one posting, and the archived thread shows zero direct replies to
patch 59. I found no later revision, objection, or patch-specific stable
nomination. [Original posting](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-60-chen-yu.chen@amd.com/) |
| 4.2 Review and testing | `b4 dig -w` encountered the same error. The
raw email confirms it went to `amd-gfx` and copied Display Core
maintainers Harry Wentland and Leo Li, reviewer Wenjing Liu, and tester
Daniel Wheeler. Wheeler reported series testing on two APU and two
discrete-GPU systems. The report does not identify a targeted DCN 6.0
failure-case test. [Original recipients](https://lore-
kernel.gnuweeb.org/amd-gfx/20260908113338.2433445-60-chen-
yu.chen@amd.com/) · [Test report](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151294.html) |
| 4.3 Bug report | There is no `Reported-by:` or `Link:` trailer. The
archive searches did not identify a separate incident report or
affected-user count. |
| 4.4 Series | This was patch **59/66** of the September 14 DC batch.
Patch 58 concerned IRQ register updates and patch 60 concerned MALL
calculations. The local apply and behavior checks establish that patch
59 stands alone. [Series thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-60-chen-yu.chen@amd.com/T/) |
| 4.5 Stable discussion | The stable-list mirror search returned no
exact-subject match. The canonical stable archive returned HTTP 403, so
its coverage could not be verified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | The only changed function is
`dml2_top_utm_check_mode_supported()`. |
| 5.2 Callers | `utm_funcs.check_mode_supported` points to it.
`dml2_check_mode_supported()` forwards its return value.
`dml21_check_mode_support()` tests that Boolean directly and never reads
the output field. [Dispatch](/home/sasha/linux-cve/drivers/gpu/drm/amd/d
isplay/dc/dml2_0/dml21/src/dml2_top/dml2_top_interfaces.c:35) ·
[Consumer](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_wrapper_fpu.c:221)
|
| 5.3 Callees | `dml2_top_build_and_validate_unoptimized_worksheet()`
propagates failures from initial validation and mandatory optimization
stages. The DCN6 project uses a sanity check that explicitly returns a
failure when pipe demand exceeds capacity. [Worksheet
validator](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/d
ml21/src/dml2_top/dml2_top_utm.c:140) · [Pipe-capacity
failure](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml
21/src/dml2_pmo/dml2_pmo_dcn5.c:378) |
| 5.4 User reachability | A DRM atomic test can reach
`amdgpu_dm_atomic_check()`, which requests `DC_VALIDATE_MODE_ONLY`.
Global validation calls the DCN6 bandwidth callback, then
`dml2_validate()`, `dml21_validate()`, and the support check above. A
propagated failure becomes `DC_FAIL_BANDWIDTH_VALIDATE` and then
`-EINVAL`. Connector mode probing also uses mode-only validation.
[Atomic check](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:6548) · [Bandwidth
result](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resource/dc
n401/dcn401_resource.c:1829) · [Connector validation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2225) |
| 5.5 Siblings | UTM mode programming already returns `status ==
DML2_STATUS_OK`. The sibling SOC15 support check also incorporates
support failure into its Boolean return. [UTM
programming](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0
/dml21/src/dml2_top/dml2_top_utm.c:321) · [SOC15 support
check](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml21
/src/dml2_top/dml2_top_soc15.c:839) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. Line 293 in the checkout still says
`return true;`. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted the
exact upstream diff. No adjustment is required. |
| 6.3 Equivalent fixes | The local file history and current caller show
no equivalent correction. The output field remains correct while the
caller receives the unconditional return. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific. This is AMD Display
Core’s DML 2.1 validation path. The local hardware mapping selects the
affected UTM implementation for DCN 6.0. [Hardware
mapping](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml
21/dml21_translation_helper.c:54) |
| 7.2 Activity | The latest 20 local AMD display commits include fixes
to DCN6 writeback, display timing, and tracing. The affected file itself
has had no local churn since its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of the DCN 6.0 path with AMD Display Core
and its floating-point DML code enabled. The DCN6 driver defaults enable
DML2 and DML2.1. The workspace’s `.config` has AMDGPU disabled, so the
local behavioral test was isolated from hardware. |
| 8.2 Trigger | A nonempty display configuration reaches mode-only
validation, passes preceding checks, and fails worksheet validation. The
false positive is deterministic under those conditions. A userspace
modesetting client can reach it through the atomic ioctl, which requires
DRM master access. Field frequency is unknown. |
| 8.3 Severity | **MEDIUM.** A client can receive a successful
validation for a configuration the driver subsequently rejects when
building mode programming. That makes the modeset test unreliable. The
evidence establishes a functional display bug. No crash, corruption, or
security impact was verified. |
| 8.4 Trade-off | **Clear benefit for affected users, very low
regression risk.** Valid worksheets still return true. Rejected
worksheets reach the caller’s existing failure path. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the live local caller, a
concrete validation failure it can lose, an exact clean apply,
independent review, and testing. The limits are the hardware-specific
scope and the absence of a documented end-user incident or targeted
hardware reproduction.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The return matches the
validator. An isolated before-and-after test verified the change, and
AMD reported series testing. |
| Fixes a real user-facing bug | PASS | DRM mode-only validation can
report success after DML rejects the configuration. |
| Important issue | PASS | Reliable acceptance or rejection is part of
the modesetting interface. A false acceptance can defer failure until
programming. |
| Small and contained | PASS | One return expression in one static
function. |
| No new feature or API | PASS | Existing signature, status, and
rejection path. |
| Applies to this tree | PASS | Exact upstream diff passed the local
apply check. |

**9.3 Record:** No exception category is needed. This qualifies as a
driver correctness fix under the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9).

**9.4 Record:** Recommend the upstream change as written for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by exact subject in path-limited upstream
history. `git show` verified the author, message, and five trailers. |
| 2 | `git show --numstat --patch --full-index` verified the supplied
blob IDs and the single `+1/−1` hunk. |
| 3 | Line-limited blame, file and author history, `git show` of the
introduction and spelling change, `MAINTAINERS`, and ancestry checks
verified provenance, contributor roles, and the release boundary. |
| 4 | Ran `b4 dig` in default, revision, and recipient modes. After
server errors, fetched the original raw email and thread from a mirror.
`git patch-id --stable` returned
`0f1dcebbfa68ff5de0607f9f722cf6d00e6c7307` for both the email and
commit. Checked the series test reply and searched for revisions,
incident reports, and stable discussion. |
| 5 | Traced the callback registration, wrapper, validator, resource
callback, connector probe, DRM atomic dispatch, and programming path in
local source. Read the pipe-limit check and both sibling return paths. |
| 6 | Checked `HEAD`, Makefile version, file history, and the absence of
working-tree changes under AMD display. Dry-ran the original patch
successfully. |
| 7 | Read the DCN revision mapping, DCN6 driver defaults, build rules,
maintainer entries, and latest 20 path-limited subsystem commits. |
| 8 | Compiled the local function before and after applying the patch to
a temporary copy. A stub supplied each of the **29 declared status
values**. Both versions accepted `OK`. The original accepted all **28
non-OK** values, while the patched function accepted **zero**. The
output field was correct in both runs. This tests status propagation in
isolation. |
| 9 | Compared the verified behavior and scope with the checked-out
stable rules and confirmed upstream ancestry. **Unverified:** field
incidence, a specific DCN 6.0 hardware reproduction, and exhaustive
stable-list coverage. |

**YES**

 .../drm/amd/display/dc/dml2_0/dml21/src/dml2_top/dml2_top_utm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_top/dml2_top_utm.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_top/dml2_top_utm.c
index ab9cadaf5a603..a23aaccf6b4ca 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_top/dml2_top_utm.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_top/dml2_top_utm.c
@@ -290,7 +290,7 @@ static bool dml2_top_utm_check_mode_supported(struct dml2_check_mode_supported_i
 	DML_LOG_INFO("%s exit with %s\n", __func__, dml2_status_str(status));
 	DML_LOG_TOP_IF_EXIT();
 
-	return true;
+	return status == DML2_STATUS_OK;
 }
 
 static bool dml2_top_utm_build_mode_programming(struct dml2_build_mode_programming_in_out *in_out)
-- 
2.53.0

