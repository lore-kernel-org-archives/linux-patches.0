Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875351;
	b=hfnngo/E+Zu90Gcmiw47VM58aZ+ilcdDAIlO/UYLs1TMxJImw6k6sCB9wYSSjCoOju73
	 Lwle3kbqAVI/ik+0N6bZexikHVm5yxItgR0uwMM0OcLC+Uwclov9UfUwXCAGXsjA6AeiA
	 f+DZbFVjLFQr9iGWMO/pIIuniABLsAJrGGbX9X9nkqG4D4icgD/g5SR+pmxeH1i1/G0ap
	 Clv2Exnd13hjJuWFfztOOgMv4NQF8cIm4hxtwGDblfvXZYUkZSP4qsEtfgS6/xyOyCYJM
	 H5pfH9AMWg/DcYI7lrwswAZjGf4HxkLy8zR3YZcBRYTYDD0E8spPkEmlrNH5LHAZQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OMq33i8B51MgYuc4VtRWZV3fNabYeeFUBW4KyOp3HZ4=;
	b=QBlVekGqrPCTbZSGrKTnbuZeYqGy0yCuKJ4divFpBer5A6MubQ+hPZQLm9/+KOj+ImwI
	 eGB08pOqteDFoEfkWCf4t0dNOAchaIwt81EaDlwT74kc9EJbLALXxRl+r2eX8JoyWmo/M
	 eyxDSM3sha7qf9oeQ1UM1MxLNiuLvKKRNJH+vc98Yo6IfEAVxrSYncSMw4qiad/NtYzHX
	 LdtM8idc/FRfCjcn+IeG+fwFLn/1urah698GGq3eF26mFYDa0Eq3bHEavvxlG0Q6x+Oqh
	 5tPVdyQZq4e4ZVM7YQIWfhgDq2Rbh4aKqYmUhRgbdTNSwgaEo9yTPFIbq7O0w2hxGgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvxjL95d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83BF608DFF3;
	Mon, 21 Dec 2026 17:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvxjL95d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50FE1F000D9;
	Mon, 21 Dec 2026 17:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875351;
	bh=OMq33i8B51MgYuc4VtRWZV3fNabYeeFUBW4KyOp3HZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SvxjL95dpyE0TBtdt51ihLoo8vGR+Bi/HIRL/AgrT0WERvRYa8fKrE8yHjvCdK63B
	 I+0OY4+PUXBpV1v9v5yLvoAd/XL/9tuHGSlGs4Kp2wrtT4Jopsn8l/4EhbNEp6Hz5w
	 5M38cAazZJ82PaSWifPPyyZVUHHieWoXWuFrmkZsZaclG6p++WMHpqWDFnO81Q89wV
	 IAOUum2x8PukqQ0PXkFXO0gCZeiwfU0FQsJpah1g3ALTK9Hn3Knijzm5RxowVWQzQh
	 inPuPCMObsjoMdBpQWUrRyVfzQcY1cd6oMJbKyC9vX6GcQ0Sp9abkgMalHno/B4mI0
	 FnizH3iBGd+tw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ovidiu Bunea <ovidiu.bunea@amd.com>,
	Michael Strauss <michael.strauss@amd.com>,
	Ray Wu <ray.wu@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] drm/amd/display: Set mpc_tree_params->opp_id during OPP resource construct
Date: Mon, 21 Dec 2026 12:08:08 -0500
Message-ID: <20261221171316.1184659-1173-sashal@kernel.org>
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

From: Ovidiu Bunea <ovidiu.bunea@amd.com>

[ Upstream commit 606dc2492b8ca657118b4c4b1443a20a2bfa9a7c ]

[Why & How]
Currently, init_pipes() is the only interface responsible for
initializing the OPP->MPCC resource for all pipes. However, during
seamless boot transitions, init_pipes() is skipped and we transition
directly to an ODM2:1 config where we end up programming the default SW
struct state of mpc_tree_params, which is 0. This results in a config
where both HUBP0 & HUBP1 are being fed into the same OPP inst, 0 in this
case.

This is purely a case of programming incorrect SW state initialization
values into HW, so fix this by initializing mpc_tree_params with the
correct instances during resource construct.

