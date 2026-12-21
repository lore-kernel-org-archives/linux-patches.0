Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875082;
	b=vh0iGSFMTEd4EIqLME/XsvDndJviqpP7d3mxmjMACE1BwOWwqqg9U2ZPVRCeeRXGyBWY
	 jGHIOVQAWKUUaRv7HGC+QVIQhSuPrCXZZGadkUp8VyawBZ1jVA20wCvl4Qmbx9NVCPK9X
	 B7VKyIg8fZCbVlHOsZnyEo/7SgLy0uB/z8M99OTHAuEJWUXdHZDetcUMzBJedLAVFa1Bn
	 wK5qmjmSkDAxvKMrxtXVdvK0nJ2DgHjoeqfPRWVVfbrXTQcUaTJArZE4TLh+ytXKCs32A
	 oo50PIkQ+7XMu6cC8atNkXJg8ObxTwZUylkBYOUGC4wtlqYD5RlGjddwIkydL1m1O7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=myPYPtDMFyGFAwVcF0oXaesU8NzUulVx5WwBmspMbs0=;
	b=Qak2yXAWVDYqtRV39FV56CqMmyzDkslbU83IfJgIn7X1Cgf1jC8H6JOOS3+zplxrP8AF
	 +Jgwf+UCKFABnBCk2mJb07qXVosX2vrfu/l6J6ssBavNYcps7B0TLjXD/+5JspFTHgFrH
	 ybFz2qf4Br6Pm8VX2ceB0X5QlZMqmXPwfADd/LGhdIRWlFIrUNFJxD9bjXIakz6ZU4z6R
	 VsK4iYlrptYAwU6u5GeV30MKMq4lwxBCUG6ivGNSGVf6HXKBGmc4eymMvKogw+X6giR1r
	 vaP9UIgkOYc0piD2F/rGexsYg/iQP7CmAnGzPZh79am/TU6WlkeJURHGRtd5MAJ9/EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRVHFAAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EAE60CB315;
	Mon, 21 Dec 2026 17:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRVHFAAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D35B1F000D9;
	Mon, 21 Dec 2026 17:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875082;
	bh=myPYPtDMFyGFAwVcF0oXaesU8NzUulVx5WwBmspMbs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WRVHFAAgEfHG+nuztVesH0sM4O1dH/1/2kyfiS+TkWgQXvj4rWhBSrGCJzHj/26IR
	 LtUfOX/cWwy/V5+A1gjlAYixMQ2xvZ+B7xOOzbYTMY19XL25LSAUS2rtB3ZwuTkw6/
	 Vo5WpowsREKiBSiNeN5L20C9/xROY2hXeRRs2JA27OfjA+YdVK37vF2MIM45zjDJBo
	 9slir30T+cNWAoXRNsVWsMNwhgwDiXlL85hwkmMcqK/ciD7/nPDTQ7jDRsmh/HZPiR
	 GaKZNtkOeynyIMRVvuhAVHbkd5f+Sw3EfbL1rGqdGc5ZniuOtt/Uv2pH3gsMBoBXVw
	 HgaxYfF7T9TvA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shaojie Sun <sunshaojie@kylinos.cn>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	corbet@lwn.net,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] netfilter: conntrack: fix nf_conntrack_expect_max default value in documentation
Date: Mon, 21 Dec 2026 12:05:46 -0500
Message-ID: <20261221171316.1184659-1031-sashal@kernel.org>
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

From: Shaojie Sun <sunshaojie@kylinos.cn>

[ Upstream commit 409df11c5674e1e6c8a79e8d008f007ad6f9b448 ]

The documentation for nf_conntrack_expect_max incorrectly states that the
default value is nf_conntrack_buckets / 256. However, the code in
nf_conntrack_expect_init() shows:

    nf_ct_expect_hsize = nf_conntrack_htable_size / 256;
    nf_ct_expect_max = nf_ct_expect_hsize * 4;

This means the default value is actually nf_conntrack_buckets / 64
(i.e. 4 times the hash table size, which defaults to
nf_conntrack_buckets / 256).

