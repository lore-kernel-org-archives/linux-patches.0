Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874170;
	b=I8bODj9J1BCk7AbK4c7Rutpo5r+5bRj7HiRAN034QnPKJGUfEWQmGVp4PdHlV+aEtlhr
	 8FEPUHJY5Fsg9ra2G6ZrkNild0hddsn9HOvQjkoo/TpmZl1zR7UdW0L67hJsM0NSnLZrc
	 v1FT3vEd10uCFz71tEB57BlYS33j9jgyiju03uTcuXZBPZ7TNqXfYBE82CRq/OmnihYfa
	 ifA6a6f1k6cHuxHMzBrDuJb7a7r2mzU1MoqEvZyRGj3S+6Eemf9NDJzkcbdk4uQDKVdlG
	 rCw64xs3qJHpwQyA6g1TqkIWvRaztgY/EyGqof8lGl1un4sMsGIbVtSj2iuWShjR1RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CvOnpk+Fr91PfSItug33w5KRb0ACboevUsEkU6cSGgo=;
	b=cHppva441LWjgVbQ03ih0SFCCTDfoLVGk1gFDerAGL+GmBIdpA4edsPVyVW4rJBtdTbw
	 w/cjxqSkRVPHLlT/cY8yTLsTX9Wh2remO1JimM//AnYBsoUBLCvNGHAU3677gezH3iDxc
	 E4T7Y9m0U/j3mCcAC7LdLylDPOn+g+eDIK63iRmJyWpcO1AbxCBfqvvIVWDv68NEOz/cA
	 Ny9BGlhdgtexk+qsPG3MMg7CMNqp9SEB3nz2r+yTnvtQbNzREW6Yzsw9gGr2D9LqaNAzs
	 zPvQMQVikijOO1IsmGF7ousaIKHp2t7r4byI+L22M1krtEv7eWNXEDjuUdT7b5DNpFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsuUsOes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE2F6094B90;
	Mon, 21 Dec 2026 17:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsuUsOes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6F121F000E7;
	Mon, 21 Dec 2026 17:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874170;
	bh=CvOnpk+Fr91PfSItug33w5KRb0ACboevUsEkU6cSGgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dsuUsOes6rzMlP4Y9ELua2akSiklADugYt4xTQrh1RjisGUt2ZQ5OJYUQy15uA2p8
	 EAeoZaBlAm5aBi6V05WmNbypcuNfHm+QWCbDgCtBFo7lG9VVO+HXPXbmZc3c0/LsO3
	 KL1XuVVs8rEEX48LKrOW9n/Tt5Jx2DcjJTwt2n8fY/LxEW384b2fdHFIeChYxqD/YY
	 jrYcIdFWcRelgHi/a1oMWn1MODNVSMkmJa/Zo3I2AhJzVTRWXYbzNaHGEQelLA+gJ3
	 NRVSg9PnISdPnsbN42CplE13lO1JU5YPf4+PT+YLxeJAVi1B+FLjn7NiSH6eQL9pXp
	 gqJJsY78eKuIw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Willian Oliveira <williandossantosdeoliveira287@gmail.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/amdgpu/gfx8: fix register_list_format leak in gfx_v8_0_init_microcode
Date: Mon, 21 Dec 2026 11:57:12 -0500
Message-ID: <20261221171316.1184659-517-sashal@kernel.org>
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

From: Willian Oliveira <williandossantosdeoliveira287@gmail.com>

[ Upstream commit 0a64c644a3e499438502731ca20a1e63e675dd95 ]

gfx_v8_0_init_microcode() allocates rlc.register_list_format before
loading the MEC firmware.

If loading one of the subsequent firmware files fails, the function
returns through the error path without freeing register_list_format.

Use gfx_v8_0_free_microcode() in the error path so all previously
allocated firmware resources, including register_list_format, are
released.

Signed-off-by: Willian Oliveira <williandossantosdeoliveira287@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `0a64c644a3e4` to the checked-out **v7.3.6**
tree. A primary MEC firmware failure leaves one kernel allocation behind
on each affected GFX8 probe. The normal teardown skips the GFX block
because its software initialization failed. The patch closes that gap
with the existing cleanup helper, applies cleanly, and passed 24 mocked
test cases using the patched functions from this checkout.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/amdgpu/gfx8`, action `fix`. The stated intent is to
free the RLC register-list allocation when microcode initialization
fails. |
| 1.2 Tags | `Signed-off-by: Willian Oliveira
<williandossantosdeoliveira287@gmail.com>` and `Signed-off-by: Alex
Deucher <alexander.deucher@amd.com>`. These are the complete trailers. |
| 1.3 Body | The author identifies the allocation, the subsequent
firmware request, and the incomplete cleanup. The symptom is unreclaimed
kernel memory after failed initialization. The message gives no affected
version, crash trace, reproducer, or field report. |
| 1.4 Hidden fix | The leak is explicit. Replacing duplicated cleanup
matters because the existing helper also frees the register list. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c`, one
hunk, **+1/−6**. Only `gfx_v8_0_init_microcode()` changes. |
| 2.2 Before and after | At `out:`, the `if (err)` branch previously
released six firmware pointers individually. It now calls
`gfx_v8_0_free_microcode()`. The error log and return value are the
same. |
| 2.3 Mechanism | One `kmalloc()` holds both the register format and
restore data. `register_restore` points inside `register_list_format`,
so freeing the base pointer releases both. A failed primary MEC request
or validation reaches `out:` after this allocation. A MEC2 failure alone
does **not** take that exit because the initializer clears `err`. |
| 2.4 Quality and risk | The helper releases the firmware references and
frees the base pointer. It skips MEC2 on Stoney and Topaz, exactly where
the initializer skips requesting MEC2. Earlier failures are safe because
the device starts zeroed and `kfree(NULL)` is valid. |

