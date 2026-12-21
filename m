Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873554;
	b=IBHKw6L+FyF5nfDIvemwKs373z/keGkxH+ijyebJw8yq5Bo0IHzSm+fgiJNgx6PlnZSl
	 fT1/ySgbQ4pP8/2aFC7mboLxguTG5YPERglcumo2ShfNS9SEPfedAarV3NLSHQXeEe+PL
	 gBj7a2xK03Eh5ctvZsPr2yo1q9xFo/KGOTyc5b/G/GHxJ8ehPabWXB71OkjgZc8AFFQYS
	 qHRf5NQOhpDlLYzsUrZwC2QbKlRvCgAHV0/fUqI193mM1iURi3OSGvPaCzL7oRCN5nlVg
	 8dDM52UDfekYQGPnZrQPxIwNuh552JquPY9Zf0eKS7DqBFX2zu99rNUI9tFQRIZCVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QWOItC9FoRfU9oxm+h9fsk7rbINEvrFMQIoMaesc5eA=;
	b=MSMjpXo31teuhoSD11htKxSZlqipL8o6SPVkeI6RtOzG8PGmuAVX1/Rb4Od+F44hjVwd
	 rVeNv4/y1nxl01d6rzpar2mpjK8cTWykkTEEeFhBkvv0pnzScO2zIulF3Yirb5SMNPLJz
	 AJa4avuKwa3M6Tpp0FamUt7KpRQRfmbZMWJYXai+Zz1vC28oh4cNJ/QIu4JRENyNVUr6a
	 b5j/HZO+p5+opPthfM6wzQ6GT/Cr8i5erwk3Meuys6iBn4vXLi61C7hDJDDaxh+IVdxDq
	 w8nv8xuIaUD7ChgAYgCzpFtBmVr5+RXMpz3J4+nOtGGBAeimqdoa7Dt84+ZO6gKqlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brxu+VDI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADA36090855;
	Mon, 21 Dec 2026 17:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brxu+VDI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946E21F000D9;
	Mon, 21 Dec 2026 17:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873554;
	bh=QWOItC9FoRfU9oxm+h9fsk7rbINEvrFMQIoMaesc5eA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=brxu+VDIV5/+MUi1SPe6r/ITfvajjvXCa4VKii77a2p2hpLXYgADuvGZmYK3I2d6n
	 LQm7tdOulubAgVqiXlI05UdfcuwjnS2mOCSln7f/y3TjEM2fYIomtzS3s+c/jR5B4m
	 YRyZSm+xkXgSjbuYCdvS1rkdUE5D+nQRl0/JiturrT/ZxpBgXJ3nUptZH+ut7R3RDJ
	 q0CwaVXhnm6NnYdRStDw+OtSMnJMxwCXQUH3RZV3+l4lS4G15DauU87fJBzHkMp5I6
	 Xnm0bt82r+WW6QU0ZXz29NNZfQZFU+/5j8dQHbnEZepcUzUaVLSF4iEx0BtlNt0CVr
	 Ks6ibEd4CJfvg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lijo Lazar <lijo.lazar@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Felix.Kuehling@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Fix kfd device lock during partition
Date: Mon, 21 Dec 2026 11:51:47 -0500
Message-ID: <20261221171316.1184659-192-sashal@kernel.org>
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

From: Lijo Lazar <lijo.lazar@amd.com>

[ Upstream commit 09b336c57518f363eeca7d1e2f8da041fcb613ae ]

The compute partition switch locked the kfd device, freed it during the
pre-switch teardown, and then unlocked at the end - by which point
adev->kfd.dev referenced the newly reinitialized device, so the unlock
landed on the wrong object and the per-device lock was never balanced.

Add a dedicated prepare function to unwind and clean up kfd device.
Don't use the global lock during teardown. A new device is created after
partition switch; hence there is no need to do 'unlock' on a different
object after the switch.

