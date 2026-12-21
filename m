Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875012;
	b=BRPNVs0OHXW6HVxUPwiCNmJ7yeExoV7Ew9B8Oqd/HMUvbdmB6o3oMMRfe/meu0WH+jYY
	 LOLncl4zU80p9tV1UmbPklwmTXSyM19+nqkPToYqJQo6Hy33lWqeRdSn5XQ2GLfpOmTMS
	 9zKfQ2+DoZCtJOBpXSwSnSlK5AhoT/8jtEYnNUp0M4moW4QwpWCO8SmsmkWUa2ZDPtN4v
	 nA4trb4fAgs+KpC27qzglEWE+wQrB8DasWDzKGDD5udFgtvhHl+cVK3oJuafyvmVA+VWa
	 K8zChtDZrFRNgN3rYGcWMxZashh9eAxOU1T1IOiHkbowwqnsPO0ZU7Wr7JJ+p/9KQzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IURDKbpftzpDsT3WM73Ox+5jKPYerFBfdO5lLlmVBNo=;
	b=Xy/WbLef1jmUML48O/HigoEDZfInZV5YMd8diBtYAkwK+u7/zdAu/6WjnEP59cCQQPKv
	 W2rjiP4ndj+4eEYbX+FQiSs9LMor1RsC4ZgF5GObOOeQRT9C/qrEi9yDnRS9HdQuZYOF1
	 XdKnCc6DZajq8/225D0UYahikPj7bkSNlB93YhOaE8HbQddssHd1YgpdNAb5wQbtu6duV
	 IQljoMoNAhWVBtN6LV7sd7646/BmSG4N2ySDmEXDGn8XIDyPcBidtTkHhRa+NyECjuttd
	 5h7ExVHiQ7VWkdzrxXuVhy30AkZo5YZi0KCOquA5ILvUp/APgqofrMT36/KJzCpdpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g687XrVD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332F7616EFB9;
	Mon, 21 Dec 2026 17:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g687XrVD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1391F000DE;
	Mon, 21 Dec 2026 17:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875011;
	bh=IURDKbpftzpDsT3WM73Ox+5jKPYerFBfdO5lLlmVBNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g687XrVDiCMziWWng9wtUcjxKdFI63LXrU/7yGIIIdIFCuplbu8FHiNg/7Gy+CWy9
	 9DDI+5fEO2bXaUuF/WXkCo14AupvozcNbZHWGrzXtraj7YEGQ3gHLRcz4dvRZHsXA1
	 tdqg+Txzd157eS9yLy9n9Rj+wXXoYkrPLQWRyQ9R/2/vKh1MBdQQzPmzBCwGq3kOr/
	 Wiwfg0pqv0Pd65bdQ77us1rrdDb+kaZhjYmJ/jMinQpYRusGosnxemEglEYjUPRj+P
	 FroQP7eh/zYyiY+qh14Pvci57ep4XCogo5Sqpx5aodm+FYFNy2KkclYjeWnZMyF8LE
	 nt9PYmn3Ve9Mg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fangzhi Zuo <jerry.zuo@amd.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/edid: Parse HDMI 2.2 FRL rates from the SCDS
Date: Mon, 21 Dec 2026 12:05:06 -0500
Message-ID: <20261221171316.1184659-991-sashal@kernel.org>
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

From: Fangzhi Zuo <jerry.zuo@amd.com>

[ Upstream commit fa19199dc93ccf09ff5aaee7014f4596280911f8 ]

[Why]
drm_get_max_frl_rate() only decodes Max_FRL_Rate values 1-6, so a sink
advertising an HDMI 2.2 rate (7, 8 or 9) falls into the default case and
is reported as having no FRL support at all.

[How]
Decode the HDMI 2.2 Max_FRL_Rate values 7, 8 and 9 as 16, 20 and 24 Gbps
per lane over 4 lanes.

Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Reviewed-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 12d5a58d5bd747da992a04da44cfcaf711c8fef9)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport this commit to the checked-out v7.3.6 tree
(`1a0388846138e`).** The parser currently turns a valid HDMI 2.2 sink
capability into zero, which makes the Intel display driver skip Fixed
Rate Link (FRL) training on an otherwise eligible DisplayPort-to-HDMI
converter. In a compiled test using the local code, rate code 9 and a 48
Gbit/s converter produced a zero training limit before the patch and a
48 Gbit/s limit afterward. That restores use of a link rate this kernel
already supports. AMD needs a companion change to get the same benefit.
[Local parser](/home/sasha/linux-cve/drivers/gpu/drm/drm_edid.c:6141) ·
[Intel training decision](/home/sasha/linux-
cve/drivers/gpu/drm/i915/display/intel_dp.c:4280)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/edid`. Action `Parse`. The patch
  decodes three HDMI 2.2 maximum FRL rates from the Sink Capability Data
  Structure (SCDS).
- **1.2 Record:** `Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>`,
  `Reviewed-by: Jani Nikula <jani.nikula@intel.com>`, `Reviewed-by:
  Harry Wentland <harry.wentland@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. The message identifies source commit
  `12d5a58d5bd7`. It has no `Fixes`, `Reported-by`, `Tested-by`, `Acked-
  by`, `Link`, or stable `Cc` trailer. [Mainline commit](https://linux.g
  ooglesource.com/linux/kernel/git/torvalds/linux/%2B/fa19199dc93ccf09ff
  5aaee7014f4596280911f8)
