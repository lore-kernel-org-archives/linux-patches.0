Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875063;
	b=jjcSkXFU/hXLzKBt9Zi37TLj+oM/LVgj9JArvbphMEJgha//jxtxpBzKIMiNmLxSonfw
	 uGFOSw56ZxEjsAp5TZKjzjo2Wer9Y2rSzmmDHi+mqeSYoygXhbnQktsbIECYLpNk7HFXY
	 yeLgZIsIt9pavRR+W1TgqAXMx73OpAm4OLFCwwlKf8PMn4AcOviQvkIfWNCRym3DYYHe5
	 Y9K35Tyf49lslc/vG0IqWvX+8dV/3PtR7Le29CrojFG0JjgEbREjzEJvcVU2znexWcyG1
	 hDzucExLNyhL5abFwcUHv5bl86KIwx4jVDV0AF03ZcSyJhgtHfHs5a2dd0jNggliwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8BH6hQfqBhnpE2gHnzGehSByYliPvhGoEzT8qEb/4Bk=;
	b=gadTE7ORzgb89ylP/1tw0Y9s9r+tiN3HGl/OwWjDgVgy5xgGm25ApSl6URTZrT9JkUIj
	 NMkhLv4dzz4cZ7Ps8xnp8tUz18wPmPe0Ed6XJDXEH3pISxotUgnOlKL3L6XAHW4ExXvcM
	 puxtg8c8UjafFYclBu3m2jCmH4Yf2WuAIbt2RgmhXHmGGCLgm9b6k/5aT8RMH9+5U78OO
	 vq4H3BeNL+thQa1OrFBrWA04b2HlH8qyu0cQbP44NpGRHyjw0wykAhq5wNHFFPwjQRWAT
	 SmqGXvDDNPzy9YjMucJvFO+NOfS4tFNNQZ5AWkBXrC3mY/WC+6S9BTiAGMj+GExk1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI+b9k+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DA060887E2;
	Mon, 21 Dec 2026 17:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI+b9k+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08891F000E7;
	Mon, 21 Dec 2026 17:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875063;
	bh=8BH6hQfqBhnpE2gHnzGehSByYliPvhGoEzT8qEb/4Bk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SI+b9k+KykBorunnCgVx4ZtH4cKrvuAz0rf7vY0R1pHAWZZCW1rQc9JA8LLcoraNx
	 Xj5yKCnoQDvrwqAiPA/f30kGVx0FOOo5JRGZIedy7kziWvOKG5VZnboOwuupXmkeni
	 bqqUneMlYC+5xxv3B7buhgJNtGwNxnBxY9O7MTfvwX6BTVO7b9DlS3hbMB9etUX+24
	 3gO6iEPbb5JAxLH5WER4aACK1zlR/mEr1jwIbZrxE9mqnGNijcTq0E2yzi9sa6Mve6
	 QzxNxp/Y9kHM2+QnAcMApZ5oD2ia7niNWXwqPYpPDWvm7DIFJLgpYfWzKS6VFaMGQC
	 EMG39SwW9oqCg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Asad Kamal <asad.kamal@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	evan.quan@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/pm: add 5s custom timeout for unload messages
Date: Mon, 21 Dec 2026 12:05:35 -0500
Message-ID: <20261221171316.1184659-1020-sashal@kernel.org>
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

From: Asad Kamal <asad.kamal@amd.com>

[ Upstream commit 93eca5a03b71e8153405bb85e1323ae02d30183b ]

The default SMU message timeout may be too short for the
PrepareMp1ForUnload message on smu_v15_0_8, leading to spurious
-ETIME errors under load or slow firmware response conditions.

Introduce SMU_V15_0_8_MSG_TIMEOUT_US (5 seconds) and apply it to:
  - smu_v15_0_8_notify_unload(): switch from smu_cmn_send_smc_msg()
    to smu_cmn_send_smc_msg_with_params_ext() to pass the explicit
    timeout.
v2: Use c2pmsgctl and args directly (Lijo)

Signed-off-by: Asad Kamal <asad.kamal@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The unload path for SMU 15.0.8 is in this 7.3.6 tree, and the 2-second
default message timeout is too short for `PrepareMp1ForUnload`. The
patch only lengthens that one wait to 5 seconds, using the timeout field
this tree already has.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1**
Record: [drm/amd/pm] [add] a 5-second custom timeout for SMU 15.0.8
unload messages (`PrepareMp1ForUnload`).

