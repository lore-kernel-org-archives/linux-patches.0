Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873677;
	b=c7zWSA73Zb1LMvsXdc+9MvjVrwWmUb6zLef+2V/MngT/0p9IQ1YPPYz6v0LZBdUQEUMZ
	 yZXwBUpw/+jevahA63qToy5rxwSR40kfG57hdE5qWjAKuVogY4J1tqTCEfIZ0o9seOrKA
	 XsycPF30Kxy0/Pdp0cegyfuv7YGC1YKe/n/FpIQvUdPgeMTkk8kRWr9Dvw9GpAjJziliV
	 L2ApGs+qEbm9oDXkvs+1k7ivzKV6oaqzZB8hDd/Rp38ncCD9HLYnBONmd4H+6iaM6r0mh
	 qFY5cwogtI1jy1jui9SorIhEpE0qXZr/+6sTPCoqgEAL4vsywFPMFc6Gst6o7snYBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GI75t0A+4CUgjNw8dAlh6w0I28xAbpqm8Pv+hjyhQ5k=;
	b=O4Jq1L+CC25vt8ND/TgWqc8HJhGVXEOOFAcoCj3sJi8FKiux+W1RMMwIAhzDeRjaniWE
	 OIvoi+qGqd3hstvfycg3eUgNXiVQmjSSG+PUBL1QFrcfX8eYn+2XZiGB62nFTNUQjztXT
	 Obyhmoaof+CKq0VSVN8zfIHyKRL+AGnqjx4ceyt65XsZw1VNCnUzozgyqXXMq34GEV20P
	 2b/Em/ogMWdAYhH08saxMaHJ/Bg9aB8LdkdzF2cspG0gsBT2u29+XZWc75Yz6B6jnnvHv
	 cngxNrE8lYpSdG5QsTbeujheM0DNjwQdTNTPow92c3YGD7B/15rzihPnVr+SWI7dXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEGq7XWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A1B606EB02;
	Mon, 21 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEGq7XWw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C161F00AE8;
	Mon, 21 Dec 2026 17:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873676;
	bh=GI75t0A+4CUgjNw8dAlh6w0I28xAbpqm8Pv+hjyhQ5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lEGq7XWwYrM25P8tkfnee4rEjuFmfQDX2lttDQC0QYdaoxrolQw0/LMWvJZx/bKV1
	 iLTL72XYuK5nuIFjEwBEuq2Ro0ekSzgWptuW82F0PKK6ZM6M4YiP4pMLR6ZQ1GSIPx
	 y2VkZ6TG8HrhnCtXZU/R6XuHIcf3N/KQqiEBQVLkiPFVbtE8Lm8CWnpPmoGYgegZVj
	 VWlF7L7CA05Ov+bctAK2ia//eRYMqb575/Wbyh4tIigUFCBX5ZztW+J6vwosAammPG
	 RpCP+d20R7SZbck8INpiP6hx3dMKxL6biVx9Fa5ATgot9WK/UxvfkuGGxK2+VOFQ5s
	 voyJQ3d71fD0g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ivan Lipski <ivan.lipski@amd.com>,
	Jerry Zuo <jerry.zuo@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Chenyu Chen <chen-yu.chen@amd.com>,
	Daniel Wheeler <daniel.wheeler@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	harry.wentland@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Honor forced RGB pixel encoding
Date: Mon, 21 Dec 2026 11:52:55 -0500
Message-ID: <20261221171316.1184659-260-sashal@kernel.org>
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

From: Ivan Lipski <ivan.lipski@amd.com>

[ Upstream commit 5bfc935af5352b8db7a512c3cb97c9fe76ca0618 ]

[Why&How]
Forcing RGB format via debugfs on a monitor supporting YUV444 is ignored.

Similarly to YUV format forcing, only use RGB pixel encoding if it is
specified in the force_yuv_pixel_formats debugfs.