Reviewed-by: Michael Strauss <michael.strauss@amd.com>
Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Ray Wu <ray.wu@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `606dc2492b8ca` to the checked-out v7.3.6 tree.** During
seamless boot, AMD Display Core can skip the initialization that assigns
each output pixel processor (OPP) its own ID. If the driver then adds a
second pipe for ODM 2:1, both pipes can be programmed for OPP0. The
patch sets the ID when each OPP is created. It applies cleanly, and the
patched object compiled against this checkout.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amd/display`. Action verb `Set`. The
stated intent is to initialize the MPC tree’s OPP ID during resource
construction. |
| 1.2 Tags | `Reviewed-by: Michael Strauss <michael.strauss@amd.com>` ·
`Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>` · `Signed-off-by:
Ray Wu <ray.wu@amd.com>` · `Tested-by: Dan Wheeler
<daniel.wheeler@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. No `Fixes`, `Reported-by`, `Acked-by`,
`Link`, or stable `Cc` trailer. |
| 1.3 Body | Bunea reports that a seamless-boot transition directly to
ODM 2:1 programs both HUBP0 and HUBP1 for OPP0. The second OPP’s
software tree retained its allocation-time zero. The report gives the
incorrect hardware configuration, but no specific screen symptom, crash
trace, or affected kernel version. |
| 1.4 Hidden fix | The subject describes an assignment. The body
identifies its concrete consequence for display routing, making this a
functional initialization fix. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one hunk, **+2/−0** in
`dcn20_opp_construct()`. [Local constructor](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/opp/dcn20/dcn20_opp.c:448) |
| 2.2 Before and after | The constructor already sets `base.inst =
inst`. The patch also sets `base.mpc_tree_params.opp_id = inst` and
`base.mpc_tree_params.opp_list = NULL`. Both assignments run during
resource creation. |
| 2.3 Mechanism | Zero is a valid ID for OPP0 and the wrong ID for a
newly created OPP1. `mpc1_insert_plane()` writes `tree->opp_id` to the
hardware `MPCC_OPP_ID` register and uses it to select the output mux.
The missing assignment therefore changes hardware routing. [Register
programming](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/mpc/dcn10/dcn10_mpc.c:219) |
| 2.4 Quality | The field definition identifies `opp_id` as the owning
OPP instance. The assignments match the existing pipe initializer. At
construction the object is fresh and zero-allocated, so setting
`opp_list` to `NULL` cannot discard a live connection. Regression risk
is very low. [Field definition](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/inc/hw/mpc.h:305) · [Existing
initialization](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c:1726) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The constructor and its omission date to `eb7a74a36c247`
(“Add DCN2 OPP”), first present in the v5.3 development cycle. That
dates the omission. The first release exhibiting this exact boot
transition remains unverified. |
| 3.2 Introducing commit | No `Fixes` trailer to follow. Independent
ancestry checks confirm that both the original constructor and
`3e80a5b068a5f` (“Add ODM seamless boot support”) are in local `HEAD`. |
| 3.3 File history | Recent changes covered 12-bpc output, warnings, and
register-state logging. The posted fix was patch 16/40 in a broader
display series. Its file preimage matches the local file byte for byte.
|
| 3.4 Author | Ovidiu Bunea is a recurring Display Core contributor.
Local history includes `c9affedcb8ef8`, which changed the default policy
for forcing ODM 2:1 on eDP. `MAINTAINERS` lists Harry Wentland and Leo
Li for Display Core and final signatory Alex Deucher for AMDGPU. |
| 3.5 Dependencies | The two assignments use fields and an instance
argument already present locally. The exact patch applied and the
resulting object compiled without another series patch. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | The default `b4 dig` lookup and its
revision search returned server errors. The lore mirror yielded the
original September 2 submission. Its patch ID exactly matches the
commit. The subject search found one posting, and the 42-message thread
contained no direct reply or objection to patch 16. [Original submission
and thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260902050411.3473916-17-ray.wu@amd.com/) |
| 4.2 Review and testing | `b4 dig -w` also failed. The raw message
headers confirm Ray Wu sent the patch to `amd-gfx` and copied Wentland,
Li, Strauss, Wheeler, and Bunea, among others. Strauss supplied the
review. Wheeler reported testing the series on two APU and two discrete-
GPU systems across several display configurations. His report does not
identify a dedicated test of this boot transition. [Original
headers](https://lore-kernel.gnuweeb.org/amd-
gfx/20260902050411.3473916-17-ray.wu@amd.com/raw) · [Test
report](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151054.html) |
| 4.3 Bug report | The author’s submission documents the routing
failure. A search for the HUBP0/HUBP1 seamless-boot symptom found no
separate relevant report. The number of affected users is unknown.
[Author’s report](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150499.html) |
| 4.4 Series | The cover letter lists this fix alongside unrelated
changes to tests, clocks, and other display blocks. The local
applicability and compile checks establish that patch 16 stands alone.
[Series cover letter](https://mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg150486.html) |
| 4.5 Stable discussion | Direct lore requests returned HTTP 403. On the
mirror, the exact-subject stable search found no match. A broader search
found older front-end initialization patches. I found no nomination,
objection, or exclusion rationale specific to this fix. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | Only `dcn20_opp_construct()` changes. |
| 5.2 Callers | Direct callers are OPP creation functions in `dcn20`,
`dcn21`, `dcn30`, `dcn301`, `dcn302`, `dcn303`, `dcn31`, `dcn314`,
`dcn315`, `dcn316`, `dcn32`, `dcn321`, `dcn401`, `dcn42`, and `dcn42b`,
plus the `dcn35_opp_construct()` and `dcn60_opp_construct()` wrappers.
These are resource-construction paths. [Example allocation and
call](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.c:1046)
|
| 5.3 Callees | The constructor makes no function calls. It assigns
software fields. Later, `dcn20_update_mpcc()` passes the selected OPP’s
tree and the HUBP instance to `insert_plane()`. [MPC tree
selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c:2951) ·
[Plane insertion](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c:3021) |
| 5.4 Reachability | AMDGPU display initialization creates the resource
pool and its OPPs. On DCN32, `dcn32_init_hw()` skips the `init_pipes()`
block when seamless eDP boot is requested and firmware is outside
accelerated mode. An ODM expansion can then acquire a secondary pipe
with its own OPP. The DRM atomic commit path reaches front-end
programming, `dcn20_update_mpcc()`, and `mpc1_insert_plane()`. [Boot
condition](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.c:883) ·
[Secondary OPP selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.c:3051)
|
| 5.5 Similar paths | The DCN10, DCN20, DCN201, DCN35, and DCN42B
hardware-sequencing files contain the same instance-ID and empty-list
assignments. Firmware-state recovery also restores IDs, but only for
enumerated boot pipes with valid hardware readback. It cannot initialize
an unused OPP acquired later. [Firmware readback](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/core/dc_resource.c:4074) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Its constructor lacks both assignments. The relevant
working-tree sources match `HEAD`. |
| 6.2 Backport difficulty | **Clean application.** The local file and
upstream parent both have blob `881b8da656b27`. `git apply --check
--index` passed. Applying the patch to a temporary copy produced the
exact upstream result, blob `8486175a3b567`. |
| 6.3 Equivalent fixes | File history and the local field-write search
found no equivalent constructor initialization. The existing pipe
initializer can be skipped, and firmware readback covers only the pipes
it discovers. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is AMDGPU Display Core hardware
programming for affected DCN devices. |
| 7.2 Activity | The 20 most recent local Display Core commits include
fixes to register programming, pipe selection, resume, and tracing. The
constructor itself retains the assignments traced to its original
introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Hardware- and configuration-specific. The affected
object is built under `CONFIG_DRM_AMD_DC_FP`. In automatic mode, the
local seamless-boot helper requires an APU, display IP 3.0 or later, and
no retained stolen VGA memory. [Build guard](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/opp/Makefile:26) · [Boot
eligibility](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:1252) |
| 8.2 Trigger | Seamless handoff skips full pipe initialization, then
ODM 2:1 needs a nonzero OPP whose tree ID is still zero. This is
configuration-dependent and requires no race. Normal display
initialization and authorized modesetting reach the relevant code. The
atomic modeset ioctl requires DRM master access. Field frequency is
unknown. [DRM ioctl registration](/home/sasha/linux-
cve/drivers/gpu/drm/drm_ioctl.c:714) |
| 8.3 Severity | **MEDIUM.** The verified failure is functional: the
driver selects the wrong physical output for one of the two display
pipes. The evidence establishes neither a particular visible artifact
nor a system crash. |
| 8.4 Trade-off | The benefit is correct display routing on affected
boots. Risk is very low because the change initializes two fields on a
fresh object, follows the existing initialization rule, and adds no I/O,
locking, or interface change. |

### Phase 9 — Synthesis

**9.1 Record:** The author’s report, reachable register writes,
documented meaning of `opp_id`, independent review, series testing,
clean application, and successful object build support backporting. The
limiting factors are the hardware-specific trigger and lack of a
published test isolating it. The exact first affected release, field
incidence, and visible symptom remain unverified.

**9.2 Record:** I applied the six requested criteria against the [local
stable kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches field semantics and
existing initialization. Reviewed by Strauss, series-tested by Wheeler,
and compiled locally. |
| Fixes a real user-affecting bug | PASS | The reported routing error
follows directly from the local register writes. |
| Important issue | PASS | Two intended display outputs collapse onto
OPP0 during the reported transition. This is a functional hardware-
programming error. |
| Small and contained | PASS | Two added lines in one constructor. |
| No new feature or API | PASS | Initializes existing internal fields
using an existing argument. |
| Applies to this tree | PASS | Exact preimage, successful applicability
check, and successful patched-object compilation. |

**9.3 Record:** Ordinary driver correctness fix. No device-ID, quirk,
device-tree, build, or documentation exception is needed.

**9.4 Record:** The local tree contains both the omitted initialization
and the path that consumes it. The two-line fix is independently
applicable.

### Verification

- **Phase 1.** Located the commit with a path-limited subject search.
  `git show --format=fuller` verified its author, body, and all five
  trailers.
- **Phase 2.** Inspected the full diff, `struct mpc_tree`, the
  constructor, ordinary pipe initialization, and the MPC register
  writes. Confirmed one hunk and two insertions.
- **Phase 3.** Ran line-limited blame, path-limited file and author
  histories, function-name searches, and ancestry checks. Confirmed the
  constructor’s v5.3 origin, later ODM seamless-boot work in `HEAD`, and
  the candidate in upstream `v7.4-rc1`. Checked `MAINTAINERS` for the
  named roles.
- **Phase 4.** Ran `b4 dig` by commit, with `-a`, and with `-w`. Server
  errors persisted on retry. Fetched the original headers and 42-message
  thread from a lore mirror, read the cover letter and Wheeler’s test
  reply, and searched the AMD, general, and stable archives.
  Independently computed the same patch ID,
  `8dabaa729999ff6307eb1b692f59e139062276fa`, from the email and Git
  commit.
- **Phase 5.** Used `git grep`, `rg`, and source inspection to trace
  constructor callers, allocation, boot gating, secondary OPP selection,
  DRM commit callbacks, MPC insertion, and register writes. Inspected
  sibling initializers and the bounds and scope of firmware readback.
- **Phase 6.** Checked `git describe HEAD`, the Makefile version,
  relevant source cleanliness, blob IDs, local history, and `git apply
  --check --index`. Kbuild compiled the exact patched translation unit
  in a temporary directory against local generated headers with the
  display configuration defines enabled. This was an object build only.
- **Phase 7.** Read the Display Core and AMDGPU maintainer entries and
  the 20 most recent path-limited subsystem commits.
- **Phase 8.** Checked the OPP Makefile, display Kconfig, seamless-boot
  eligibility helper, atomic ioctl permissions, and register consumer
  for the population, reachability, and severity assessment.
- **Phase 9.** Compared those results with the checkout’s stable rules.
  **Unverified:** a local hardware reproduction, a targeted upstream
  test of this exact transition, the first kernel to exhibit it, the
  visible symptom, and the number of affected users. The decision rests
  on the reported and code-verified routing error.

**YES**

 drivers/gpu/drm/amd/display/dc/opp/dcn20/dcn20_opp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/opp/dcn20/dcn20_opp.c b/drivers/gpu/drm/amd/display/dc/opp/dcn20/dcn20_opp.c
index 881b8da656b27..8486175a3b567 100644
--- a/drivers/gpu/drm/amd/display/dc/opp/dcn20/dcn20_opp.c
+++ b/drivers/gpu/drm/amd/display/dc/opp/dcn20/dcn20_opp.c
@@ -455,6 +455,8 @@ void dcn20_opp_construct(struct dcn20_opp *oppn20,
 	oppn20->base.ctx = ctx;
 	oppn20->base.inst = inst;
 	oppn20->base.funcs = &dcn20_opp_funcs;
+	oppn20->base.mpc_tree_params.opp_id = inst;
+	oppn20->base.mpc_tree_params.opp_list = NULL;
 
 	oppn20->regs = regs;
 	oppn20->opp_shift = opp_shift;
-- 
2.53.0