**Step 1.2**
Record: Tags present:
- `Signed-off-by: Asad Kamal <asad.kamal@amd.com>` (author)
- `Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>`
- `Signed-off-by: Alex Deucher <alexander.deucher@amd.com>` (amdgpu
  maintainer)
- No `Fixes:`, no `Reported-by:`, no `Tested-by:`, no `Link:`, no `Cc:
  stable`. Absence of `Fixes:` / `Cc: stable` is expected for this
  review.

**Step 1.3**
Record: The default SMU mailbox timeout is too short for
`PrepareMp1ForUnload` on `smu_v15_0_8`. Under load, or when firmware is
slow, the driver returns `-ETIME` even though firmware is still working.
The change defines `SMU_V15_0_8_MSG_TIMEOUT_US` (5 seconds) and sends
that message with an explicit timeout. The body still says to switch to
`smu_cmn_send_smc_msg_with_params_ext()`; the `v2` note says to use the
message-control block and `smu_msg_args` directly, which is what the
diff does. No kernel version, stack trace, or reproducer is given.

**Step 1.4**
Record: This is a bug fix, not a hidden one. The subject says "add", and
the body describes a timeout that fires too early.

## PHASE 2: DIFF ANALYSIS

**Step 2.1**
Record: One file,
`drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c`. About +11 / −1.
Functions touched: a new macro, and `smu_v15_0_8_notify_unload()`.
Single-file, surgical.

**Step 2.2**
Record:
- New `#define SMU_V15_0_8_MSG_TIMEOUT_US (5 * 1000 * 1000)` (5,000,000
  µs).
- `smu_v15_0_8_notify_unload()` previously called
  `smu_cmn_send_smc_msg(smu, SMU_MSG_PrepareMp1ForUnload, NULL)`, which
  uses timeout 0 and therefore `ctl->default_timeout`. After the change
  it fills `struct smu_msg_args` with that message and `.timeout =
  SMU_V15_0_8_MSG_TIMEOUT_US`, then calls
  `smu->msg_ctl.ops->send_msg()`. The early return while
  `amdgpu_in_reset()` is unchanged, and the function still returns 0.
  This is the driver-unload / DPM-disable path.

**Step 2.3**
Record: Hardware timing workaround. `__smu_msg_v1_poll_stat()` uses
`timeout_us` when it is non-zero, otherwise `ctl->default_timeout`. This
tree sets `default_timeout = adev->usec_timeout * 20`, and
`AMDGPU_MAX_USEC_TIMEOUT` is 100000 (100 ms), so the default wait is 2
seconds. The poll is `udelay(1)` per iteration. `-ETIME` is
`SMU_RESP_NONE` ("SMU: No response"), logged with `dev_err` under a rate
limit. It does not set `SMU_FW_HANG` (only `-EREMOTEIO` does).
`notify_unload()` ignores the return, so the caller still succeeds. The
driver does stop waiting and continues teardown, including the later RLC
stop in `smu_disable_dpms()`.

The old helper passes one parameter of 0 (`num_args = 1`). The new call
leaves `num_args` at 0. `__smu_msg_v1_send()` writes 0 into every unused
argument register, so the mailbox contents stay the same. Only the wait
changes.

**Step 2.4**
Record: The change matches the existing `smu_msg_args.timeout` contract
(`0` means default) and the same `ctl->ops->send_msg()` pattern already
used in `smu_v15_0_0_ppt.c`. Designated initializers zero `flags`,
`num_args`, and `num_out_args`. `smu_v15_0_8_init_msg_ctl()` sets
`ctl->ops = &smu_msg_v1_ops` during early init, before hw_fini. Risk: if
firmware never answers, this busy-wait grows from 2 seconds to 5 seconds
on unload or suspend. If firmware answers in between, the error goes
away and teardown waits until the unload handshake finishes.

## PHASE 3: GIT HISTORY