Reviewed-by: Jerry Zuo <jerry.zuo@amd.com>
Reviewed-by: Leo Li <sunpeng.li@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `5bfc935af535` to the checked-out **v7.3.6**
tree. This tree already tries RGB first, which fixes the reported
symptom whenever RGB validates. The remaining bug is that an explicit
RGB request still permits a successful YCbCr fallback. Someone testing
whether a display mode works in RGB can therefore get a successful
modeset in a different encoding. The candidate closes that path with one
condition and applies cleanly. [Local encoding
selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2353)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amd/display`. Verb **Honor**. The stated
intent is to make stream validation respect an explicit RGB request. |
| 1.2 Tags | `Reviewed-by` Jerry Zuo `<jerry.zuo@amd.com>` and Leo Li
`<sunpeng.li@amd.com>`. `Signed-off-by` Ivan Lipski
`<ivan.lipski@amd.com>` and Chenyu Chen `<chen-yu.chen@amd.com>`.
`Tested-by` Daniel Wheeler `<daniel.wheeler@amd.com>`. Final `Signed-
off-by` Alex Deucher `<alexander.deucher@amd.com>`. These are all six
trailers. |
| 1.3 Body | The author reports that a monitor advertising YCbCr 4:4:4
can ignore an RGB request made through debugfs. The body gives no
affected version, monitor model, or crash trace. The actual debugfs
filename is singular, `force_yuv_pixel_format`. [Local setter and
getter](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c:3198) |
| 1.4 Hidden fix | This is an explicit correctness fix. The existing
setter accepts `1` for RGB, and the getter returns that stored value.
The discrepancy arises when the driver chooses the stream encoding. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `amdgpu_dm_connector.c`, **+5/−2**. Both
hunks are in `amdgpu_dm_create_validate_stream_for_sink()`. |
| 2.2 Hunk behavior | The first hunk documents the RGB override. The
second extends the RGB-only branch: either a debugfs RGB request or the
existing DRM `RGB444` request selects `BIT(PIXEL_ENCODING_RGB)`.
Previously only the DRM property selected that branch. |
| 2.3 Mechanism | A missing condition let the debugfs request reach the
automatic fallback mask. The validator tries the encodings in that mask
and returns the first stream that passes. [Validation
loop](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2426) |
| 2.4 Quality and risk | The code change is narrow. If the RGB-only
branch is reached and every RGB depth fails, validation now fails as the
override requires. The new comment overstates “always honoured”: an
`AUTO` request on a 4:2:0-only mode, or a matching explicit DRM YCbCr
request, can still take an earlier branch. I verified both precedence
cases. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `0b0ff65d3ca1` introduced the encoding
mask and DRM-property RGB branch. `664431d20317` then exposed RGB
through the unified debugfs control and wired in the YCbCr choices while
omitting RGB. The latter commit is present by `v7.3-rc1` and is an
ancestor of local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. I inspected
the introducing commit identified from blame and its diff. Its setter
explicitly documents `1=RGB`. |
| 3.3 Related history | Local commit `106b4a2a78b2` moved RGB ahead of
YCbCr 4:4:4. Its diff changes only the iteration order. Its commit
message explicitly says the other encodings remain available when RGB
fails. |
| 3.4 Author | Ivan Lipski also authored both the mask refactor and the
unified debugfs control. Leo Li, one of the candidate’s reviewers, is a
listed AMD Display Core maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:1112) |
| 3.5 Prerequisites | The connector field, RGB enum, DRM property, and
mask branch all exist locally. The committed patch applies independently
of its mailing-list batch. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` returned archive errors. The
archived original is Chenyu Chen’s September 8 posting, patch **33/66**.
It added a separate RGB branch; the committed version folds the check
into the existing DRM RGB branch. The archived patch has zero direct
replies. I found one posted revision and could not establish a complete
revision history. [Original patch](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150969.html) · [Thread and
headers](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-34-chen-yu.chen%40amd.com/T/) |
| 4.2 Recipients and testing | The patch went to `amd-gfx`, with display
maintainers Harry Wentland and Leo Li copied. Wheeler reported testing
the series on two APU and two discrete-GPU systems. He described manual
and automated testing without identifying a forced-RGB-specific test
result. [Thread headers](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-34-chen-yu.chen%40amd.com/T/) · [Test
report](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151294.html) |
| 4.3 Bug report | The author’s posting is the direct symptom report.
The number of affected users is unknown. A separate distribution report
requested the unified control to compare RGB and YCbCr during HDMI
diagnosis. That establishes a practical use for the control; the report
does not identify this candidate as fixing its color problem. [Author’s
report](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150969.html) · [Distribution
report](https://github.com/ublue-os/bazzite/issues/5756) |
| 4.4 Series | Patches 32 and 34 concern an optional UCLK control and
Replay residency. Neither supplies code this fix needs. [Series
thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-34-chen-yu.chen%40amd.com/T/) |
| 4.5 Stable discussion | I found no candidate-specific stable
nomination, objection, or exclusion rationale in the accessible results.
Direct stable-archive searches failed, so this finding is incomplete and
carries no weight in the verdict. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | The sole modified function is
`amdgpu_dm_create_validate_stream_for_sink()`. |
| 5.2 Callers | Its three production callers are connector mode
validation, `dm_update_crtc_state()` during atomic modesetting, and
`pre_validate_dsc()` during MST display-stream-compression checks. The
local KUnit caller exercises the null-state exit. [Mode
validation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2526) ·
[Atomic modeset](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:5444) · [MST
check](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:1841) |
| 5.3 Callees | `create_stream_for_sink()` passes the selected encoding
into the stream timing. The loop calls `dc_validate_stream()`, checks
the MST port when applicable, then checks the context and requested DRM
color format. It releases rejected streams before trying the next
candidate. [Timing assignment](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:908) ·
[Validation and release](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2443) |
| 5.4 Reachability | A debugfs write stores the request. A subsequent
DRM atomic modeset reaches the helper through `amdgpu_dm_atomic_check()`
and `dm_update_crtc_state()`. With the DRM property at `AUTO`, the final
color-format check accepts a validated YCbCr stream. [Atomic
ioctl](/home/sasha/linux-cve/drivers/gpu/drm/drm_atomic_uapi.c:1766) ·
[Color-format check](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2239) |
| 5.5 Similar patterns | The adjacent 4:2:0, 4:2:2, and 4:4:4 branches
already read `force_yuv_pixel_format` and can select a single encoding.
RGB was the omitted case. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and bug | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The local RGB-only condition still checks just the DRM
property. [Local condition](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:2371) |
| 6.2 Apply check | `git apply --check --verbose` passed. Both hunks
matched at a 22-line offset. No backport edits are needed. |
| 6.3 Equivalent fixes | The local RGB-first change handles the case
where RGB succeeds. If RGB fails, the local mask still permits YCbCr. No
equivalent fix was found in the connector history or current code. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific. The code is in AMD
Display Core’s DRM connector and modeset validation path. |
| 7.2 Activity | The last 20 local display commits include connector,
HDMI/DP, clock, and writeback fixes. Blame dates this particular
omission to the introduction of the unified control. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | AMD Display Core users who explicitly use the per-
connector debugfs override. The driver builds the debugfs object under
`CONFIG_DEBUG_FS`. [Build rules](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/Makefile:58) |
| 8.2 Trigger | A writer sets RGB, then a mode is validated for which
RGB fails and an eligible YCbCr encoding passes. A constrained link can
distinguish the encodings: the driver’s TMDS clock calculation halves
the pixel clock for 4:2:0. The debugfs file is `0644` and the default
debugfs root is `0700`, so an ordinary unprivileged user cannot set the
override under default permissions. Trigger frequency is unknown. [Link
calculation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_validation.c:39) · [File
permissions](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c:3878) ·
[Mount default](/home/sasha/linux-cve/fs/debugfs/inode.c:33) |
| 8.3 Severity | **MEDIUM for display diagnosis.** A successful modeset
can give a false answer to “does this mode work in RGB?” The evidence
establishes an encoding-selection error. It establishes no crash,
security exposure, or data corruption. |
| 8.4 Benefit and risk | Benefit is concrete for people diagnosing
display links. Regression risk is low and confined to explicit RGB
requests. In a compiled comparison of the local mask code before and
after the patch, 224 of 3,600 synthetic input combinations changed.
Every difference removed YCbCr alternatives from a forced-RGB request. |

## Phase 9 — Decision

**9.1 Record:** The existing interface promises RGB forcing, the local
tree still permits silent fallback, and the reviewed fix applies
cleanly. The principal limitation is reach: RGB-first ordering already
handles ordinary RGB-capable modes. The comment also overstates
precedence. A targeted physical-display result for this checkout remains
unverified.

**9.2 Record:** I applied the six criteria against the checked-out
tree’s rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | One additional predicate,
two reviewers, series hardware testing, and a local before/after mask
test. |
| Real user-facing bug | **PASS** | The control accepts and reports RGB
while the validator can accept another encoding. |
| Important issue | **PASS** | A false success defeats the purpose of an
explicit display diagnostic. This meets the documented functional-bug
criterion at moderate severity. |
| Small and contained | **PASS** | One function, +5/−2, including the
comment. |
| No new feature or API | **PASS** | The file, accepted RGB value, and
RGB-only validation path already exist. |
| Applies locally | **PASS** | Both upstream hunks passed the local
apply check. |

**9.3 Record:** No exception category is needed. This is a functional
correction to an existing driver control.

**9.4 Record:** Backport the committed patch as written to v7.3.6. Its
benefit is that a successful validation can no longer silently fall back
from RGB on the affected branch.

## Verification

- **Phase 1:** Matched the supplied subject and blob IDs to
  `5bfc935af535`. `git show` confirmed the author, body, six trailers,
  and committed diff. The local debugfs table confirmed the filename.
- **Phase 2:** Compared the preimage and postimage blobs, counted the
  changes, and read the full local function, including earlier branches
  and the fallback loop.
- **Phase 3:** Ran line-limited `git blame` on local `HEAD` and the
  candidate parent. Inspected `0b0ff65d3ca1`, `664431d20317`, and
  `106b4a2a78b2`, path-limited file and author histories, `MAINTAINERS`,
  and release-tag ancestry. Confirmed the candidate is in mainline
  history.
- **Phase 4:** Ran `b4 dig -c`, retried it, and ran the `-a` and `-w`
  variants. All returned archive errors. Direct Lore fetches also
  failed. Read the mirrored submission, thread headers, cover letter,
  and test reply. Searched for later revisions, stable discussion, and
  independent reports. [Submission](https://mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150969.html) · [Test reply](https://mail-
  archive.com/amd-gfx@lists.freedesktop.org/msg151294.html)
- **Phase 5:** Used `git grep` and source inspection to trace the
  debugfs setter, getter, enum values, DRM ioctl dispatch, production
  callers, KUnit caller, stream timing assignment, validation loop, and
  link-bandwidth checks.
- **Phase 6:** Checked `git describe HEAD`, `git rev-parse HEAD`, the
  Makefile version, local ancestry and connector history. Dry-ran the
  exact patch against the checkout and applied it to a temporary copy
  for testing. The working-tree file remained clean.
- **Phase 7:** Checked the AMD Display Core maintainer entry, driver
  build rules, and the last 20 commits under
  `drivers/gpu/drm/amd/display/`.
- **Phase 8:** Checked debugfs registration and permissions. Compiled
  the extracted before/after C mask logic using the tree’s enum
  definitions and synthetic sink and mode inputs. In the HDMI `AUTO`,
  forced-RGB, 4:2:0-also case, the mask changed from `0x1a` (RGB, 4:4:4,
  4:2:0) to `0x02` (RGB alone). Also verified the earlier 4:2:0-only and
  explicit 4:4:4 branches retain precedence.
- **Phase 9:** Compared those findings with the local stable rules.
  **Unverified:** physical RGB output on this checkout, field incidence,
  and exhaustive mailing-list history. No local kernel or hardware test
  was run; `/dev/dri` was unavailable. The local executable test covered
  encoding-mask selection.

**YES**

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c    | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index e50c1bc0cad1c..a2dd197eee53a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -2353,7 +2353,9 @@ amdgpu_dm_create_validate_stream_for_sink(struct drm_connector *connector,
 	 *    (drm_mode_is_420_also() clear), as required for HDMI compliance
 	 *    testing; dc_validate_stream() still rejects anything the link
 	 *    genuinely cannot carry. The YCbCr422/YCbCr444 forces stay gated on
-	 *    the sink's advertised caps.
+	 *    the sink's advertised caps. An RGB force pins to RGB alone and is
+	 *    always honoured, since RGB is the mandatory baseline every sink
+	 *    (DP or HDMI) supports.
 	 */
 	want_420 = (aconnector->force_yuv_pixel_format == PIXEL_ENCODING_YCBCR420) ||
 		(drm_state && drm_state->color_format == DRM_CONNECTOR_COLOR_FORMAT_YCBCR420);
@@ -2373,7 +2375,8 @@ amdgpu_dm_create_validate_stream_for_sink(struct drm_connector *connector,
 		   (info->color_formats & BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR444)) &&
 		   is_dp_or_hdmi) {
 		encoding_mask = BIT(PIXEL_ENCODING_YCBCR444);
-	} else if (drm_state && drm_state->color_format == DRM_CONNECTOR_COLOR_FORMAT_RGB444) {
+	} else if ((aconnector->force_yuv_pixel_format == PIXEL_ENCODING_RGB) ||
+		   (drm_state && drm_state->color_format == DRM_CONNECTOR_COLOR_FORMAT_RGB444)) {
 		encoding_mask = BIT(PIXEL_ENCODING_RGB);
 	} else {
 		encoding_mask = BIT(PIXEL_ENCODING_RGB);
-- 
2.53.0