User is not supposed to run any process on the device during partition
switch. Keep acquire/release semantics for init_complete so that the
device remains unavailable for a process till its reinitialization is
complete.

Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `09b336c57518` to the checked-out v7.3.6 tree.** A successful
compute-partition switch can leave two KFD counters at `-1`. Teardown
decrements the global suspend counter even though the switch acquired
only a per-device lock. After reprobe, the switch decrements the
replacement device’s counter, which started at zero. The next KFD
suspend can consequently skip process suspension. The patch fixes both
accounting errors, applies cleanly, and builds against this checkout.
[Local counter implementation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_device.c:1124) · [Upstream diff](http
s://git.kernel.org/linus/09b336c57518f363eeca7d1e2f8da041fcb613ae)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amdgpu`, action `Fix`. The claimed intent
is to correct KFD device locking across a compute-partition switch. |
| 1.2 Tags | `Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>`,
`Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>`, `Signed-off-by: Alex
Deucher <alexander.deucher@amd.com>`. These are the complete trailers. |
| 1.3 Body | The author describes locking one KFD device, destroying it,
then unlocking its replacement. The proposed fix separates partition
teardown from driver removal and publishes the replacement’s readiness
before a process can bind to it. The message gives no affected release,
observed crash, or test result. |
| 1.4 Hidden fix | The lock fix is explicit. Inspection also establishes
a concrete consequence of the global decrement that the message does not
spell out: it changes when suspend and resume act on KFD processes. |

## Phase 2 — Diff analysis

**2.1 Record:** Seven files under `drivers/gpu/drm/amd`, with 45
additions and 24 deletions. The following inventory covers the changed
functions, declarations, and control paths.

| File | Added / removed | 2.2 Record: behavior before and after |
|---|---:|---|
| `amdgpu/amdgpu_amdkfd.c` | +19 / −0 | New
`amdgpu_amdkfd_prepare_partition_switch()` checks the old device for
users. On success it clears `adev->kfd.init_complete`, finalizes the old
KFD, clears its pointer, and subtracts its VRAM contribution. A busy
result returns before teardown. |
| `amdgpu/amdgpu_amdkfd.h` | +6 / −0 | Declares the two new internal
helpers and supplies the `kgd2kfd_device_fini()` stub for builds without
KFD. |
| `amdgpu/amdgpu_xcp.c` | +4 / −2 | `amdgpu_xcp_pre_partition_switch()`
previously called ordinary removal and returned zero. It now calls
partition preparation and propagates its error. |
| `amdgpu/aqua_vanjaram.c` | +1 / −10 |
`aqua_vanjaram_switch_partition_mode()` delegates the busy check to
preparation, exits on failure, and drops the post-reprobe unlock. |
| `amdgpu/soc_v1_0.c` | +1 / −10 | `soc_v1_0_switch_partition_mode()`
makes the same three control-flow changes. |
| `amdkfd/kfd_device.c` | +8 / −2 | `kgd2kfd_device_init()` publishes
readiness with a release store after node initialization. The existing
cleanup and free move into `kgd2kfd_device_fini()`. Ordinary
`kgd2kfd_device_exit()` calls that helper and then performs its global
unlock. |
| `amdkfd/kfd_flat_memory.c` | +6 / −0 | `kfd_init_apertures()` acquire-
loads the KFD readiness flag and skips an incomplete device before
creating per-process device data. |

**2.3 Record:** This is a lock-counter and object-lifetime bug.
`kgd2kfd_check_and_lock_kfd()` increments the old object’s
`kfd_dev_lock` and releases `kfd_processes_mutex` before returning. The
defect concerns which counter is decremented. In particular, the code
establishes neither a stuck mutex nor a dereference of the freed object
at the final unlock. [Lock and unlock
implementations](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_device.c:1529) · [AMDGPU unlock
wrapper](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c:828)

**2.4 Record:** The fix preserves the busy check, resource cleanup, VRAM
accounting, and ordinary removal’s global unlock. It also distinguishes
two readiness flags correctly: clearing the AMDGPU-side flag leaves the
old KFD object’s own flag available to its cleanup routine. The main
regression-sensitive area is process binding during reinitialization.
The acquire/release pair covers publication of the new device’s
initialized state. [Existing cleanup guard](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_device.c:980) · [Patch and
review](https://lore.kernel.org/amd-
gfx/20260909075121.598208-1-lijo.lazar@amd.com/)

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and release | `96f75f959446` changed partition locking from
a global counter to a per-device counter while the switch continued to
destroy and reprobe the device. It first appears in the v6.17 release
cycle. `6cca686dfce7` later added the global decrement to device exit
for hot-unplug support, first present in the v7.0 release cycle. Both
commits are ancestors of local `HEAD`. |
| 3.2 Fixes target | There is no `Fixes:` trailer. I inspected the two
introducing diffs identified by blame and verified their ancestry
directly. |
| 3.3 Related history | `9cb18287d8f1` added the Aqua Vanjaram switch,
`f268cef77e86` extracted the common pre/post helpers, and `a93689613563`
added the SoC v1.0 callbacks. All are in this checkout. The candidate
was submitted as patch 1 of 2. |
| 3.4 Author | Lijo Lazar authored the original Aqua Vanjaram switching
code and has recent AMDGPU contributions. Local `MAINTAINERS` lists Alex
Deucher as an AMDGPU maintainer and Felix Kuehling as KFD maintainer. |
| 3.5 Dependencies | All helpers, counters, and callbacks used by the
candidate exist locally. Patch 2, `b75fec1cdedb`, deletes two wrappers
left unused by patch 1. The candidate builds independently. |

## Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID and
found one revision, posted September 9, 2026. Mukul Joshi asked about
brace formatting and whether other readiness reads needed acquire
semantics. Lazar explained that the check belongs before process
binding. Joshi supplied his review. The retrieved thread contains no NAK
or stable nomination. [Review thread](https://lore-
kernel.gnuweeb.org/amd-
gfx/20260909075121.598208-1-lijo.lazar%40amd.com/T/) |
| 4.2 Recipients | `b4 dig -w` listed `amd-gfx`, Hawking Zhang, Alex
Deucher, Felix Kuehling, Mukul Joshi, and Xiang Liu, along with the
author. Joshi was the recorded reviewer. |
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The retrieved discussion contains no independent incident report,
hardware test result, or affected-user count. |
| 4.4 Series | Patch 2 removes unused wrappers. It adds no locking or
initialization logic needed by patch 1. [Companion
patch](https://lore.kernel.org/amd-
gfx/20260909075121.598208-2-lijo.lazar@amd.com/) |
| 4.5 Stable history | The stable-list mirror returned no exact-subject
match. A broader search found discussion of `45da20e00d5d`, which checks
for outstanding KFD process cleanup before switching. That fix is
present locally and addresses a different failure. [Related stable-list
discussion](https://lore-
kernel.gnuweeb.org/stable/20251111004552.140560559@linuxfoundation.org/)
|

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | Eight implementation functions are added or changed,
as listed in Phase 2. The header also gains the configuration stub. |
| 5.2 Callers | Both hardware switch callbacks call common XCP
preparation. With the patch, preparation calls the new AMDGPU helper,
which calls KFD finalization. Ordinary device exit also calls
finalization. The AMDGPU device-init wrapper calls
`kgd2kfd_device_init()` during bring-up and reprobe. `create_process()`
calls `kfd_init_apertures()`. |
| 5.3 Callees | The busy check consults per-device process accounting
under `kfd_processes_mutex`. Finalization cleans nodes, doorbells, GTT
resources, and the old object. Reprobe allocates a zeroed `kfd_dev`.
Initialization registers topology nodes before publishing completion,
which explains why process enumeration needs the readiness check. |
| 5.4 Reachability | The `current_compute_partition` sysfs store reaches
`amdgpu_xcp_switch_partition_mode()` and then the platform callback
under `xcp_lock`. On the process side, opening `/dev/kfd` reaches
`kfd_create_process()`, `create_process()`, and aperture setup. These
are process-context paths. [Sysfs store](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c:1643) · [KFD
open](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c:193) |
| 5.5 Similar paths | Both platform implementations contain the same
wrong-object unlock. Ordinary device removal is a distinct caller that
uses the global unlock. Splitting finalization lets each caller retain
its intended accounting. |

## Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `HEAD` is `1a0388846138`, exactly `v7.3.6`. Both
platform callbacks lock before teardown and unlock after reprobe. Common
teardown reaches `kgd2kfd_unlock_kfd(NULL)`. [Aqua
Vanjaram](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c:395) · [SoC
v1.0](/home/sasha/linux-cve/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c:705) ·
[Global decrement on exit](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_device.c:996) |
| 6.2 Backport difficulty | Clean apply. `git apply --check --verbose`
accepted all seven files, including both SoC v1.0 hunks despite their
line offsets. The unmodified patch compiled against an isolated copy of
this `HEAD`. |
| 6.3 Equivalent fix | The local process-count check, disconnect cleanup
(`6a0eed6acab0`), and mapping-clear guard (`7f9caa70aef0`) leave the two
erroneous decrements in place. I found no equivalent local fix. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for AMD GPU compute. The initiating
operation is hardware-specific, while the damaged global counter is
shared by KFD suspend and resume. |
| 7.2 Activity | The most recent 20 AMD DRM changes include GPU power
management, queue, display, and driver fixes. Blame and release ancestry
establish the age of this bug independently of that recent activity. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems using KFD on AMD hardware that supports
the affected compute-partition callbacks. The switch path requires
initialized KFD to set `AMDGPU_XCP_OPS_KFD`. |
| 8.2 Trigger | A successful change to a different supported partition
mode suffices. The sysfs attribute is owner-writable (`0644`) where
switching is supported. An ordinary unprivileged KFD open reaches
aperture creation. No timing race is required for the counter imbalance,
and deployment frequency is unverified. |
| 8.3 Severity | **HIGH for KFD correctness.** Starting from a balanced
global count of zero, partition teardown takes it to `-1`. A subsequent
first suspend increments it to zero, missing the `== 1` condition that
calls `kfd_suspend_all_processes()`. The corresponding resume can reach
the existing negative-counter warning. These are consequences verified
from control flow. A field crash, hang, or data loss was not verified.
[Suspend and resume conditions](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_device.c:1116) |
| 8.4 Trade-off | High benefit on affected systems, with low-to-moderate
regression risk. The patch fixes deterministic counter damage and
retains the ordinary removal path. The residual uncertainty is hardware
behavior during reconfiguration and concurrent process creation. |

## Phase 9 — Synthesis and stable criteria

**9.1 Record:** The local code, release ancestry, independent review,
clean application, compilation, and isolated lifecycle tests support
backporting. The considerations against are the seven-file
synchronization change, the literal patch-size rule, and the lack of a
hardware run. The recommendation rests on the demonstrated accounting
failure.

| 9.2 Record: stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Counter ownership follows
directly from the code. The affected objects compiled, and isolated
tests exercised success and failure paths. Hardware validation remains
unverified. |
| Fixes a real user-affecting bug | **PASS** | A supported
administrative operation leaves shared KFD suspend accounting
inconsistent. |
| Important issue | **PASS** | The incorrect count can suppress KFD
process suspension and reach a resume warning. |
| Small and contained | **FAIL** under the literal documented size limit
| The change is functionally contained and edits 69 lines. With standard
three-line context, the hunks contain 157 lines, exceeding the local
document’s 100-line limit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| No new feature or public API | **PASS** | The new helpers are driver-
internal. The existing sysfs and KFD interfaces are preserved. |
| Applies to this tree | **PASS** | All hunks apply without edits.
Builds passed with KFD enabled and disabled. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build-only,
or documentation exception applies.

**9.4 Record:** The demonstrated suspend-accounting failure warrants
taking the complete fix on v7.3.6 despite its context-inclusive size.
The companion cleanup is unnecessary.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, exact tag, and
`HEAD`. Read the upstream commit object and all trailers. The older
local `master` search missed the subject; the path-limited
`origin/master` search identified `09b336c57518`. |
| 2 | Read the full diff and parent implementations. `git show
--numstat` confirmed +45/−24. Counted 69 changed lines and 157 hunk
lines with three-line context. `checkpatch.pl` reported no diagnostics
on the diff. |
| 3 | Ran range-limited blame on all seven files, inspected the
introducing diffs, and checked ancestry against release tags and `HEAD`.
Reviewed path-limited file, author, dependency, and follow-up history. |
| 4 | Ran `b4 dig -c` and separately `-a`, `-w`, and `-m`. The installed
version rejected combining those options. The separate commands
succeeded and yielded a five-message thread. Direct lore web access
failed; the retrieved mbox and public mirrors supplied the discussion
and stable-search results. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and function-body
inspection to trace sysfs dispatch, platform callbacks, device
allocation and cleanup, topology registration, process creation, and
counter consumers. |
| 6 | Ran the clean-apply check, applied the candidate in a temporary
source tree, and verified all six changed C objects with
`CONFIG_HSA_AMD=y` and all four applicable AMDGPU objects with KFD
disabled. The first scratch build lacked a SELinux host-tool header;
restoring the headers from the same `HEAD` resolved it. Checked emitted
objects and helper symbols. The seven working-tree files had no diff. |
| 7 | Read the AMD KFD and AMDGPU `MAINTAINERS` entries and the 20 most
recent path-limited AMD DRM commits. |
| 8 | Inspected sysfs permissions, flag guards, zero allocation, counter
comparisons, and suspend/resume branches. Ran a userspace harness using
five actual patched lifecycle functions with mocked KFD operations. It
passed absent-device, flag-clear, busy, successful teardown/reprobe,
ordinary removal, and failed-reinitialization cases. |
| 9 | Compared the findings against the checked-out stable rules.
**Unverified:** an end-to-end partition switch, concurrent binding on
hardware, and field incidence. This host exposed neither `/dev/kfd` nor
the partition-switch sysfs attribute. |

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c   | 19 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h   |  6 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c      |  6 ++++--
 drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c   | 11 +----------
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.c        | 11 +----------
 drivers/gpu/drm/amd/amdkfd/kfd_device.c      | 10 ++++++++--
 drivers/gpu/drm/amd/amdkfd/kfd_flat_memory.c |  6 ++++++
 7 files changed, 45 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
index 6e5709e641c26..5f4b31a03da9e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -245,6 +245,25 @@ void amdgpu_amdkfd_device_fini_sw(struct amdgpu_device *adev)
 	}
 }
 