Fix the documentation to reflect the correct default value and add
explanation of the calculation.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `409df11c5674e` to the checked-out **Linux v7.3.6** tree. Its
guide understates the default conntrack expectation limit by a factor of
four. With 65,536 conntrack buckets and default settings, the guide
predicts **256** expectations, while the local initialization code sets
**1,024**. The candidate corrects that number with a one-line
documentation change and applies cleanly. [Local
guide](/home/sasha/linux-cve/Documentation/networking/nf_conntrack-
sysctl.rst:45) · [Initialization code](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_expect.c:799)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `netfilter: conntrack`. The verb is
  `fix`. The stated intent is to correct the documented default for
  `nf_conntrack_expect_max`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Shaojie Sun
  <sunshaojie@kylinos.cn>` and `Signed-off-by: Pablo Neira Ayuso
  <pablo@netfilter.org>`. There are no other trailers.
- **1.3 Record:** The author identifies the root cause: the guide
  reports the divisor used to size the expectation hash, but the kernel
  multiplies that size by four to set the entry limit. The message
  identifies no affected release, crash, or user incident.
- **1.4 Record:** This is an explicit documentation fix. The diff
  contains no executable change.

### Phase 2 — Diff

- **2.1 Record:** One file, `Documentation/networking/nf_conntrack-
  sysctl.rst`, changes by one insertion and one deletion. No function
  changes.
- **2.2 Record:** The sole hunk changes `nf_conntrack_buckets / 256` to
  `nf_conntrack_buckets / 64`. It retains “Minimum is 1.” The
  calculation is explained in the commit message only.
- **2.3 Record:** The bug is an incorrect numeric default. With
  `expect_hashsize` unset, the exact initializer is `4 * max(1,
  floor(buckets / 256))`. The main hash allocation rounds the bucket
  count before expectation initialization. An explicit `expect_hashsize`
  overrides automatic sizing. [Hash allocation](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_core.c:2523) · [Expectation
  sizing](/home/sasha/linux-cve/net/netfilter/nf_conntrack_expect.c:787)
- **2.4 Record:** The edit is surgical. I compiled the sizing statements
  from this checkout and checked the proposed divisor against 1,021
  bucket counts from 1,024 through 262,144 in increments of 256. Every
  comparison passed. The sysctl separately enforces a writable minimum
  of one, so the retained sentence is accurate. [Sysctl
  definition](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_standalone.c:681)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the incorrect wording to Jiri Pirko’s
  `c9f9e0e1597f9`, which first shipped in v3.9. The code at that commit
  already multiplied by four. Blame of today’s initializer points to
  `83b4dbe19844b`, which moved the existing calculation.
- **3.2 Record:** There is no `Fixes:` trailer. I checked the
  introducing documentation commit directly and verified it is an
  ancestor of local `HEAD`.
- **3.3 Record:** `13df433f8c133` converted the guide to
  reStructuredText. `d532bcd0b2699` revised the main conntrack table
  defaults. Neither corrected the expectation-limit entry. The candidate
  stands alone.
- **3.4 Record:** The path-limited author history through the candidate
  returned only this change for Shaojie Sun. `MAINTAINERS` identifies
  signer Pablo Neira Ayuso as a Netfilter maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:18837)
- **3.5 Record:** History searches found earlier changes to allocation
  and error unwinding in `nf_conntrack_expect_init()`. The documentation
  edit requires neither. Its entire preimage matches the local file.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` recovered the original August 20, 2026
  submission by author and subject after its patch-ID lookup returned a
  server error. `b4 dig -a` found one posted revision. Pablo asked the
  author to remove the parenthetical explanation, and the committed diff
  incorporates that request. The recovered thread contains no objection
  to `/64` or stable nomination. [Original submission](https://lore.kern
  el.org/all/20260820125718.1027116-1-sunshaojie@kylinos.cn/) ·
  [Maintainer
  reply](https://lore.kernel.org/all/aqreZOGHlFJfrZYd@chamomile/)
- **4.2 Record:** `b4 dig -w` listed Shaojie Sun, Pablo Neira Ayuso,
  Florian Westphal, Phil Sutter, Jonathan Corbet, `netfilter-devel`, and
  `coreteam`. Pablo’s reply verifies his review participation. The
  recipient list alone establishes only who received it.
- **4.3 Record:** There is no `Reported-by:` or `Link:` trailer. The
  original submission documents the arithmetic discrepancy. Neither
  message reports an operational incident or gives an affected-user
  count.
- **4.4 Record:** The posted `[PATCH]` contains one documentation
  change. `b4 dig -a` identified no companion patch or later posted
  revision.
- **4.5 Record:** Separate stable-list discussion is **unverified**.
  Direct archive searches returned HTTP 403 or 404, and a site-
  restricted web search returned no result. This carries no weight in
  the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** No function is modified. The function that determines
  whether the wording is correct is `nf_conntrack_expect_init()`.
- **5.2 Record:** The initialization chain is
  `nf_conntrack_standalone_init()` → `nf_conntrack_init_start()` →
  `nf_conntrack_expect_init()`. The last function runs after allocation
  of the main hash table. [Module initialization](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_standalone.c:1140) · [Core
  initialization](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_core.c:2664)
- **5.3 Record:** The expectation initializer sets `nf_ct_expect_max`
  before creating the expectation cache and allocating its hash table.
  `__nf_ct_expect_check()` later compares the network namespace’s
  expectation count against that limit. [Limit
  initialization](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_expect.c:806) · [Limit
  enforcement](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_expect.c:521)
- **5.4 Record:** The `nf_conntrack_expect_max` sysctl exposes
  `nf_ct_expect_max` directly. A user can therefore observe the
  discrepancy by comparing the guide with the initialized sysctl value.
  No packet traffic or timing condition is required. [Sysctl
  binding](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_standalone.c:681)
- **5.5 Record:** The nearby `nf_conntrack_max` entry describes a
  distinct limit for ordinary connection tracking entries. A search of
  the networking guide found one `nf_conntrack_expect_max` entry to
  correct. [Adjacent setting](/home/sasha/linux-
  cve/Documentation/networking/nf_conntrack-sysctl.rst:94)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and the
  Makefile agrees. Local commit `1a0388846138e` contains both the
  incorrect `/256` documentation and the factor-of-four initializer.
- **6.2 Record:** `git apply --check --index --verbose` passed for the
  exact candidate diff. The local documentation blob is identical to the
  candidate parent’s blob, `35f889259fcdd`. No backport adjustment is
  needed.
- **6.3 Record:** The local file still gives the old divisor. File
  history and sysctl-specific history searches found no equivalent
  correction.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — Netfilter connection tracking. The
  affected artifact is the networking sysctl reference used by readers
  configuring or inspecting conntrack.
- **7.2 Record:** The local `net/netfilter` history shows active
  maintenance, including conntrack and flowtable fixes dated November
  23, 2026. The documentation defect itself dates to v3.9.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers of conntrack
  documentation, particularly administrators checking defaults on
  systems with `CONFIG_NF_CONNTRACK` and sysctl support.
- **8.2 Record:** The discrepancy arises when interpreting the
  documented default. The sysctl’s read permissions allow an
  unprivileged reader to observe it where the sysctl is exposed. The
  number of users who acted on the incorrect guidance is unverified.
- **8.3 Record:** **LOW severity.** The verified consequence is a
  materially understated capacity figure. Neither the diff nor the
  mailing-list thread establishes a crash, security failure, or data
  loss.
- **8.4 Record:** The benefit is accurate guidance for an observable
  limit. Runtime regression risk is negligible because the patch changes
  one documentation numeral. The clean applicability and verified
  arithmetic favor inclusion.

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes the local mismatch,
  the arithmetic check, maintainer review, and exact applicability. The
  limiting consideration is low operational severity. Separate stable
  discussion and the number of affected readers remain unverified.
- **9.2 Record:** The six requested criteria are assessed below. The
  local stable rules distinguish user-benefiting corrections from
  trivial edits. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local initializer inspected and
extracted arithmetic tested |
| Fixes a real user-facing bug | PASS | The published default conflicts
with the sysctl’s initialization |
| Fixes a serious runtime issue | FAIL | Verified severity is low and
confined to documentation |
| Small and contained | PASS | One line replaced in one guide |
| No new feature or API | PASS | Only the divisor changes |
| Applies to this tree | PASS | Identical preimage and successful apply
check |

- **9.3 Record:** The requested **documentation correction** exception
  applies. The edit corrects the meaning of an existing setting.
- **9.4 Record:** Include the candidate in this tree. The factor-of-four
  error is verifiable, and the exact patch corrects it without a
  prerequisite.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate with a path-limited subject search and read
the full Git message. The subject, body, and two sign-offs match the
supplied candidate. |
| 2 | Inspected `git show --numstat`, the full diff, the two
initializers, and the sysctl bounds. `git diff --check` passed. Compiled
the extracted sizing code and verified all 1,021 aligned cases,
including 65,536 → 1,024. An explicit expectation hash size of 17
produced 68. |
| 3 | Ran targeted blame, inspected the introducing and relocation
commits, and checked ancestry against v3.8, v3.9-rc1, v3.9, and `HEAD`.
Searched file, function, and author history and checked `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read the two-
message mailbox and compared the posted diff with the commit. The
browser could not open the thread directly. The mailbox supplied the
review evidence. Separate stable-list research was inconclusive. |
| 5 | Used `git grep` and direct source reads to trace initialization,
hash sizing, limit enforcement, sysctl registration and permissions, and
the adjacent setting. Semcode was unavailable. |
| 6 | Checked `HEAD`, `git describe`, Makefile version fields, local
file contents, preimage blob IDs, path history, and the exact indexed
apply check. The relevant working-tree files were clean. The matching
project directory had no `memory/` subdirectory. |
| 7 | Read the Netfilter maintainer entry and the 20 most recent local
`net/netfilter` commits to assess ownership and activity. |
| 8 | Checked Kconfig, Makefile selection, sysctl permissions, sizing
arithmetic, and the retrieved thread. These establish observability and
documentation impact. No live-kernel test or affected-user count is
claimed. |
| 9 | Read the checked-out stable rules and checked the candidate’s
mainline ancestry. Applied the requested documentation exception to the
verified local defect. |

**YES**

 Documentation/networking/nf_conntrack-sysctl.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/nf_conntrack-sysctl.rst b/Documentation/networking/nf_conntrack-sysctl.rst
index 35f889259fcdd..4426cce2a73f3 100644
--- a/Documentation/networking/nf_conntrack-sysctl.rst
+++ b/Documentation/networking/nf_conntrack-sysctl.rst
@@ -44,7 +44,7 @@ nf_conntrack_events - BOOLEAN
 
 nf_conntrack_expect_max - INTEGER
 	Maximum size of expectation table.  Default value is
-	nf_conntrack_buckets / 256. Minimum is 1.
+	nf_conntrack_buckets / 64. Minimum is 1.
 
 nf_conntrack_frag6_high_thresh - INTEGER
 	default 262144
-- 
2.53.0