The ownership and error branches can be read together in the local
source. [Cleanup helper](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c:925) · [Allocation and
interior pointer](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c:1084) · [Primary MEC error
handling](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c:1119) · [MEC2 error
handling](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c:1148)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `2b6cd9779707` introduced the allocation before the MEC
request in 2016. Its error exit already omitted the free. Ancestry
checks place the introduction in the v4.7 development cycle and confirm
it is in local `HEAD`. |
| 3.2 Fixes trailer | There is no `Fixes:` trailer to follow. Inspection
of the blame-identified introducing commit independently confirmed the
original defect. |
| 3.3 File history | `13331ac384e8` supplied the helper’s register-list
free. `0aaafb7359d2` later changed the firmware-release calls. Neither
repaired this error exit. Recent GFX8 reset and compute-queue changes do
not overlap the affected functions. |
| 3.4 Author | Willian Oliveira also contributed the GFX6 firmware
teardown fix `cc172e177795`. `MAINTAINERS` lists Alex Deucher, the
second signatory, and Christian König as the Radeon/AMDGPU maintainers.
|
| 3.5 Prerequisites | All required code is present. The local helper and
initializer are byte-identical to the candidate’s upstream parent.
Applying the patch to a copy also produced byte-identical functions to
the upstream result. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID. `-a`
found one revision, v1, posted September 5, 2026. Deucher confirmed
upstream application on September 8. An automated review raised a
separate concern about pre-existing firmware-header validation. The
thread contained no objection to this cleanup and no stable nomination.
[Original discussion](https://lore.kernel.org/amd-
gfx/20260905133405.3733-1-williandossantosdeoliveira287@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` identified Deucher, König, `amd-gfx`, and
`dri-devel`. Deucher replied. The retrieved discussion contains no
independent test report or formal `Reviewed-by:`. |
| 4.3 Bug report | There is no `Reported-by:` or `Link:` trailer. The
retrieved messages describe the leak but give no affected-user count or
observed failure rate. |
| 4.4 Series | The submission is a standalone `[PATCH]`. Revision and
author searches found no companion patch needed for the fix. |
| 4.5 Stable discussion | The stable-list lookup found no matching
discussion. A control query returned messages from that list, and the
cross-list exact-subject search returned only the original patch and its
two replies. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 Functions | The patch modifies `gfx_v8_0_init_microcode()` and
calls the existing `gfx_v8_0_free_microcode()`. |
| 5.2 Callers | The initializer’s sole direct caller is
`gfx_v8_0_sw_init()`, which returns the firmware error immediately. The
existing cleanup caller is `gfx_v8_0_sw_fini()`. |
| 5.3 Callees | `amdgpu_ucode_request()` loads and validates firmware.
`amdgpu_ucode_release()` releases a firmware reference and clears its
pointer. The GFX8 helper also calls `kfree()` on the separate register-
list allocation. |
| 5.4 Reachability and unwind | PCI probe → `amdgpu_driver_load_kms()` →
`amdgpu_device_init()` → `amdgpu_device_ip_init()` → GFX8 `sw_init` →
microcode initialization. The dispatcher sets `status.sw` only after
`sw_init` succeeds. Teardown skips blocks with that flag clear. This
explains both the old leak and why the new free runs only once on this
failure path. |
| 5.5 Similar pattern | The neighboring GFX7 initializer already calls
its own microcode cleanup helper from its firmware-error exit. |

[GFX8 caller](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c:1956) · [Initialization
flag](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:2377) · [Teardown
guard](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:2960) · [GFX7
precedent](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c:975)

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile independently reports 7.3.6. The checkout
contains both the allocation and the firmware-only error exit. |
| 6.2 Application | `git apply --check --index --verbose` passed. The
hunk landed four lines earlier with no edit required. |
| 6.3 Equivalent fix | The local error branch still omits the free, and
the teardown guard prevents a later free. A path-limited history search
found no equivalent repair. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, hardware-specific. This is AMDGPU
graphics initialization for devices using the GFX8 callbacks. |
| 7.2 Activity | The last 20 local AMDGPU commits include active fixes
to resource handling, VM handling, and power management. The age of this
particular bug is established separately by blame and ancestry. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_DRM_AMDGPU` and a GFX8 device,
including Tonga, Fiji, Carrizo, Stoney, Topaz, Polaris, and Vega M. |
| 8.2 Trigger | Earlier firmware loads and the RLC allocation must
succeed, then primary MEC loading or validation must fail. This occurs
during device initialization. The inspected manual bind interface is
owner-write-only. No direct unprivileged trigger or field frequency was
established. |
| 8.3 Severity | **LOW per failed probe.** One allocation, sized by the
two RLC list lengths, is lost on each affected attempt. Repeated failed
probes can accumulate the loss. The firmware error already accounts for
the failed probe. No crash, corruption, or OOM was demonstrated. |
| 8.4 Trade-off | **Modest benefit, very low regression risk.** The
patch reclaims memory on a verified error path. It reuses the same
owner-specific helper as normal teardown, changes no interface, and
preserves successful initialization in the test cases. |

### Phase 9 — Stable criteria and synthesis

**9.1 Record:** The case for backporting is the verified ownership
error, the absence of a later cleanup, the exact local code match, and
passing focused tests. The limiting factor is impact: the leak requires
a failed probe. Hardware testing, field frequency, and affected-user
count remain unverified.

**9.2 Record:** I applied the requested criteria against the checkout’s
[stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership and teardown agree.
All 24 mocked cases passed on the patched local functions. |
| Fixes a real bug | PASS | The existing error path loses a successful
`kmalloc()` allocation. |
| Important enough for stable | PASS | Each affected probe permanently
loses kernel memory. The concrete resource loss justifies this contained
repair despite its low per-event severity. |
| Small and contained | PASS | One error branch in one function, +1/−6.
|
| No new feature or API | PASS | One call to an existing private helper.
|
| Applies to the local tree | PASS | Index check and application to a
temporary copy both succeeded. |

**9.3 Record:** No exception category is needed. This is an ordinary
resource-leak fix.

**9.4 Record:** The verified leak and low-risk repair justify
backporting to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the commit object and compared its subject, body, trailers,
and before/after blob IDs with the supplied candidate. Both blobs
matched. The initially searched local `master` did not yield the commit.
A path-limited search on `linux-next/master` located it, and an ancestry
check confirmed it reached mainline. |
| 2 | Compared the blobs and `--numstat`. Read the allocation, pointer
assignment, firmware requests, both MEC error branches, cleanup helper,
zeroed device allocation, and NULL-safe release implementations. |
| 3 | Ran line-limited blame, inspected the introducing commit, checked
ancestry against `v4.6`, `v4.7-rc1`, and `HEAD`, searched path-limited
file and author history, and checked `MAINTAINERS`. Compared the
complete affected function bodies before and after application. |
| 4 | Ran `b4 dig` with the commit, `-a`, `-w`, and `-m`, then read all
three archived messages. Direct web access failed and the direct stable
feed returned HTTP 403. The `b4`/public-inbox queries recovered the
thread and cross-list results. The stable subject query returned no
match, and its control query succeeded. |
| 5 | Semcode was unavailable. Used source searches and function-body
inspection to trace PCI probe, software initialization, status
assignment, teardown, firmware release, and the GFX7 sibling. |
| 6 | Checked the Git tag, commit ID, Makefile version, scoped history,
and local error exit. Ran the index application check and applied the
candidate to a temporary copy. The reviewed source file in the checkout
remained clean. |
| 7 | Read the DRM and AMDGPU build files, GFX8 IP registration and
callbacks, maintainer entry, and the latest 20 path-limited AMDGPU
commits. |
| 8 | Checked the bind permission and firmware error handling. Compiled
the exact patched initializer and cleanup helper in a userspace harness
with mocked firmware and allocation calls. Six scenarios across Tonga,
Polaris 10, Stoney, and Topaz covered success, early firmware failure,
allocation failure, missing primary MEC, primary MEC validation failure,
and missing MEC2. All 24 cases returned the expected status and balanced
the tracked resources after cleanup. |
| 9 | Read the local stable rules and checked each criterion against the
preceding evidence. The tests exercised the extracted functions. A full
driver build, physical-GPU run, and field incidence remain unverified. |

**YES**

 drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
index 7f91186ef1d1e..b213870ecb96c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c
@@ -1211,12 +1211,7 @@ static int gfx_v8_0_init_microcode(struct amdgpu_device *adev)
 out:
 	if (err) {
 		dev_err(adev->dev, "gfx8: Failed to load firmware %s gfx firmware\n", chip_name);
-		amdgpu_ucode_release(&adev->gfx.pfp_fw);
-		amdgpu_ucode_release(&adev->gfx.me_fw);
-		amdgpu_ucode_release(&adev->gfx.ce_fw);
-		amdgpu_ucode_release(&adev->gfx.rlc_fw);
-		amdgpu_ucode_release(&adev->gfx.mec_fw);
-		amdgpu_ucode_release(&adev->gfx.mec2_fw);
+		gfx_v8_0_free_microcode(adev);
 	}
 	return err;
 }
-- 
2.53.0