+int amdgpu_amdkfd_prepare_partition_switch(struct amdgpu_device *adev)
+{
+	struct kfd_dev *kfd = adev->kfd.dev;
+	int r;
+
+	if (!kfd)
+		return 0;
+	r = kgd2kfd_check_and_lock_kfd(kfd);
+	if (r)
+		return r;
+
+	adev->kfd.init_complete = false;
+	kgd2kfd_device_fini(kfd);
+	adev->kfd.dev = NULL;
+	amdgpu_amdkfd_total_mem_size -= adev->gmc.real_vram_size;
+
+	return 0;
+}
+
 void amdgpu_amdkfd_interrupt(struct amdgpu_device *adev,
 		const void *ih_ring_entry)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 8e0b3db5c15eb..71636d7b38a9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -177,6 +177,7 @@ void amdgpu_amdkfd_interrupt(struct amdgpu_device *adev,
 void amdgpu_amdkfd_device_probe(struct amdgpu_device *adev);
 void amdgpu_amdkfd_device_init(struct amdgpu_device *adev);
 void amdgpu_amdkfd_device_fini_sw(struct amdgpu_device *adev);
+int amdgpu_amdkfd_prepare_partition_switch(struct amdgpu_device *adev);
 int amdgpu_amdkfd_check_and_lock_kfd(struct amdgpu_device *adev);
 void amdgpu_amdkfd_unlock_kfd(struct amdgpu_device *adev);
 int amdgpu_amdkfd_submit_ib(struct amdgpu_device *adev,
@@ -451,6 +452,7 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device *adev, bool vf);
 bool kgd2kfd_device_init(struct kfd_dev *kfd,
 			 const struct kgd2kfd_shared_resources *gpu_resources);
 void kgd2kfd_device_exit(struct kfd_dev *kfd);
+void kgd2kfd_device_fini(struct kfd_dev *kfd);
 void kgd2kfd_suspend(struct kfd_dev *kfd, bool suspend_proc);
 int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc);
 void kgd2kfd_suspend_process(struct kfd_dev *kfd);
