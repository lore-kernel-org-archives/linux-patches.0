Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875381;
	b=OJSNCVwpL8Xjkj4VNu4e8ItCds+6VJFUX6mqDnMBTD4lNNKY93xfHVhP5u3u/OwgSOxB
	 HbqYY1zczaYrCcMZgrW2BJly2S37twe9Vq5d0cTRFUMJ+J1gKNY/b6ZALojPEGCIrjx5m
	 kC/nCJpCmkvL8d0Fr8CjD+qxWnFNCqfNq/M4UzM3d7JxIaI0rZ0J7lnvbsqt8O/N93A/B
	 aJOkN2q7kYyLk+NTmC8f93z6peJuBeH6KVnrOxSnq0/sE4ceyfK6RUEfSAAs7VQ/16MN1
	 JfFFgGBGmH/5vkh/b/le4IIZWlMBYCUiwzq3Gf1MnxpYFrCPhGnwB+yspd7VvZ1g3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y4+rkIXpkVlHbGfhESaekQ2rxdyVLL5H1HPxkK/AvKc=;
	b=wFecZ5NMSq+TvlklRIS0qcnTcoATI5v97kr5JOAPnzPqI1vFcaqgL7dU385e0BQPcqqv
	 5W7i69T88clPG3zuQYLTCpL5A2pJ/a3/9cQT8fKzlLfOc7njcf8cGql8vmAXE5JQeqWyX
	 3k7GLGiW+X6+zF9eS/U4wFrEwmUEQb6XHyWC1+7qhJDc9b3cyN3HRMhTDM35W4Uown5cL
	 OMr19WCiaI7VLtmnFRF2NDc3WkdNewqkGEAPfId7ZaY1FjUzTOE5FNIIS9OFK6NFD7TgR
	 zjsFPINLkLGRuoUX1k5DB9IzLfpK4tRnqFxElCq19OyHeWWUif8H0e/3H6ao6a6nokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZEbgDts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1361C606BA68;
	Mon, 21 Dec 2026 17:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZEbgDts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786781F000DA;
	Mon, 21 Dec 2026 17:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875380;
	bh=Y4+rkIXpkVlHbGfhESaekQ2rxdyVLL5H1HPxkK/AvKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZEbgDtsUc7G/mR53JGeGgLUDt5CVNelGqkOsGoe1ZECXwpitoclkvafayN1dsK4m
	 YdCsqwL/9A7ytmTaN8RM07wV+2qvye3phxlUU/1Qfj3l+Vo5+8Je5jALdK4f8tmcaw
	 iJ2LA9lfURHdGVCTkE75Zy3fT9DL+Jho7GVm1PZDIu/XVOQq8xIzr2mnZQUOLWsk7V
	 G26nER4elJuut/kJ5VTnYkNG+ex7/zB7XwHmqyggkoJQVgyb5kpAW6dA/KUyFvEAKG
	 nuzt7IAJQx8XM+jIwbFdz4tZsZOoNs1+pUSQxXR6Yg6KoKfSDFGjQK/NUme98uQb2p
	 Z1N3zcSh7b9Ug==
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
Subject: [PATCH AUTOSEL 7.3] idpf: fix kernel-doc parameter descriptions
Date: Mon, 21 Dec 2026 12:08:24 -0500
Message-ID: <20261221171316.1184659-1189-sashal@kernel.org>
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

[ Upstream commit 014d795c73837ea2339a4ea8e8f82c6e959b845d ]

Remove stale @vport parameter descriptions from