- **1.3 Record:** The author identifies a specific failure. An HDMI sink
  advertising code 7, 8, or 9 gets recorded as supporting zero lanes at
  zero Gbit/s. The message names the HDMI specification version and
  supplies no affected kernel version, display model, trace, or hardware
  test.
- **1.4 Record:** The subject reads like protocol enablement, but the
  body describes loss of an existing capability. The local Intel driver
  confirms the distinction matters because zero suppresses training even
  at an older, mutually supported rate. [Sink eligibility
  check](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp.c:4248)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/gpu/drm/drm_edid.c`, one hunk, one
  function, `drm_get_max_frl_rate()`. Twelve insertions and zero
  deletions.
- **2.2 Record:** On the normal EDID parsing path, inputs 7, 8, and 9
  previously reached `default`. The new cases return four lanes at 16,
  20, and 24 Gbit/s per lane respectively. Codes 0–6 and 10–15 retain
  their previous results. [Submitted diff](https://mail-archive.com/dri-
  devel%40lists.freedesktop.org/msg647724.html)
- **2.3 Record:** This is a capability-decoding error. The local masks
  already extract all four bits, so the values reach the switch intact.
  Both the ordinary FRL field and the Display Stream Compression (DSC)
  FRL field use this decoder. [Field masks](/home/sasha/linux-
  cve/include/drm/drm_edid.h:254) · [DSC caller](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_edid.c:6210) · [Ordinary
  caller](/home/sasha/linux-cve/drivers/gpu/drm/drm_edid.c:6304)
- **2.4 Record:** The change writes constants that fit both existing
  `u8` outputs. It adds no indexing, hardware access, allocation, or
  locking. The material risk is how consumers handle a larger maximum.
  Intel caps it at the converter limit, and AMD’s existing conversion
  returns zero for the new pairs. [Intel limit](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp.c:4189) · [AMD
  conversion](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c:1169)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the entire local switch to
  `4499d488f6ee`, “drm/edid: Parse MAX_FRL field from HFVSDB block.” It
  introduced the HDMI 2.1 decoder, first present in the v5.12 release
  cycle. The limitation arises when newer sinks use the additional
  encodings.
- **3.2 Record:** There is no `Fixes` target. An ancestry check
  independently confirmed that `4499d488f6ee` is in local `HEAD`.
- **3.3 Record:** Recent file history includes panel-type parsing
  (`1258f9c9ff1d`) and a tiled-block bounds fix (`faaa1e115583`).
  Neither changes this switch. The candidate was submitted as patch 1 of
  2. [Series cover letter](https://mail-archive.com/dri-
  devel%40lists.freedesktop.org/msg647725.html)
- **3.4 Record:** Fangzhi Zuo is a recurring AMD display contributor.
  Local history includes FRL status polling (`df94112ceebf`) and HDMI
  DSC capability parsing (`5d7e0cc4afda0`). `MAINTAINERS` identifies
  reviewers Wentland and Nikula as AMD Display Core and Intel DRM
  Display maintainers respectively. [AMD maintainers](/home/sasha/linux-
  cve/MAINTAINERS:1112) · [Intel maintainers](/home/sasha/linux-
  cve/MAINTAINERS:13050)
- **3.5 Record:** The parser patch has no missing prerequisite. Its
  companion, `175fcf337795`, changes AMD’s reverse conversion from lane
  count and rate back to an index. AMD needs that follow-up for end-to-
  end benefit. The Intel path consumes the parsed numbers directly. [AMD
  call site](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c:1217) ·
  [Intel consumer](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp.c:4139)

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` and its `-a` revision lookup received server
  errors from lore. The mailing-list archive supplied the original
  `[PATCH 1/2]`, whose three cases match the commit. Jani Nikula
  reviewed the patch and Harry Wentland reviewed the series. Neither
  review raised an objection or requested changes. I found no numbered
  revision in the material retrieved. [Original
  submission](https://mail-archive.com/dri-
  devel%40lists.freedesktop.org/msg647724.html) · [Nikula’s
  review](https://mid.mail-archive.com/dri-
  devel%40lists.freedesktop.org/msg648026.html) · [Wentland’s
  review](https://www.mail-archive.com/dri-
  devel%40lists.freedesktop.org/msg647961.html)
