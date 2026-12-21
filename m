Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873622;
	b=tMLiq3qzEyNpJY2mCk4BKUZCGEuCZo6LbzznIX7FJNGGbSGgOvwnnomJsOnBsWr6RTi4
	 qrO2h8L54o2Gpj3AvX02vc7pvbXP5v4+NXT1xHndaWIoQVAs/qrMPy5Yfz+w6jXFNAkCV
	 zEfXp+8nYQNiIocIycvgjt9E3cl05SD4pPvCp96AKRdDBpbmnG5fW30kM5n2bnaxTc4m8
	 XuwU1P7gi5oIGTG3DuRCePiKHTCzlxGzkgmZVMd/wVAqo4jUlCsvvm0P5Z8ZBQXv7yeKZ
	 h2JHjHL7/z2ITVL9f6o8TEbq3t5sMtU4JbL2VUs+S9DOm56PvCUJLtkdq/d35C9tT9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=op50b/LgJvDDBNaA3hSR80as8mgpUwk7O9bfFD02fUc=;
	b=OprhNz66DRYV9BZqex9G1Ba90P9qKphBOO8IXbkURvfC56HjSQZwbrsEHhsjylfmFcEj
	 bKV7aJ7UJ0MQkYml8+OVYxn5DCuNKJKEi/HdfRToO16EBkxEM4RwjweSprF4L+3fFqIna
	 tkOQRgfMgjTaJ/628HeQCyxo3QuK6i6nEQrRgaRKuIFOiwE9z89NcxiIMrH9tvzH9jsAG
	 cjDge09eypHaFrbow3+xkEh57FoBNKPH1Cujcb4qxdubDfb/g5SZc7vtEAToQmUUb1yjz
	 CGl/+WxgyxmH78y/GMhggOXOWIm5U2ez5zPZcSMj5z55esLGvAgLdGNQnX1td36hjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcIYzJj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EDA606A64A;
	Mon, 21 Dec 2026 17:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcIYzJj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB201F000DA;
	Mon, 21 Dec 2026 17:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873621;
	bh=op50b/LgJvDDBNaA3hSR80as8mgpUwk7O9bfFD02fUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YcIYzJj87Av0uV2rBfms8gRhACMxieXRi7hljRjaQEVVt5oPVlAZYbQiTi5jiI5dt
	 gRDoCWx0zy0FSnfrVU+RPMjV4vHC0taOJU8GciRXM9wi6dpYd6w32NfvDoFc7N3n9B
	 POAPByZLhZbp67+lwSuox3AuUaVvktrapoy9xlickrdgnudg16DCpEdp21L8qY9xdv
	 uPpNUPecIDV/ivqaTW77jIVasNaNj+wr/E6yi6PJgM5TuYijYypaImWeKJqPncZrhV
	 k8uPM0I5R6fWgR0tIvQwUlUvDwsqm479sn6d0KeLXlytzbMiQZlJI84ngOd2cy1G4n
	 u7wXniIrJXg3Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukul Joshi <mukul.joshi@amd.com>,
	Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Joseph Greathouse <joseph.greathouse@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	Felix.Kuehling@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdkfd: set CP_HQD_PQ_CONTROL.SCOPE to SYSTEM for GFX 12.1
Date: Mon, 21 Dec 2026 11:52:25 -0500
Message-ID: <20261221171316.1184659-230-sashal@kernel.org>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit b2adbdf861e35a8e774f98b3c46dfa9e8dff9196 ]

On GFX 12.1, ring buffers may be mapped with a non-coherently
cached memory type. In that case the queue fetch can observe stale
packets, since the packet producers (CPU or other GPUs) do not keep the
device-side cache coherent.

Set CP_HQD_PQ_CONTROL.SCOPE=3 (SYSTEM) so the queue fetches use
system scope and pick up the latest packets. Apply this to compute queue
MQDs and to MES-managed queues.

