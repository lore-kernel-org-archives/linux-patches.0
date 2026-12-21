Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874337;
	b=WZnAwqR0qo9qLu5QHlp0j0DaDDodzcjASZ68SRFqjYMW9BSvFz/XujDjx4STjdwxpFEm
	 kIyRKNgCdeD0Kz+I/Bes+D2t9XiiSWo3Aq/pe7HFJVreRHC28BnNP9F0aVsTOsijXB9hc
	 34cSfPufWGspgxa1ME6HnGm6iPbmJ+5Vu7CJKyxchZxJ97rmjy10XoSQ+XXI74L/AUVti
	 2+64VFRnwIAp1ztS/g2X1NjLs2tejInT29sE13r1DAxeChYNABGSGYa3oQs+Ttw68KAdr
	 UI29jkoeaUOKtwmW/fXNtNLw0AYYFy6bbKrfkff6fHJhPmHjFGwHuM8N0H7zdP1XJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KpgeRTzMblwVpyFjBzqr6V5AN7BU/whIHMMFBpgxxhM=;
	b=kxAoAb2rpe5ZUtsXATm629eZY6uA+tHIciwkrFan72DC1P9E502Nes241M5aBQJeX2Xo
	 d+q3BplyuIyQbqlPK4pRZsMlTK/merbU5nEb0lurHHCt98bgkt61TcBrxWBYl0ICo+If7
	 pNw5fZy2nxThppaLGPB5EeM8/ndEWj1iUnUw8m42ZTt0tpdoP994KhUn0Hu88+Xs3YtDc
	 yCBF5tkV/fEq78RhjTe+Ueirn+nsX4XrGsEBeiOA4TzsQGJ0T0UHeBMar4BgYQhedP6ff
	 EZvPRI55YJtLEhNsTAnqKZROPvXWy4ROSqJFzhrDV6hrpoCfsZ8MM9G3dqnT4MeEyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mL/pS7p6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141D0610A040;
	Mon, 21 Dec 2026 17:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL/pS7p6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425071F000DC;
	Mon, 21 Dec 2026 17:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874336;
	bh=KpgeRTzMblwVpyFjBzqr6V5AN7BU/whIHMMFBpgxxhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mL/pS7p6KLsTO1pMLUWF66mGXG8sWAw8TD0O0aJM3XF4fU0SKA6aMHFTsrLzKEJnP
	 kXxSUOyRlK4NRBcliOwROKCgI8WiMMRGBBGDllGEp75EU55Sihgl/eMz69uiebvtVR
	 BD0lBlMSFRyMOOZoZky8dmNU/TrH9KMyaf1qI6ZWl5kpw7OlYWTZbwPy4efaO9Ni6L
	 L8Dm1SuWZUlP4dYG4BNa9jeXnEO98m3k2TkO21Rqn9YA7fPnJleWnu/SSndx6Gn1to
	 nBIB/xzGzxXgzWn0bIOGP6w2Td5oZNXz/tejO/nQ6CSVND6pv0zL9yj+kzerZ1A3dW
	 t0SexVzQq16jg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ayush Yaduvanshi <ayush37735@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jesse.brandeburg@intel.com,
	anthony.l.nguyen@intel.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ice: dpll: fix kernel-doc parameter descriptions
Date: Mon, 21 Dec 2026 11:58:41 -0500
Message-ID: <20261221171316.1184659-606-sashal@kernel.org>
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

From: Ayush Yaduvanshi <ayush37735@gmail.com>

[ Upstream commit a72690652227ef7a5031268568f178bd3eee5585 ]