- **4.2 Record:** `b4 dig -w` also failed. Archived thread headers
  identify Alex Deucher, Harry Wentland, Leo Li and DRM maintainers
  among the recipients, with `dri-devel` and `amd-gfx` copied. [Archived
  thread headers](https://lore-kernel.gnuweeb.org/amd-
  gfx/20261029004457.40545-3-jerry.zuo%40amd.com/)
- **4.3 Record:** The cover letter describes the link training below the
  sink’s capability. I found no independent report identifying a
  display, measured rate, or affected-user count for this bug. [Author’s
  account](https://mail-archive.com/dri-
  devel%40lists.freedesktop.org/msg647725.html)
- **4.4 Record:** Patch 2 adds the AMD mappings and three KUnit cases
  for the reverse conversion. Those cases test AMD’s helper. The parser
  received separate testing in this review. [Companion
  submission](https://lore-kernel.gnuweeb.org/amd-
  gfx/20261029004457.40545-3-jerry.zuo%40amd.com/)
- **4.5 Record:** The retrieved reviews contain no stable nomination or
  objection. Direct stable-archive search was inaccessible, so the wider
  stable-list discussion remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `drm_get_max_frl_rate()` is the only modified
  function.
- **5.2 Record:** It has two direct callers,
  `drm_parse_hdmi_forum_scds()` for the ordinary rate and
  `drm_parse_dsc_info()` for the DSC rate. `drm_parse_cea_ext()`
  dispatches both HDMI Forum vendor-specific and sink capability data
  blocks to the SCDS parser. [CTA dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_edid.c:6516)
- **5.3 Record:** The modified helper has no callees. Intel multiplies
  the returned lane count and rate, takes account of an applicable DSC
  limit, and caps the result at the converter maximum. The local
  converter decoder returns at most 48 Gbit/s. [Intel
  calculation](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp.c:4139) · [Converter
  capability table](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_dp_helper.c:3684)
- **5.4 Record:** A DRM master can force a connector probe with
  `GETCONNECTOR`. Intel’s detect callback reads the EDID, calls
  `drm_edid_connector_update()`, and reaches the CTA parser. During link
  setup, `intel_dp_check_frl_training()` skips training if the parsed
  sink maximum is zero. An ordinary non-master query cannot force that
  reprobe. [Ioctl gate](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_connector.c:3543) · [Intel EDID
  update](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp.c:6174) · [Link
  setup](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_ddi.c:2708)
- **5.5 Record:** AMD’s reverse decoder is the matching six-rate
  assumption. A separate DP diagnostic iterates over the parsed lane
  count to read per-lane error status. Four is already a supported
  count, with registers for lanes 0–3. [Error-counter
  loop](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_dp_helper.c:3955) · [Lane
  registers](/home/sasha/linux-cve/include/drm/display/drm_dp.h:1378)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. Its switch goes directly from case 6 to case 0 and
  `default`. [Local switch](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_edid.c:6164)
- **6.2 Record:** `git apply --check --verbose` accepted the exact
  candidate hunk at line 6165 with a −29-line offset. No adaptation is
  needed. The AMD companion also passed a separate applicability check,
  including its test hunks.
- **6.3 Record:** Local commit `71b57dd92f94` corrects when Intel should
  honor a sink’s DSC limit. It leaves the EDID decoder untouched.
  Inspection and execution of the local parser confirmed the false zero
  persists.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — shared DRM display capability parsing.
  The specific impact is limited to display configurations consuming the
  affected HDMI fields. Both i915 and Xe build the Intel display code
  traced here. [i915 Makefile](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/Makefile:355) · [Xe
  Makefile](/home/sasha/linux-cve/drivers/gpu/drm/xe/Makefile:280)
- **7.2 Record:** The last 20 local DRM commits show active work across
  several display and GPU drivers. The blame and file history establish
  that this particular decoder predates that recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The clearest standalone benefit is for an Intel
  display driving an affected HDMI sink through an FRL-capable, source-
  controlled protocol converter. AMD’s Display Core still receives rate
  index zero with this patch alone.