Without this, the queue can consume stale packets for long periods,
causing severe slowdowns and, in the worst case, application hangs.

Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Signed-off-by: Joseph Greathouse <joseph.greathouse@amd.com>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b2adbdf861e3` to the checked-out **v7.3.6** tree. This tree
can map GFX 12.1 queue rings as noncoherent, yet its KFD AQL and MES
ring descriptors leave the queue-fetch scope at zero. The two-line fix
sets system scope on both paths. AMD reports that stale packet fetches
can severely slow or hang an application. Both patched objects built,
and a register-value test verified the intended change. [Original
patch](https://lore.kernel.org/amd-
gfx/20260915150013.336222-1-mukul.joshi@amd.com/)

For complete queue coverage, also take upstream follow-up
**`977b7437170e`** after this commit. It extends the fix to KFD PM4
queues and kernel compute queues. I verified that it applies cleanly on
top of the candidate in a private copy of v7.3.6. [Follow-up and
rationale](https://lore.kernel.org/amd-
gfx/20260915214929.461862-1-mukul.joshi@amd.com/)

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `drm/amdkfd`. Action `set`. The stated intent is to
make GFX 12.1 queue fetches use system scope. |
| 1.2 | `Reviewed-by: Harish Kasiviswanathan
<Harish.Kasiviswanathan@amd.com>`. `Signed-off-by:` Joseph Greathouse
`<joseph.greathouse@amd.com>`, Mukul Joshi `<mukul.joshi@amd.com>`, and
Alex Deucher `<alexander.deucher@amd.com>`. These are all the trailers.
Git identifies Joshi as author and Deucher as committer. |
| 1.3 | The author explains that a CPU or peer GPU can write new packets
while the consuming GPU retains stale cached contents. He reports
prolonged slowdowns and possible application hangs. The message
identifies GFX 12.1 and gives no kernel release, reproducer, trace, or
timing measurement. |
| 1.4 | This is an explicit correctness fix. The observable failure is
that a queue can keep consuming stale packets after its producer has
written new ones. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 | `mes_v12_1.c` gains one line in `mes_v12_1_mqd_init()`.
`kfd_mqd_manager_v12_1.c` gains one line in `update_mqd()`. Total
**+2/−0**, confined to AMD queue descriptor programming. |
| 2.2 | **MES:** the initializer starts from `0x00308509`, whose scope
bits are zero. The new `REG_SET_FIELD()` sets them to `3` before the
descriptor is stored. **KFD:** `update_mqd()` rebuilds the control word.
The new OR sets scope to `3` inside the `KFD_QUEUE_FORMAT_AQL` branch.
Both edits affect normal queue setup. |
| 2.3 | Hardware cache-coherency programming. The GFX 12.1 header
defines the shift as `0x10` and the mask as `0x00030000`, so the two
expressions encode the same value in bits 17–16. |
| 2.4 | The fix is surgical. A before-and-after test of the register
expressions found exactly those two bits changed for MES and KFD AQL
across nine ring sizes. KFD PM4 produced its original value for every
size. |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the MES block to `e220edf2d6fd` and the KFD AQL
block to `01bbc4a4b947`, the respective initial GFX 12.1
implementations. Both are ancestors of local `HEAD` and first appeared
in the v7.0 release cycle. GFX 12.1 noncoherent mapping support was also
present by v7.0-rc1 in `c93f9b7db8b4`. |
| 3.2 | The candidate has no `Fixes:` trailer. The provenance above
comes from line blame, commit inspection, and release ancestry. |
| 3.3 | Recent local changes cover queue restore, EOP ring sizing, and
MES setup. The candidate was a standalone submission. The later PM4/KCQ
commit extends its coverage. |
| 3.4 | Joshi wrote the original GFX 12.1 KFD MQD manager. His local
subsystem history also includes GFX 12.1 queue placement and CU masking.
`MAINTAINERS` lists Felix Kuehling for KFD and Deucher for AMDGPU. |
| 3.5 | No prerequisite backport was identified. I checked the related
upstream `570e038ce2bf`, which programs the separate
`coherent_aql_mtype` descriptor word. The candidate uses neither that
word nor its helper. The local mapping policy already permits
`MTYPE_NC`, and the candidate builds against the local headers. |

### Phase 4 · Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the original submission by patch ID. `-a` found
one revision, v1, dated September 15, 2026. The retrieved thread
contained the submission with Harish’s review trailer. It contained no
objection, change request, or stable nomination. [Original
thread](https://lore.kernel.org/amd-
gfx/20260915150013.336222-1-mukul.joshi@amd.com/) |
| 4.2 | `b4 dig -w` identified Joshi, `amd-gfx@lists.freedesktop.org`,
Harish Kasiviswanathan, and Joseph Greathouse. The recipient list
establishes distribution. The review trailer identifies the reviewer. |
| 4.3 | There is no `Reported-by:` or bug-report `Link:`. An AMD-list
search for the stale-packet symptom returned the original patch. The
author’s account establishes the reported impact. The number of affected
users is unknown. |
| 4.4 | A broader author-and-subject search found a separate PM4 follow-
up. Its v2 added kernel compute queues. The archived v2 patch ID matches
upstream `977b7437170e`. Its KFD hunk moves the candidate’s scope
setting into the common path, confirming the order of the two changes.
[Follow-up v1](https://lore.kernel.org/amd-
gfx/20260915184800.395995-1-mukul.joshi@amd.com/) · [Follow-up
v2](https://lore.kernel.org/amd-
gfx/20260915214929.461862-1-mukul.joshi@amd.com/) |
| 4.5 | Stable-list subject and symptom searches surfaced no relevant
nomination, objection, or reason to exclude the fix. One archive query
returned HTTP 503, so this finding is limited to the successful
searches. |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 | The candidate modifies two existing functions,
`mes_v12_1_mqd_init()` and KFD `update_mqd()`. |
| 5.2 | `mes_v12_1_queue_init()` calls the MES initializer for scheduler
and KIQ ring setup. KFD `init_mqd()` and the per-XCC
`update_mqd_v12_1()` call `update_mqd()`. The HIQ and DIQ managers also
register it as a callback. The AQL format check determines whether the
new KFD line executes. |
| 5.3 | MES constructs the control word with `REG_SET_FIELD()` and
stores it in `mqd->cp_hqd_pq_control`. The KIQ register-init path writes
that word to `regCP_HQD_PQ_CONTROL`. KFD obtains the typed descriptor
with `get_mqd()`, writes the control word, then calls `set_priority()`,
which writes a separate field. |
| 5.4 | An application with KFD device access reaches the AQL path
through `AMDKFD_IOC_CREATE_QUEUE` → `kfd_ioctl_create_queue()` →
`pqm_create_queue()` → device queue creation → `init_mqd_v12_1()` →
`init_mqd()` → `update_mqd()`. The handler maps the user’s compute-AQL
type to `KFD_QUEUE_FORMAT_AQL`. MES also reaches its initializer during
hardware initialization and resume. [KFD ioctl](‌/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c:381) · [MES queue
setup](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c:1459) |
| 5.5 | The local `gfx_v12_1_compute_mqd_init()` independently
constructs a kernel compute queue control word with scope zero. That is
the sibling path addressed by `977b7437170e`. [Kernel compute queue
initialization](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c:2508) |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. Both
zero-scope paths exist. The local GFX 12.1 memory controller selects
`MTYPE_NC` for applicable mappings, and KFD accepts the application’s
mapped buffer as its queue ring. [Memory-type
selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c:591) · [Ring buffer
lookup](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_queue.c:279) |
| 6.2 | `git apply --check --verbose` passed for the original upstream
diff. MES applied at a +20-line offset and KFD at −26. No edit was
needed. Both patched objects compiled with `CONFIG_DRM_AMDGPU=y` and
`CONFIG_HSA_AMD=y`. |
| 6.3 | Path-limited history searches and direct inspection found no
equivalent scope setting in either target block. The recent EOP and
restore fixes address different descriptor fields or operations. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** for users of the affected AMD GPU hardware. The
changed code governs compute queue and scheduler operation in
AMDGPU/KFD. |
| 7.2 | The last 20 AMD DRM commits in this checkout include GFX 12.1
initialization, power-management, and queue fixes. The subsystem is
active. The line-level history still traces these particular control
blocks to initial support. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is hardware- and configuration-specific.
The MES path requires AMDGPU on GFX 12.1. The user AQL path also
requires KFD support through `CONFIG_HSA_AMD`. |
| 8.2 | The reported trigger is a noncoherently cached ring whose
packets are updated by the CPU or another GPU. Ordinary processes with
the requisite device access can create AQL queues. The create ioctl has
no administrative capability flag. Trigger frequency is unmeasured. |
| 8.3 | **HIGH** for an affected workload. The author reports severe
slowdown and possible loss of application progress. The evidence
establishes an application-level failure mode. A system-wide hang, data
loss, or security impact was not demonstrated. |
| 8.4 | **High benefit for affected workloads, low backport risk.** Two
existing register fields are programmed during descriptor setup, the
patch applies cleanly, and the bit-level result was tested. The
remaining uncertainty is runtime behavior and performance on GFX 12.1
hardware. |

### Phase 9 · Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For inclusion:** the local tree has the affected mapping
policy, zero-scope descriptors, and a reachable AQL path. The author
documents a hang mechanism. The change has subsystem review, builds, and
passes the register test. **Limits:** PM4 and kernel compute queues need
the follow-up. Hardware reproduction, incident count, and measured
performance impact remain unverified. |
| 9.2 | The six requested criteria are assessed below. |
| 9.3 | This is a hardware-specific queue-programming correction. The
documented application hang qualifies it under the ordinary stable bug-
fix rule. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10) |
| 9.4 | Include the candidate for its standalone AQL and MES benefit.
The verified follow-up extends that benefit to the other affected queue
types. |

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The field mask and encoding
agree. Both objects built. Before-and-after testing verified the
descriptor change. Hardware validation remains unverified. |
| Fixes a real user-facing bug | **PASS** | AMD documents stale packet
consumption. The local tree implements the stated memory type and queue
path. |
| Important issue | **PASS** | An affected compute application can hang.
|
| Small and contained | **PASS** | Two insertions in two GFX 12.1
functions. |
| No new features or APIs | **PASS** | The diff only sets an existing
descriptor field. |
| Applies to the local tree | **PASS** | Both upstream hunks applied
without modification and compiled. |

### Verification

- **Phase 1** — Read the full Git commit object and trailers. The
  subject search on local `master` had no match. The path-limited search
  on `origin/master` located `b2adbdf861e35a8e774f98b3c46dfa9e8dff9196`.
  An ancestry check confirmed it is in upstream history.
- **Phase 2** — Checked the diffstat, both hunks, register default,
  mask, shift, and `REG_SET_FIELD()` definition. `git show --check`
  passed. Compiled and ran before-and-after register expressions
  extracted from the sources for nine power-of-two ring sizes from 4 KiB
  through 1 MiB.
- **Phase 3** — Blamed both target blocks and the memory-type selection.
  Checked the introducing commits against local `HEAD` and release tags.
  Read path-limited file, function, and author histories, the related
  memory-type patch, and the maintainer entries.
- **Phase 4** — Ran `b4 dig` in match, revision, recipient, and mbox
  modes. Read the original mail and searched the AMD and stable archives
  with `lei`. Direct web retrieval failed. A follow-up `b4` request
  returned HTTP 503, but `lei` retrieved both follow-up revisions and
  the review reply. A corrected mail parser read the multipart reply,
  and `git patch-id --stable` independently matched v2 to
  `977b7437170e`.
- **Phase 5** — Semcode was unavailable. Source searches and function-
  body inspection verified the ioctl dispatch, queue-format conversion,
  MQD callback registration, per-XCC calls, MES initialization, register
  write, and sibling kernel compute path.
- **Phase 6** — Checked the release tag, Makefile version, exact `HEAD`,
  working files, relevant history, and patch application. Built both
  objects from patched v7.3.6 sources in a private directory. Verified
  the resulting ELF objects and their recorded compiler input paths. The
  follow-up passed a separate apply check on top.
- **Phase 7** — Read the AMDGPU and KFD Kconfig entries, hardware IP
  selection, and the last 20 path-limited AMD DRM commits.
- **Phase 8** — Cross-checked the author’s failure description against
  the local memory mapping, queue buffer lookup, and ioctl permissions.
  The local GPU reports **GFX 11.5.0**, so there was no GFX 12.1 runtime
  reproduction or benchmark.
- **Phase 9** — Compared the verified scope, user impact, tests, and
  applicability with the checked-out stable rules. The recommendation
  rests on the local code and the documented failure mechanism.

**YES**

 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             | 1 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index fc1ca084e4f93..595e79358e45e 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -1317,6 +1317,7 @@ static int mes_v12_1_mqd_init(struct amdgpu_ring *ring)
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, RPTR_BLOCK_SIZE,
 			    ((order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1) << 8));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 1);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, SCOPE, 3);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
index b1fd988cbcfc9..8526e813f3e52 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
@@ -329,6 +329,7 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 		/* GC 10 removed WPP_CLAMP from PQ Control */
 		m->cp_hqd_pq_control |= CP_HQD_PQ_CONTROL__NO_UPDATE_RPTR_MASK |
 				2 << CP_HQD_PQ_CONTROL__SLOT_BASED_WPTR__SHIFT |
+				3 << CP_HQD_PQ_CONTROL__SCOPE__SHIFT |
 				1 << CP_HQD_PQ_CONTROL__QUEUE_FULL_EN__SHIFT;
 		m->cp_hqd_pq_doorbell_control |=
 			1 << CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_BIF_DROP__SHIFT;
-- 
2.53.0