Remove stale @count and @cgu parameter descriptions from
ice_dpll_init_fwnode_pins() and ice_dpll_init_pins_e825().

Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Link: https://patch.msgid.link/20260924232138.69492-1-ayush37735@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a72690652227` to the checked-out Linux v7.3.6 tree.** Both
comments describe parameters their functions have never accepted. On the
unmodified v7.3.6 file, `kernel-doc -none -Werror` exited **3**. With
the two comment lines removed, the same check exited **0** with no
diagnostics. The upstream commit applies cleanly with standard Git
context. The benefit is specific to documentation readers and builds
that enforce kernel-doc warnings.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ice: dpll`. Action `fix`. The stated intent
is to correct kernel-doc parameter descriptions. |
| 1.2 Tags | `Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>` ·
`Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The `Link` trailer
points to the [original submission](https://patch.msgid.link/20260924232
138.69492-1-ayush37735@gmail.com). These are all four trailers. |
| 1.3 Body | The author identifies stale `@count` and `@cgu` entries.
The message specifies neither an affected release nor a runtime symptom.
The checker failure was verified locally. |
| 1.4 Hidden fix | The documentation correction is explicit. Inspection
of both hunks found no executable change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/ethernet/intel/ice/ice_dpll.c`,
**0 additions and 2 deletions**. Each deletion is inside a kernel-doc
block. |
| 2.2 Hunk behavior | The first hunk removes `@count` from
`ice_dpll_init_fwnode_pins(pf, pins, start_idx)`. The second removes
`@cgu` from `ice_dpll_init_pins_e825(pf)`. All actual parameters retain
their descriptions. [First declaration](/home/sasha/linux-
cve/drivers/net/ethernet/intel/ice/ice_dpll.c:3934) · [Second
declaration](/home/sasha/linux-
cve/drivers/net/ethernet/intel/ice/ice_dpll.c:4037) |
| 2.3 Mechanism | Kernel-doc diagnoses an excess parameter description
in each block. The ordinary check emits warnings and succeeds. Promoting
warnings to errors makes the check fail. |
| 2.4 Quality | Each deletion corresponds exactly to a diagnostic. The
corrected file passes the strict checker. The diff leaves both
declarations, function bodies, and error paths intact. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `ad1df4f2d591e` (“ice: dpll: Support E825-C SyncE and
dynamic pin discovery”) introduced both comments together with the
mismatching declarations. Ancestry places the introduction in v7.0-rc1,
first released in v7.0. The commit is an ancestor of local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes` trailer. Blame
identified the introducing commit, and its diff directly confirmed the
mismatch at introduction. |
| 3.3 File history | Local history includes E825 TX clock support and
DPLL error-path fixes. Upstream also added the neighboring TSPLL helper
in `41dfc378867f0`. That helper explains a context difference in the
displayed patch. |
| 3.4 Author | A path-limited author search under
`drivers/net/ethernet/intel` found only this patch through the candidate
and no entry through local `HEAD`. The local Intel Ethernet maintainer
entry lists Tony Nguyen and Przemek Kitszel.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:13104) |
| 3.5 Dependencies | The message names no prerequisite. Applying the
actual upstream diff to the local file confirmed that neither TSPLL
support nor any other code change is required. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID. Its revision
search found one standalone v1. The three-message thread contains the
submission, Loktionov’s review, and the netdev patchwork notification.
The reviewer supplied `Reviewed-by` without an objection, change
request, or stable nomination. [Patch thread](https://patch.msgid.link/2
0260924232138.69492-1-ayush37735@gmail.com) |
| 4.2 Recipients | `b4 dig -w` confirmed that both listed Intel Ethernet
maintainers, networking maintainer Jakub Kicinski, `intel-wired-lan`,
`netdev`, and `linux-kernel` were included. Loktionov supplied the
review. |
| 4.3 Bug report | The linked message is the patch submission. The
retrieved thread contains no separate incident report, affected-user
count, or claim of hardware failure. |
| 4.4 Series | The revision and author searches identified a single
patch. There are no companion patches to take. |
| 4.5 Stable discussion | The exact-subject archive query returned the
same three netdev messages. Broader results yielded no nomination or
objection specific to this correction. A separate stable-list-filtered
query returned a server error, so the absence of discussion elsewhere is
**unverified**. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two documented functions are
`ice_dpll_init_fwnode_pins()` and `ice_dpll_init_pins_e825()`. Neither
implementation changes. |
| 5.2 Callers | Each has one direct caller in this tree.
`ice_dpll_init_e825()` calls `ice_dpll_init_pins_e825()`, which calls
`ice_dpll_init_fwnode_pins()`. |
| 5.3 Callees | The firmware-node helper creates a workqueue and
initializes pins using `pf->dplls.rclk.num_parents` as the loop bound.
The E825 helper calls the firmware-node, RCLK, and TX clock pin
initialization helpers. |
| 5.4 Reachability | Driver probe and devlink reinitialization can reach
`ice_load()` → `ice_init_features()` → `ice_dpll_init()` →
`ice_dpll_init_e825()`. The documentation diagnostic is independently
reproducible from userspace by checking the source file, without loading
the driver. [Feature initialization](/home/sasha/linux-
cve/drivers/net/ethernet/intel/ice/ice_main.c:4721) |
| 5.5 Similar patterns | The neighboring `ice_dpll_init_pins(struct
ice_pf *pf, bool cgu)` legitimately documents `@cgu`. The candidate
preserves that entry. [Neighboring helper](/home/sasha/linux-
cve/drivers/net/ethernet/intel/ice/ice_dpll.c:4070) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. Both stale entries are present at local lines 3922 and
4028. |
| 6.2 Application | `git apply --check` passed for the upstream commit
with standard context. The supplied 20-line-context rendering fails on
hunk 2 because it includes the absent TSPLL helper. The same rendering
passes with `git apply -C3 --check`. No edit to the fix is needed. |
| 6.3 Equivalent fix | Both comments and both checker diagnostics remain
in the unmodified checkout. A path-limited history search found no
equivalent correction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for the affected code path, which is
specific to Intel ICE E825 DPLL initialization. The documentation
checker can run independently of hardware and driver configuration. |
| 7.2 Activity | The last 20 commits under the local ICE driver include
timestamping, queue statistics, and teardown fixes. The two stale
descriptions still trace to the original E825 support commit. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of these helper descriptions and developers
checking or building this file with kernel-doc diagnostics enabled. |
| 8.2 Trigger | Checking the unmodified file consistently produced two
distinct excess-parameter diagnostics, each printed twice. An
unprivileged source check suffices. Local Kbuild invokes the checker for
in-tree builds with extra warnings enabled and passes `KDOCFLAGS`
through. [Kbuild rule](/home/sasha/linux-cve/scripts/Makefile.build:170)
|
| 8.3 Severity | **LOW** for ordinary builds and runtime. The concrete
failure is confined to the strict documentation check. With `-Werror`,
its exit status changed from 3 to 0 after the patch. |
| 8.4 Trade-off | The benefit is narrow and reproducible. Regression
risk is very low because only the two inaccurate descriptions are
deleted. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** both defects exist locally, the strict check
fails before and passes after, the patch was reviewed, and it applies
independently. **Against:** the issue has low severity and no
demonstrated runtime impact. **Unresolved:** the number of affected
users and any discussion outside the retrieved archive results. Neither
is needed to establish the checker failure. |
| 9.2 Rules | **1. PASS** — both signatures were inspected and the
checker was run before and after. **2. PASS** — the incorrect
descriptions cause reproducible diagnostics. **3. FAIL** — no serious
runtime issue was established. **4. PASS** — two lines in one file. **5.
PASS** — no feature or API change. **6. PASS** — the upstream diff
applies to v7.3.6. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6) |
| 9.3 Exception | The requested **documentation-fix exception** applies.
The correction also resolves an observed failure when kernel-doc
warnings are treated as errors. |
| 9.4 Decision basis | The demonstrated strict-check failure gives this
two-line correction a concrete benefit on the checked-out tree. |