@@ -505,6 +507,10 @@ static inline void kgd2kfd_device_exit(struct kfd_dev *kfd)
 {
 }
 
+static inline void kgd2kfd_device_fini(struct kfd_dev *kfd)
+{
+}
+
 static inline void kgd2kfd_suspend(struct kfd_dev *kfd, bool suspend_proc)
 {
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
index b15af318784b5..f4bfaf5e1e26b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
@@ -689,14 +689,16 @@ void amdgpu_xcp_update_supported_modes(struct amdgpu_xcp_mgr *xcp_mgr)
 
 int amdgpu_xcp_pre_partition_switch(struct amdgpu_xcp_mgr *xcp_mgr, u32 flags)
 {
+	int ret = 0;
+
 	/* TODO:
 	 * Stop user queues and threads, and make sure GPU is empty of work.
 	 */
 
 	if (flags & AMDGPU_XCP_OPS_KFD)
-		amdgpu_amdkfd_device_fini_sw(xcp_mgr->adev);
+		ret = amdgpu_amdkfd_prepare_partition_switch(xcp_mgr->adev);
 
-	return 0;
+	return ret;
 }
 
 int amdgpu_xcp_post_partition_switch(struct amdgpu_xcp_mgr *xcp_mgr, u32 flags)
diff --git a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
index cddfe4015f531..699e797679ec8 100644
--- a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
+++ b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
@@ -391,15 +391,9 @@ static int aqua_vanjaram_switch_partition_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 		!adev->in_suspend)
 		flags |= AMDGPU_XCP_OPS_KFD;
 