idpf_rx_desc_rel_all() and idpf_vport_queue_grp_rel_all().

Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Link: https://patch.msgid.link/20260925000244.72480-1-ayush37735@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `014d795c7383` to the checked-out **Linux v7.3.6** tree. Both
comments describe a `vport` argument that the functions stopped taking.
On the local file, `scripts/kernel-doc -none -Werror` exited **3**
before the patch and **0** afterward. The patch applies cleanly and
deletes exactly two comment lines.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `idpf`, verb `fix`. The subject identifies incorrect
kernel-doc parameter descriptions. |
| 1.2 | `Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>` ·
`Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The fourth trailer is
the `Link` to the [original submission](https://patch.msgid.link/2026092
5000244.72480-1-ayush37735@gmail.com). |
| 1.3 | The body identifies stale `@vport` entries in
`idpf_rx_desc_rel_all()` and `idpf_vport_queue_grp_rel_all()`. It gives
no affected version, crash report, or test result. The warning and its
cause were verified independently below. |
| 1.4 | This is an explicit documentation fix. Neither hunk changes
resource cleanup or any other executable statement. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/net/ethernet/intel/idpf/idpf_txrx.c`,
**+0/−2**. Each hunk deletes one line from a function comment. |
| 2.2 | The first hunk removes `@vport: virtual port structure` above
`idpf_rx_desc_rel_all()`. The second removes `@vport: vport to release
queue groups for` above `idpf_vport_queue_grp_rel_all()`. Both retain
the description of `rsrc`, their sole argument. |
| 2.3 | Each comment names a nonexistent parameter. Kernel-doc diagnoses
both as an excess function parameter description. |
| 2.4 | The fix matches both declarations exactly. It changes no
signature, caller, control flow, or public API. The before-and-after
check confirms that deleting those lines resolves the diagnostics. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces both `@vport` lines to `95af467d9a4e`, when the
parameter was valid. Commit `502eccecce5f` replaced `vport` with `rsrc`
in both signatures and added `@rsrc` while retaining `@vport`. Ancestry
checks place the mismatch first in the v7.0 development cycle and
confirm it is present in this checkout. |
| 3.2 | The candidate has no `Fixes:` trailer. Inspection of
`502eccecce5f` independently establishes the cause. |
| 3.3 | Recent file history includes VLAN header parsing and DIM
teardown changes. An earlier documentation fix, `7fe9c81aa24a`, predates
the signature change. Neither hunk needs a companion patch. |
| 3.4 | Ayush Yaduvanshi also authored `a72690652227`, a same-day
kernel-doc fix in the separate `ice` driver. Local `MAINTAINERS` lists
Tony Nguyen and Przemek Kitszel for Intel Ethernet. |
| 3.5 | The signature change is the only relevant prerequisite. It is an
ancestor of `HEAD`, and the candidate applies on its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `b4 dig -a` found
one revision, v1. The three-message thread contains the submission,
Aleksandr Loktionov’s review, and a netdev bot reply. It contains no
objection, requested revision, or stable nomination. [Original thread](h
ttps://lore.kernel.org/netdev/20260925000244.72480-1-
ayush37735@gmail.com/) |
| 4.2 | `b4 dig -w` confirms both Intel Ethernet maintainers were
addressed and the Intel wired LAN and netdev lists were copied.
Loktionov supplied the explicit review. [Review
reply](https://lkml.iu.edu/2609.3/03357.html) |
| 4.3 | The commit links to the patch submission. The thread and archive
search yielded no separate bug report or affected-user count. |
| 4.4 | The submission was a standalone `[PATCH net-next]`. The author’s
`ice` change touched a different file and was submitted separately.
[Separate `ice`
submission](https://lists.openwall.net/netdev/2026/09/24/716) |
| 4.5 | The stable archive mirror returned no exact-subject match. A
function-name search returned an unrelated PTP discussion. I found no
stable-specific technical objection or nomination. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The two documented helpers are static and each takes `struct
idpf_q_vec_rsrc *rsrc`. |
| 5.2 | `idpf_vport_queues_rel()` calls both helpers during teardown. On
allocation failure, `idpf_rx_desc_alloc_all()` calls
`idpf_rx_desc_rel_all()`, and `idpf_vport_queue_grp_alloc_all()` calls
`idpf_vport_queue_grp_rel_all()`. |
| 5.3 | The RX helper calls `idpf_rx_desc_rel()` and, for split buffer
queues, `idpf_rx_desc_rel_bufq()`. The group helper calls
`idpf_txq_group_rel()` and `idpf_rxq_group_rel()`. |
| 5.4 | Interface shutdown reaches both helpers through `.ndo_stop` →
`idpf_stop()` → `idpf_vport_stop()` → `idpf_vport_queues_rel()`. The
diagnostic itself is triggered by parsing the source. |
| 5.5 | The sibling `idpf_tx_desc_rel_all()` documents only `rsrc`. The
neighboring `idpf_vport_queues_rel()` legitimately documents both
`vport` and `rsrc` because it takes both. [Local driver source](
/home/sasha/linux-cve/drivers/net/ethernet/intel/idpf/idpf_txrx.c:1396)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. The
stale entries are at lines 490 and 1397, directly above the single-
argument declarations at lines 495 and 1400. |
| 6.2 | `git apply --check` passed with both standard context and the
supplied 20-line context. Applying the patch to a temporary copy of the
exact `HEAD` file required no adjustment. |
| 6.3 | The earlier kernel-doc change did not resolve these entries.
Both diagnostics reproduced on the unmodified v7.3.6 file. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** under the requested classification. The file
belongs to Intel’s `CONFIG_IDPF` Ethernet driver. The correction
concerns developers and builders checking that source. |
| 7.2 | The last 20 path-limited commits show active driver maintenance,
including queue teardown, interrupt handling, and probe fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is people reading the two helpers or
running kernel-doc on this driver. The standalone check requires no IDPF
hardware. |
| 8.2 | Parsing this file reproduced the warnings without elevated
privileges or timing conditions. Kbuild also invokes kernel-doc for in-
tree extra-warning builds and passes `KDOCFLAGS` to it. [Kbuild
rule](/home/sasha/linux-cve/scripts/Makefile.build:170) |
| 8.3 | **LOW severity.** Ordinary checking exited 0 and printed two
distinct warnings, each twice. With `-Werror`, the same check exited 3.
After patching, both invocations exited 0 with no diagnostics. |
| 8.4 | **Modest benefit, negligible runtime risk.** The patch corrects
misleading source documentation and restores a passing strict check for
the file. Both benefits follow from two comment deletions. |

### Phase 9 — Stable decision

**9.1 Record:** The local mismatch, reproducible strict-check failure,
independent review, and clean application favor backporting. The
limiting factor is severity: the demonstrated failure affects developer
tooling. A distribution build failure or runtime incident was not
verified.

| 9.2 Record: stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — both signatures agree with
the corrected comments, and the local checker passes afterward. |
| Real bug affecting users | **PASS** — the incorrect descriptions
produce reproducible diagnostics for builders checking this file. |
| Important failure | **FAIL** for runtime severity. The demonstrated
impact is an opt-in strict-check failure. |
| Small and contained | **PASS** — two comment lines in one driver file.
|
| No new feature or API | **PASS** — the diff consists entirely of
deletions inside comments. |
| Applies to this tree | **PASS** — clean application to v7.3.6. |

**9.3 Record:** The documentation-fix exception specified in the review
criteria applies. The local stable rules also distinguish trivial edits
without user benefit. Here the checker demonstrates a concrete benefit.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9)

**9.4 Record:** Backport the candidate to v7.3.6. It fixes the exact
defect present in this tree with no prerequisite work or backport
adjustment.

### Verification

- **Phase 1.** Located the commit by exact subject in path-limited
  history. `git show` confirmed its identity, message, author, and four
  trailers.
- **Phase 2.** Inspected both complete hunks, `--numstat`, and the local
  declarations. All changed lines are inside kernel-doc comments.
- **Phase 3.** Blamed both regions at `HEAD` and at the candidate’s
  parent. Inspected the original and signature-changing commits, checked
  ancestry against release tags and `HEAD`, and searched file history,
  author history, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` in match, revision, and recipient modes.
  Direct web opens failed, but the lore thread downloaded as an mbox and
  all three messages were read. Direct lore search requests returned
  HTTP 403, so the bug-report and stable searches were checked against
  the archive mirror. The absence of discussion outside those results is
  unverified.
- **Phase 5.** Semcode was unavailable. `git grep` and source inspection
  identified the direct callers, error paths, callees, interface-stop
  chain, and sibling comments.
- **Phase 6.** Checked the version using both Git and the Makefile.
  Verified the temporary test input matched the checkout, checked patch
  application with both context sizes, and confirmed the driver source
  had no worktree change afterward.
- **Phase 7.** Inspected the driver Kconfig, Makefile, maintainer entry,
  and latest 20 driver-directory commits.
- **Phase 8.** Ran ordinary and strict kernel-doc checks before and
  after applying the patch to the temporary copy. Read the Kbuild rule
  and `KDOCFLAGS` documentation. A full kernel build and hardware test
  were not performed.
- **Phase 9.** Compared those results with the checked-out stable rules
  and the requested documentation exception. The decision rests on the
  reproduced local defect and the tested correction.

**YES**

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 4311ffa30bb18..46d052a4f7535 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -487,7 +487,6 @@ static void idpf_rx_desc_rel_bufq(struct idpf_buf_queue *bufq,
 
 /**
  * idpf_rx_desc_rel_all - Free Rx Resources for All Queues
- * @vport: virtual port structure
  * @rsrc: pointer to queue and vector resources
  *
  * Free all rx queues resources
@@ -1394,7 +1393,6 @@ static void idpf_rxq_group_rel(struct idpf_q_vec_rsrc *rsrc)
 
 /**
  * idpf_vport_queue_grp_rel_all - Release all queue groups
- * @vport: vport to release queue groups for
  * @rsrc: pointer to queue and vector resources
  */
 static void idpf_vport_queue_grp_rel_all(struct idpf_q_vec_rsrc *rsrc)
-- 
2.53.0