### Verification

- **Phase 1.** Located the candidate by path-limited subject search on
  `origin/master`. `git show` verified its author, subject, body, and
  all four trailers. The project-specific memory location had no
  `memory` directory.
- **Phase 2.** `git show --numstat --patch` established the scope.
  Reading both local declarations and bodies verified which descriptions
  were stale.
- **Phase 3.** Four line-limited blame checks covered both comments and
  signatures. `git show ad1df4f2d591e` confirmed their origin. `git
  merge-base --is-ancestor` checked local `HEAD` and the release
  boundaries. File-, author-, and function-scoped logs checked related
  history.
- **Phase 4.** Ran `b4 dig` with the default, `-a`, `-w`, and `-m` modes
  and read the saved thread. Direct web fetching failed, including HTTP
  403 responses. The b4 archive interface recovered the thread,
  revision, recipients, and subject-search results. Separate list-
  filtered and exact-diagnostic queries returned server errors.
- **Phase 5.** Semcode was unavailable. Scoped source searches and reads
  of the ICE driver, devlink code, Kconfig, and Makefile verified the
  call chain, configuration, loop bound, and neighboring `@cgu` entry.
- **Phase 6.** `git describe`, the top-level Makefile, and the `HEAD`
  decoration agreed on v7.3.6. Checked standard and extended patch
  context separately, then applied the upstream patch to a temporary
  copy of the `HEAD` file. The checkout’s driver file remained
  unmodified.
- **Phase 7.** Read the Intel Ethernet and networking-driver maintainer
  entries and inspected the last 20 local ICE driver commits.
- **Phase 8.** Ran the tree’s kernel-doc checker on the whole file
  before and after, both normally and with `-Werror`. Verified Kbuild’s
  invocation in `scripts/Makefile.build`. The test covered the checker
  directly. A full kernel build and hardware test were not performed.
- **Phase 9.** Compared the verified results with the local stable rules
  and the documentation exception in the requested review criteria.

**YES**

 drivers/net/ethernet/intel/ice/ice_dpll.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 887cee304452c..70e3349f7d347 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -3925,7 +3925,6 @@ ice_dpll_init_fwnode_pin(struct ice_dpll_pin *pin, const char *name)
  * @pf: board private structure
  * @pins: pointer to pins array
  * @start_idx: starting index for pins
- * @count: number of pins to initialize
  *
  * Initialize input pins for E825 RCLK support. The parent pins (rclk0, rclk1)
  * are expected to be defined by the system firmware (ACPI). This function
@@ -4031,7 +4030,6 @@ static int ice_dpll_init_txclk_pins(struct ice_pf *pf, int start_idx)
 /**
  * ice_dpll_init_pins_e825 - init pins and register pins with a dplls
  * @pf: board private structure
- * @cgu: if cgu is present and controlled by this NIC
  *
  * Initialize directly connected pf's pins within pf's dplls in a Linux dpll
  * subsystem.
-- 
2.53.0