- **8.2 Record:** The trigger is deterministic when the sink advertises
  ordinary rate code 7, 8, or 9. For Intel to start training, the
  converter must also support source control and the link must be
  eligible and not already trained. Frequency in deployed hardware is
  unverified. [Training conditions](/home/sasha/linux-
  cve/drivers/gpu/drm/i915/display/intel_dp.c:4284)
- **8.3 Record:** **MEDIUM** — loss of FRL training on a capable display
  connection. The before/after test demonstrated the wrong decision. It
  did not establish loss of a particular resolution or refresh rate on
  physical hardware.
- **8.4 Record:** **Meaningful benefit for affected users, low backport
  risk.** The test covered every ordinary and DSC field encoding,
  including their interaction with Intel’s converter ceiling. For
  example, code 9 decoded to 96 Gbit/s total while the tested 48 Gbit/s
  converter still limited the training rate to 48 Gbit/s.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reproducible false
  zero, an existing training path affected by it, bounded downstream
  behavior, maintainer review, and a clean apply. The limitation is
  AMD’s need for patch 2. Physical-link behavior, deployment prevalence,
  and complete archive history remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Compiled local parser and
consumer checks passed before and after applying the hunk to a temporary
copy. |
| Fixes a real user-affecting bug | PASS | A valid sink maximum
currently suppresses an existing Intel FRL training path. |
| Important issue | PASS | Functional loss of a supported display-link
mode, with medium severity. |
| Small and contained | PASS | Twelve added lines in one switch. |
| No new feature or API | PASS | Corrects the maximum supplied to
existing consumers. The patch introduces no interface or link-training
mechanism. |
| Applies to this checkout | PASS | Exact patch accepted with a line
offset only. |

- **9.3 Record:** No exception is needed. This qualifies as a display
  interoperability fix under the ordinary stable bug-fix rule.
- **9.4 Record:** Backport the parser change to v7.3.6 on its standalone
  Intel merit. Include `175fcf337795` to carry the correction through
  AMD’s separate conversion.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the supplied message and `git show` for `12d5a58d5bd7`.
Checked author, intent, trailers, and the corresponding mainline commit
`fa19199dc93c`. |
| 2 | Inspected the hunk and `--numstat`, compared patch IDs, and read
the local masks, output types, and switch. Both commit forms yielded
patch ID `0751f9c35a91665dc4564cc998d77c794448675d`. |
| 3 | Ran line-limited blame, inspected the introducing commit, and
checked ancestry against `HEAD`, v5.11, v5.12-rc1 and v5.12. Ran path-
limited file, author, function-name, and FRL history searches. Checked
reviewer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, retried it with external access, and ran `-a` and
`-w`. Lore returned server errors. Subject, author, revision, and stable
searches recovered the original posting, cover letter, recipients, and
both reviews through archive mirrors. A complete revision or stable-
discussion record could not be verified. |
| 5 | Searched callers and field readers with `git grep` and `rg`. Read
the probe callbacks, CTA and DSC dispatch, Intel training gate and
ceiling, AMD conversion, and DP diagnostic loop. |
| 6 | Checked `git describe`, `HEAD`, the Makefile, file history,
related commit `71b57dd92f94`, and the exact local source. Ran
independent dry applications of both patches. The candidate was applied
only to a temporary source copy for testing. |
| 7 | Inspected the last 20 path-limited DRM commits and the Intel
driver build files. |
| 8 | Compiled the extracted local SCDS and DSC parsers, Intel
capability helpers and limit expression, and AMD conversion with host
`cc`. Each build passed **3,584 combinations**: 16 ordinary codes × 16
DSC codes × 2 converter DSC states × 7 converter ceilings. With code 9
and a 48 Gbit/s converter, Intel eligibility changed from false to true
and the limit from 0 to 48. AMD’s index remained zero. No physical
display, full kernel build, or hardware link training was tested. |
| 9 | Compared the verified behavior, diff size, test coverage,
companion scope, and applicability against the checked-out stable rules.
|

**YES**

 drivers/gpu/drm/drm_edid.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 85d1b4e849768..5659d9d134ccd 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6165,6 +6165,18 @@ void drm_get_max_frl_rate(int max_frl_rate, u8 *max_lanes, u8 *max_rate_per_lane
 		*max_lanes = 4;
 		*max_rate_per_lane = 12;
 		break;
+	case 7:
+		*max_lanes = 4;
+		*max_rate_per_lane = 16;
+		break;
+	case 8:
+		*max_lanes = 4;
+		*max_rate_per_lane = 20;
+		break;
+	case 9:
+		*max_lanes = 4;
+		*max_rate_per_lane = 24;
+		break;
 	case 0:
 	default:
 		*max_lanes = 0;
-- 
2.53.0