-	if (flags & AMDGPU_XCP_OPS_KFD) {
-		ret = amdgpu_amdkfd_check_and_lock_kfd(adev);
-		if (ret)
-			goto out;
-	}
-
 	ret = amdgpu_xcp_pre_partition_switch(xcp_mgr, flags);
 	if (ret)
-		goto unlock;
+		goto out;
 
 	num_xcc_per_xcp = __aqua_vanjaram_get_xcc_per_xcp(xcp_mgr, mode);
 	if (adev->gfx.funcs->switch_partition_mode)
@@ -413,9 +407,6 @@ static int aqua_vanjaram_switch_partition_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 	ret = amdgpu_xcp_post_partition_switch(xcp_mgr, flags);
 	if (!ret)
 		__aqua_vanjaram_update_available_partition_mode(xcp_mgr);
-unlock:
-	if (flags & AMDGPU_XCP_OPS_KFD)
-		amdgpu_amdkfd_unlock_kfd(adev);
 out:
 	return ret;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
index 90d750d660b17..9bcbd262574b6 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
@@ -707,15 +707,9 @@ static int soc_v1_0_switch_partition_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 	if (adev->kfd.init_complete && !amdgpu_in_reset(adev))
 		flags |= AMDGPU_XCP_OPS_KFD;
 