**Step 3.1**
Record: `git blame -L 1280,1290` attributes
`smu_v15_0_8_notify_unload()` to `2beedc3a92b726` ("drm/amd/pm: Add
initial support for smu v15_0_8", Hawking Zhang, committed 2026-03-23).
That support is in this tree. The short-timeout call has been there
since the driver was added.

**Step 3.2**
Record: No `Fixes:` tag. The introducing commit is the initial
`smu_v15_0_8` support above, and it is an ancestor of HEAD.

**Step 3.3**
Record: Recent history of this file is metrics, Q10 unit fixes, and a
memleak fix. No earlier timeout change for this message. The `v2` line
is a review revision, not "patch X/Y". Standalone.

**Step 3.4**
Record: Asad Kamal already has `smu_v15_0_8` work in this tree (mode2
reset, GPU metrics, memory temperature). Lijo Lazar owns the SMU
message-control API; the v2 note is his request to call `msg_ctl`
directly. Alex Deucher committed it.

**Step 3.5**
Record: No prerequisite commit. `struct smu_msg_args.timeout`,
`smu_msg_v1_send_msg()`, and `smu_v15_0_8_init_msg_ctl()` are already in
this tree. The patch can be applied on its own.

## PHASE 4: MAILING LIST AND EXTERNAL RESEARCH

**Step 4.1**
Record: This checkout does not contain the commit, so `b4 dig -c <sha>`
cannot be run here. lore.kernel.org and patchwork returned an Anubis
challenge; git.kernel.org cgit searches timed out. A web search found
the subject in Alex Deucher's amd-drm-next-7.4 pull (10 Sep 2026,
https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html), listed with two other Asad Kamal
commits that are not part of this change. The original patch thread,
series revisions beyond the in-message `v2` note, and any NAK were not
retrieved.

**Step 4.2**
Record: From the commit tags, Lijo Lazar reviewed it and Alex Deucher
signed it off. The full original recipient list from `b4 dig -w` is
unverified.

**Step 4.3**
Record: No `Reported-by:` and no bug-report URL. No syzbot, bugzilla, or
user count was found.

**Step 4.4**
Record: The pull lists this as one commit, not a numbered series. The
other two Asad Kamal commits in that pull (soc_v1_0 reset handler, reset
init) are separate.

**Step 4.5**
Record: No stable-list discussion was retrieved. Unverified whether
anyone nominated or rejected it for stable.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1**
Record: `smu_v15_0_8_notify_unload()` is modified.
`smu_v15_0_8_system_features_control()` is the only caller and is not
modified.

**Step 5.2**
Record: Call chain, from the code in this tree:
- `smu_hw_fini()` → `smu_smc_hw_cleanup()` → `smu_disable_dpms()`
- `smu_system_features_control(smu, false)` (macro in `smu_internal.h`)
- `smu_v15_0_8_system_features_control()` →
  `smu_v15_0_8_notify_unload()`
`smu_smc_hw_setup()` calls the same hook with `enable=true`, which does
not send the unload message. `smu_v15_0_8` does not implement
`notify_rlc_state`, so that call is a no-op (`smu_ppt_funcs` default 0).
`smu_disable_dpms()` can still stop RLC afterward when GC is at least
9.4.2 and this is not an SR-IOV VF.

**Step 5.3**
Record: The new path calls `smu_msg_v1_send_msg()`: mutex, message-map
check, pre-poll, write of the message register, post-poll for
`args->timeout`, then `smu_msg_v1_decode_response()`.

**Step 5.4**
Record: Reachable from driver unload and from suspend/resume hw_fini for
MP1 `IP_VERSION(15, 0, 8)` only (`amdgpu_smu.c` selects
`smu_v15_0_8_set_ppt_funcs`). Skipped for SR-IOV VFs, while
`amdgpu_in_reset()`, and when `adev->scpm_enabled` (the caller never
enters `smu_system_features_control(false)`). Not a syscall hot path. An
unprivileged user cannot send this message directly; they can trigger it
by unloading the module or suspending, which typically needs privilege.

**Step 5.5**
Record: `smu_v13_0_6_notify_unload()` still uses
`smu_cmn_send_smc_msg()` with the default timeout. This patch does not
change that copy. The 2023 v13.0.6 patch that added the message said
firmware must be told before the driver halts RLC.

## PHASE 6: THIS TREE

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`. The file and the short-timeout call are
present at `smu_v15_0_8_ppt.c:1280-1289`. The bug arrived with the
driver in March 2026, which this release already contains.

**Step 6.2**
Record: The pre-change function text matches the diff's "before" side.
`smu_msg_args.timeout` and `ops->send_msg` exist. Expected to apply
cleanly.

**Step 6.3**
Record: `git log --grep=timeout --
drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c` is empty. No other
fix for this timeout is in this tree.

## PHASE 7: SUBSYSTEM

**Step 7.1**
Record: AMDGPU power management, SMU 15.0.8 (MP1 15.0.8; HBM stacks,
XGMI, partition metrics, mode2 reset). Driver-specific. Criticality:
IMPORTANT for machines with that GPU, peripheral for everyone else.

**Step 7.2**
Record: The file is actively changing in 7.3 (metrics, thermal alerts,
Q10 conversions, a null-deref fix, a memleak fix). The bug is as old as
the driver in this tree, not a last-week regression.

## PHASE 8: IMPACT AND RISK

**Step 8.1**
Record: Users of AMD GPUs whose MP1 IP is 15.0.8. Config- and device-
specific.

**Step 8.2**
Record: Trigger is DPM disable during hw_fini (module unload or
suspend), when firmware takes more than 2 seconds to answer
`PrepareMp1ForUnload`. The commit says this happens under load or slow
firmware. Reset and SR-IOV VF skip it. Not an unprivileged userspace
trigger.

**Step 8.3**
Record: Verified failure is `-ETIME` / `dev_err("SMU: No response")`,
then unload continues because the return is ignored. The driver also
stops waiting and can stop RLC while that firmware message is still
outstanding. A hang or failed resume from that race is plausible from
the call order and from the older v13.0.6 rationale, and it is not
demonstrated in this commit message. Severity of the verified symptom:
MEDIUM (false SMU error on suspend/unload, handshake cut short). Not a
confirmed oops, data corruption, or CVE.

**Step 8.4**
Record: Benefit is a correct wait on a real firmware handshake for
hardware this tree already drives. Risk is low: one extra field on one
message, same mailbox writes, worst case an extra 3 seconds of `udelay`
if firmware never answers. Benefit outweighs that risk.

## PHASE 9: SYNTHESIS

**Step 9.1**
For: real timeout bug in code this tree has; 2s default vs a 5s firmware
response; false `SMU: No response` on unload/suspend; teardown continues
while the unload message can still be in flight; small and obviously
correct; reviewed by the SMU message-control maintainer; no new API;
applies to this tree with the helpers it needs.

Against: no public reporter or crash trace; `notify_unload()` already
ignores the error; wording is "may be too short"; only one new SMU
version; a dead firmware response busy-waits 5 seconds instead of 2.

Unresolved: original lore thread and any stable discussion (Anubis /
cgit timeout). Those gaps do not change the code behavior verified
locally.

**Step 9.2**
1. Obviously correct and tested? PASS. Timeout field is defined as "0 =
   default"; reviewer is the API owner. No separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Slow `PrepareMp1ForUnload`
   produces a real `-ETIME` on unload/suspend for this GPU.
3. Important? PASS, as a hardware timing quirk on the power-management
   teardown path. Verified severity is a false SMU error and a cut-short
   firmware handshake, not a proven panic.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS. Same message, longer wait.
6. Applies to this tree? PASS. The old function and the `smu_msg_args`
   timeout plumbing are both here.

**Step 9.3**
Record: Hardware timing workaround for one existing driver, same class
as a device quirk. Not a new device ID, DT change, build fix, or
documentation fix.

**Step 9.4**
This 7.3.6 tree already ships SMU 15.0.8 and waits only 2 seconds for
the unload message. The patch makes that one wait 5 seconds, leaves the
mailbox payload unchanged, and does not add an API. Machines with this
GPU hit the path on suspend and driver unload.

**YES**

 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index 4f820db5f8dd2..62423f486017f 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -72,6 +72,9 @@
 
 #define NUM_JPEG_RINGS_FW	10
 
+/* Custom 5-second timeout (in us) for unload messages */
+#define SMU_V15_0_8_MSG_TIMEOUT_US	(5 * 1000 * 1000)
+
 #define to_amdgpu_device(x) (container_of(x, struct amdgpu_device, pm.smu_i2c))
 
 #define SMU_15_0_8_FEA_MAP(smu_feature, smu_15_0_8_feature)                    \
@@ -1279,12 +1282,18 @@ static int smu_v15_0_8_register_irq_handler(struct smu_context *smu)
 
 static int smu_v15_0_8_notify_unload(struct smu_context *smu)
 {
+	struct smu_msg_ctl *ctl = &smu->msg_ctl;
+	struct smu_msg_args args = {
+		.msg     = SMU_MSG_PrepareMp1ForUnload,
+		.timeout = SMU_V15_0_8_MSG_TIMEOUT_US,
+	};
+
 	if (amdgpu_in_reset(smu->adev))
 		return 0;
 
 	dev_dbg(smu->adev->dev, "Notify PMFW about driver unload");
 	/* Ignore return, just intimate FW that driver is not going to be there */
-	smu_cmn_send_smc_msg(smu, SMU_MSG_PrepareMp1ForUnload, NULL);
+	ctl->ops->send_msg(ctl, &args);
 
 	return 0;
 }
-- 
2.53.0