-	if (flags & AMDGPU_XCP_OPS_KFD) {
-		ret = amdgpu_amdkfd_check_and_lock_kfd(adev);
-		if (ret)
-			goto out;
-	}
-
 	ret = amdgpu_xcp_pre_partition_switch(xcp_mgr, flags);
 	if (ret)
-		goto unlock;
+		goto out;
 
 	num_xcc_per_xcp = __soc_v1_0_get_xcc_per_xcp(xcp_mgr, mode);
 	if (adev->gfx.imu.funcs &&
@@ -729,9 +723,6 @@ static int soc_v1_0_switch_partition_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 	ret = amdgpu_xcp_post_partition_switch(xcp_mgr, flags);
 	if (!ret)
 		__soc_v1_0_update_available_partition_mode(xcp_mgr);
-unlock:
-	if (flags & AMDGPU_XCP_OPS_KFD)
-		amdgpu_amdkfd_unlock_kfd(adev);
 out:
 	return ret;
 }
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 43029b2022c02..b30f72fda2ff9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -952,7 +952,8 @@ bool kgd2kfd_device_init(struct kfd_dev *kfd,
 
 	svm_range_set_max_pages(kfd->adev);
 
-	kfd->init_complete = true;
+	/* Release pairs with the acquire in kfd_init_apertures(). */
+	smp_store_release(&kfd->init_complete, true);
 	dev_info(kfd_device, "added device %x:%x\n", kfd->adev->pdev->vendor,
 		 kfd->adev->pdev->device);
 
@@ -977,7 +978,7 @@ bool kgd2kfd_device_init(struct kfd_dev *kfd,
 	return kfd->init_complete;
 }
 
-void kgd2kfd_device_exit(struct kfd_dev *kfd)
+void kgd2kfd_device_fini(struct kfd_dev *kfd)
 {
 	if (kfd->init_complete) {
 		/* Cleanup KFD nodes */
@@ -991,6 +992,11 @@ void kgd2kfd_device_exit(struct kfd_dev *kfd)
 	}
 
 	kfree(kfd);
+}
+
+void kgd2kfd_device_exit(struct kfd_dev *kfd)
+{
+	kgd2kfd_device_fini(kfd);
 
 	/* after remove a kfd device unlock kfd driver */
 	kgd2kfd_unlock_kfd(NULL);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_flat_memory.c b/drivers/gpu/drm/amd/amdkfd/kfd_flat_memory.c
index 04c5e26f01ed9..da61d939b35c1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_flat_memory.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_flat_memory.c
@@ -396,6 +396,12 @@ int kfd_init_apertures(struct kfd_process *process)
 			continue;
 		}
 
+		/* acquire pairs with the release in kgd2kfd_device_init() */
+		if (!smp_load_acquire(&dev->kfd->init_complete)) {
+			id++;
+			continue;
+		}
+
 		pdd = kfd_create_process_device_data(dev, process);
 		if (!pdd) {
 			dev_err(dev->adev->dev,
-- 
2.53.0

