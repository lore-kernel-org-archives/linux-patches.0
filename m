Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874113;
	b=U4aEC91PEEUAoMj+MdQJ2HY6l+LQx8MFIFe7Jj4xhz7gxbsgO/UDLcJ4XP30bogXWDy7
	 YXGzwGtNGYHnBF/b5Yua+63qJLsux3UyQY2b5K4U88lrIXdoUnBTvG78eTRamvjWYr4kf
	 /VTPNwVTeWH2eTLED1xkiq8U2DlLJecgKSYJXSAKWOzYwdjcZcvCTwoTw8V+f3x0uTo0E
	 LBdugrXtNKT5i43kUBOLTJT9g7QGia2hz1zjZP3QVq+w31G4+78VUQYZ0qX//qzLFiAH3
	 qBdfIyBCOtE+2kpzixAl5WaRlTOs4hC2knGlv1Sh7k//5Oeec1zNNlu7r+wAvO709sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9jHRzuM7mwuoX7nsUPgwWmRWsHUmL1k9yIfN5kdaZyE=;
	b=4oCPHZWUwzaymRJx+m+KXOCkXkrkHH5hf64aTFYWht6mLjvpHQhM/yjNEneB6of0Qzir
	 t/+8dDDFWVzm5Micxm62WmdfBpv336jevPIN0VD9fYV9CFybpJR5HcM14mJh7sCFQtGcr
	 oz0F//iwZASs8c06jCyEZe96jQH7RYDqzo3le4fXZg3VtlDyoONEHRyONP5A50JGmMths
	 BEwzKLeUv/hs1pFNzzGwwQeIRxmSLOfZQQ8RzYdKplx7G/CNbifGHwZ5lyULa0hbl6AaR
	 +DfEsKwnQUJ7FwDQFiGSFcEyI9hhDAHgoTfeo2N9xl1WCEP/SPONWIrCZAMdAnVQI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gikw5HpB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1F9606CC66;
	Mon, 21 Dec 2026 17:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gikw5HpB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1CEF1F000DB;
	Mon, 21 Dec 2026 17:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874113;
	bh=9jHRzuM7mwuoX7nsUPgwWmRWsHUmL1k9yIfN5kdaZyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gikw5HpBCf4ui9oOjq6hEpqTzS0jKfmiiFvy4v57ANnTpisvFFjVNDVJqpd+1zKN/
	 2gLqK4WEYkYHbiRiu3V0Hj7JvxnsS4qGklb4nVBTrcs2AV2070I5viGDd3VGgQDEPJ
	 d23ox2o5tUvlqQrECWvuXBVr4RIZPQQALnyWUyv+qUn1qktKsULKmYG88kDhN3lmCt
	 ZhF2I621eOle45KzbNswSVYSfyvmnRdlTTR3f7I6QqDA1yuBKOnMxVTExf+NEUwTiE
	 hBjkPdBjuGc79SQ6zYit6/zGaODEZiCtLtDx/r2Wua/+fYbbqdgOxccYCVu1wakrKQ
	 8ui9zGB0zLjPQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	corbet@lwn.net,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] docs: netdev: fix iproute2 process documentation
Date: Mon, 21 Dec 2026 11:56:42 -0500
Message-ID: <20261221171316.1184659-487-sashal@kernel.org>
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

From: Willem de Bruijn <willemb@google.com>

[ Upstream commit c597eb68599eb8089df9fc473e7d2c142e56756f ]

The instructions on sending patches to iproute2 span both netdev and
bpf docs, contain outdated references and miss some instructions.
Address this:

- Move all info to maintainer-netdev
- Add a link in bpf_devel_QA to this location
- Update URLs to git repositories
- Update URLs to patchwork instance and delegates
- Update subject prefix rules
- Add suggestion to Cc: maintainers
- Add pointer to iproute2 MAINTAINERS
- Add pointer to iproute2 README.devel

Acked-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261105184510.3230744-1-willemdebruijn.kernel@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `c597eb68599e` to the checked-out **Linux
v7.3.6** tree. Its BPF FAQ tells contributors to use `[PATCH iproute2
net-next]`, while its netdev guide shows `[PATCH iproute2-next]`. The
latter is the prefix iproute2 itself requests. Stephen Hemminger
confirmed during review that patches often target the wrong tree and
require manual correction. The patch resolves that contradiction,
applies cleanly, and passes a focused documentation build. [Local BPF
FAQ](/home/sasha/linux-cve/Documentation/bpf/bpf_devel_QA.rst:319) ·
[Local netdev guide](/home/sasha/linux-
cve/Documentation/process/maintainer-netdev.rst:329) · [iproute2
submission instructions](https://raw.githubusercontent.com/iproute2/ipro
ute2/main/README.devel) · [Hemminger’s
review](https://lore.kernel.org/netdev/20261105143049.51af15a1@stephen-
xps.local/)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs: netdev`. Action `fix`. The stated
intent is to correct the instructions for submitting iproute2 patches. |
| 1.2 Tags | `Acked-by: Alexei Starovoitov <ast@kernel.org>` · `Signed-
off-by: Willem de Bruijn <willemb@google.com>` · `Link: https://patch.ms
gid.link/20261105184510.3230744-1-willemdebruijn.kernel@gmail.com` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. These are all four
trailers. |
| 1.3 Body | The author identifies duplicated, outdated and incomplete
contributor instructions. The proposed corrections cover repository
URLs, subject prefixes, Patchwork delegates and review recipients. The
message gives no affected kernel version, crash or separate bug report.
|
| 1.4 Hidden fix | This is an explicit documentation correctness fix.
The substantive error is that following the FAQ produces a different
submission prefix from the one the project requests. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `Documentation/bpf/bpf_devel_QA.rst` changes by +6/−24
lines. `Documentation/process/maintainer-netdev.rst` changes by +35/−0.
Total +41/−24 across two prose hunks. No functions change. |
| 2.2 Before and after | **BPF FAQ:** replaces its repository, branch
and delegate instructions with a pointer to the netdev guide. It keeps
the netdev submission address and explicitly names the BPF list and
maintainers for loader review. **Netdev guide:** adds a section giving
both repositories, both prefixes, the corresponding delegates,
recipients and links to iproute2’s own guidance. |
| 2.3 Mechanism | The FAQ describes `master` and `net-next` in the
subject and names one delegate. The replacement distinguishes `iproute2`
and `iproute2-next` and identifies who handles each. This changes how a
contributor addresses, labels and tracks a submission. |
| 2.4 Quality | The prefixes, repositories and mailing list agree with
iproute2’s own instructions. The maintainer assignments agree with the
project’s `MAINTAINERS`, the review discussion and Patchwork’s API. Both
hunks serve the same correction. Kernel runtime regression risk is
negligible. [iproute2 development guide](https://raw.githubusercontent.c
om/iproute2/iproute2/main/README.devel) · [iproute2 maintainers](https:/
/raw.githubusercontent.com/iproute2/iproute2/main/MAINTAINERS) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `34f15bf31e73` introduced the old wording in
the BPF FAQ, first released in v4.16. `542228384888` reformatted it as
RST. `6f7a1f9c1af3` added the `[PATCH iproute2-next]` example to the
netdev FAQ by v5.10. This dates the contradiction in the kernel
documentation. The exact date iproute2 changed its external process is
unverified. |
| 3.2 Fixes target | The commit has no `Fixes:` trailer. The attribution
above comes from blame, original diffs and release ancestry. |
| 3.3 Related history | Netdev guide reorganizations `f4ef681115f8` and
`ff249be5cca9` explain the present location. `0ea09cbf8350` and
`6e457732c8a4` concern the adjacent selftest section. None supplies a
missing prerequisite. |
| 3.4 Author | Willem de Bruijn is listed as a packet-sockets maintainer
and has authored networking documentation changes, including
`a9725e1d3962` and `254941f32370`. The author search through the
candidate found no companion change by him in these two files. [Local
MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:20616) |
| 3.5 Dependencies | The candidate references no prerequisite commit.
Both documents and the insertion point exist locally. Applying the
unmodified diff independently confirmed it stands alone. |

## Phase 4 — Submission and review

| Step | Record: |
|---|---|
| 4.1 Thread and revisions | `b4 dig` matched the committed diff to
**v2** by patch ID. It found v1 dated November 2 and v2 dated November
5, 2026. Hemminger corrected the v1 delegate description and identified
Ahern’s Patchwork username as `dsa`. V2 incorporated that correction and
retained Starovoitov’s acknowledgment because the BPF portion was
unchanged. No NAK or stable nomination appeared in the retrieved
threads. [v1 discussion](https://lore.kernel.org/netdev/20261103033611.9
49104-1-willemdebruijn.kernel@gmail.com/) · [v2 submission](https://patc
h.msgid.link/20261105184510.3230744-1-willemdebruijn.kernel@gmail.com) |
| 4.2 Recipients and review | `b4 dig -w` identified netdev, the BPF
list, networking maintainers, Stephen Hemminger, David Ahern and Alexei
Starovoitov. Hemminger gave substantive feedback, Starovoitov
acknowledged the patch, and networking maintainer Jakub Kicinski signed
it off. Receipt alone was not counted as review. |
| 4.3 Bug report | The `Link:` points to the patch submission. The
direct evidence of impact is Hemminger’s account that patches often
target the wrong tree and maintainers correct them manually. He gave no
count and did not attribute a specific misrouted patch to the FAQ.
[Maintainer’s
account](https://lore.kernel.org/netdev/20261105143049.51af15a1@stephen-
xps.local/) |
| 4.4 Series | Each revision is a single patch. V2 is the latest
revision found and matches the commit. |
| 4.5 Stable discussion | The cross-list exact-subject search returned
the ten messages from the two review threads. Direct stable-archive
searches returned access or server errors. A separate stable discussion
remains **unverified** and carries no weight in the decision. |

## Phase 5 — Semantic impact

| Step | Record: |
|---|---|
| 5.1 Functions | Neither hunk modifies a function, declaration or
executable file. |
| 5.2 Callers | Kernel callers are inapplicable. The BPF FAQ is included
in the documentation index, and the networking `MAINTAINERS` entry
identifies the netdev guide as its process document. |
| 5.3 Callees | Kernel callees are inapplicable. The relevant references
are the FAQ-to-guide link and the guide’s six external URLs. All seven
rendered in the focused build. |
| 5.4 Reachability | A contributor encounters the error by reading the
BPF loader submission FAQ. There is no syscall, device operation or
configuration prerequisite. |
| 5.5 Similar patterns | A scoped documentation search found the
conflicting netdev example and several existing FAQ references to the
same netdev guide. The new pointer follows a convention already used by
this tree. [Existing FAQ reference](/home/sasha/linux-
cve/Documentation/bpf/bpf_devel_QA.rst:132) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Present in this tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The checkout contains the old repository URL, old
prefixes and single-delegate Patchwork URL in the FAQ, alongside the
newer prefix in the netdev guide. |
| 6.2 Application | `git apply --check --verbose --whitespace=error`
passed. The FAQ hunk matched directly. The netdev hunk matched 36 lines
earlier with intact context. Actual application to temporary copies of
both `HEAD` files also passed without edits. |
| 6.3 Equivalent fix | Direct inspection confirmed the contradictory
text remains at `HEAD`. Path-limited history found no equivalent
correction. The existing netdev example supplies the right prefix but
leaves the FAQ’s explicit instructions in conflict. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL for runtime impact.** The affected
material is networking and BPF contributor documentation. The networking
stack and iproute2 executable are outside the diff. |
| 7.2 Activity | The local 20-entry history shows ongoing maintenance of
these documents, including 2026 changes to netdev review guidance and
BPF test-build advice. Blame establishes that the conflicting submission
guidance predates that activity. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Contributors using this tree’s documentation to
submit iproute2 changes, especially BPF loader changes, and maintainers
handling those submissions. |
| 8.2 Trigger | A reader follows the old branch-style subject
instructions or uses the old delegate guidance. This requires no
privilege or timing condition. Maintainer review establishes recurring
wrong-tree submissions, although their frequency and cause were not
quantified. |
| 8.3 Severity | **LOW.** The observed consequence is manual routing
work. The patch addresses a contributor-facing process error and has no
kernel execution path. |
| 8.4 Risk and benefit | The benefit is narrow and concrete.
Contributors get consistent instructions that agree with the receiving
project. Backport risk is very low because only prose changes, both
hunks apply intact, and the changed sections render correctly. |

## Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a demonstrable contradiction in v7.3.6,
independent confirmation from iproute2, maintainer feedback, two
contained hunks and successful applicability and rendering checks.
**Against:** limited audience and low operational severity.
**Unresolved:** the number of affected contributors, the exact external
process-change date and any separate stable-list discussion. |
| 9.2 Rules | The six requested criteria are scored below. The local
rules exclude trivial changes *without user benefit*. Correcting
actionable submission instructions has a documented benefit. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | **Documentation correction**, under the exception
specified in the review criteria. |
| 9.4 Decision basis | The documentation exception applies on technical
merit. This checkout contains the error, the receiving project confirms
the correction, and the patch requires no backport adjustment. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Project instructions,
maintainer review and Patchwork records corroborate the substantive
changes. A focused Sphinx build passed with warnings treated as errors.
|
| 2. Fixes a real user-facing bug | **PASS** | The local FAQ prescribes
the wrong prefix for contributors submitting to iproute2-next. |
| 3. Important crash, security, corruption or comparable issue |
**FAIL** | Low-severity submission-process error. The documentation
exception supplies the basis for inclusion. |
| 4. Small and contained | **PASS** | Two RST files, +41/−24 lines,
88-line standard patch including headers and context. |
| 5. No new feature or API | **PASS** | Both hunks change contributor
instructions exclusively. |
| 6. Applies to this tree | **PASS** | Strict dry-run and actual
application to copies of v7.3.6 files both succeeded. |

## Verification

- **Phase 1:** Checked the repository root, project-memory location,
  `Makefile`, `git describe` and `HEAD`. The matching project directory
  had no memory index. Path-limited subject searches located the
  candidate on `origin/master`. `git show` verified the full message,
  trailers and authorship.
- **Phase 2:** Inspected the parent text, complete diff, changed-file
  list and `--numstat`. Verified two files, two hunks, +41/−24 and no
  code changes.
- **Phase 3:** Ran line-limited blame on both documents, inspected the
  originating commits, traced the netdev example with a path-limited
  `-S` search, and checked release ancestry with `merge-base --is-
  ancestor`. Inspected recent file history, author history, related
  subjects and local maintainer entries.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w` and `-m` and read both
  mailboxes. An initial combined `-a -w` invocation was rejected, and
  both checks succeeded separately. Direct lore web access failed, but
  `b4` recovered both threads. The cross-list search succeeded after
  initializing the archive client. Stable-specific searches remained
  inconclusive. Read iproute2’s `README.devel` and `MAINTAINERS` through
  its project mirror after the canonical file URLs returned HTTP 403.
  Both Patchwork list URLs returned HTTP 200. The user-detail API
  required authentication, but the public filtered patch API
  independently confirmed `7961 → shemminger` and `123859 → dsa`.
  [Stephen’s filtered API result](https://patchwork.kernel.org/api/1.2/p
  atches/?project=netdevbpf&delegate=7961&per_page=1) · [David’s
  filtered API result](https://patchwork.kernel.org/api/1.2/patches/?pro
  ject=netdevbpf&delegate=123859&per_page=1)
- **Phase 5:** Semcode was unavailable. Used the complete file
  inventory, hunk inspection, scoped `git grep`, documentation index and
  `MAINTAINERS` to verify the reader path and existing cross-reference
  pattern.
- **Phase 6:** Compared working files to `HEAD`, checked the candidate’s
  ancestry, searched local history, ran the strict apply check and
  applied the diff to temporary copies. Rendered the two changed
  sections with Sphinx and this checkout’s `automarkup` extension.
  Verified the FAQ hyperlink, target heading and all six external URL
  strings in the HTML. This was a focused build. The working files
  remained unchanged.
- **Phase 7:** Inspected the last 20 path-scoped subsystem changes and
  checked the networking and BPF ownership entries.
- **Phase 8:** Compared the verified prose-only diff with the
  maintainer’s report to distinguish observed manual work from
  unquantified reader impact.
- **Phase 9:** Read the checkout’s stable rules, verified mainline
  ancestry, counted the standard patch and ran `checkpatch.pl`, which
  reported no style problems. The verdict uses the verified local
  contradiction, applicability and documentation benefit.

**YES**

 Documentation/bpf/bpf_devel_QA.rst          | 30 ++++--------------
 Documentation/process/maintainer-netdev.rst | 35 +++++++++++++++++++++
 2 files changed, 41 insertions(+), 24 deletions(-)

diff --git a/Documentation/bpf/bpf_devel_QA.rst b/Documentation/bpf/bpf_devel_QA.rst
index edf8107a7beba..05adf4730d546 100644
--- a/Documentation/bpf/bpf_devel_QA.rst
+++ b/Documentation/bpf/bpf_devel_QA.rst
@@ -304,31 +304,13 @@ downstream distributions.
 
 Q: Do you accept patches as well for iproute2's BPF loader?
 -----------------------------------------------------------
-A: Patches for the iproute2's BPF loader have to be sent to:
+A: Patches for iproute2, including its BPF loader, are sent to
+netdev@vger.kernel.org. For details on iproute2 patch submission, see
+"Co-posting iproute2 patches" in Documentation/process/maintainer-netdev.rst.
 
-  netdev@vger.kernel.org
-
-While those patches are not processed by the BPF kernel maintainers,
-please keep them in Cc as well, so they can be reviewed.
-
-The official git repository for iproute2 is run by Stephen Hemminger
-and can be found at:
-
-  https://git.kernel.org/pub/scm/linux/kernel/git/shemminger/iproute2.git/
-
-The patches need to have a subject prefix of '``[PATCH iproute2
-master]``' or '``[PATCH iproute2 net-next]``'. '``master``' or
-'``net-next``' describes the target branch where the patch should be
-applied to. Meaning, if kernel changes went into the net-next kernel
-tree, then the related iproute2 changes need to go into the iproute2
-net-next branch, otherwise they can be targeted at master branch. The
-iproute2 net-next branch will get merged into the master branch after
-the current iproute2 version from master has been released.
-
-Like BPF, the patches end up in patchwork under the netdev project and
-are delegated to 'shemminger' for further processing:
-
-  http://patchwork.ozlabs.org/project/netdev/list/?delegate=389
+While iproute2 BPF loader patches are not processed by the BPF kernel
+maintainers, please Cc bpf@vger.kernel.org and the BPF maintainers for
+review.
 
 Q: What is the minimum requirement before I submit my BPF patches?
 ------------------------------------------------------------------
diff --git a/Documentation/process/maintainer-netdev.rst b/Documentation/process/maintainer-netdev.rst
index 1739d9f856c3b..7e2fbd250babc 100644
--- a/Documentation/process/maintainer-netdev.rst
+++ b/Documentation/process/maintainer-netdev.rst
@@ -331,6 +331,41 @@ to the mailing list, e.g.::
 Posting as one thread is discouraged because it confuses patchwork
 (as of patchwork 2.2.2).
 
+Co-posting iproute2 patches
+~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The official git repositories for iproute2 are:
+
+- iproute2: https://git.kernel.org/pub/scm/network/iproute2/iproute2.git
+- iproute2-next: https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git
+
+Patches for iproute2 must have a subject prefix of ``[PATCH iproute2]``
+or ``[PATCH iproute2-next]`` to indicate the target repository where the
+patch should be applied. If kernel changes target net-next or bpf-next,
+then the related iproute2 changes need to target iproute2-next, else they
+must target iproute2. The iproute2-next tree will be merged into the
+iproute2 tree after the current iproute2 version has been released.
+
+Patches are tracked in patchwork under the netdevbpf project. iproute2
+patches are delegated to 'shemminger' (Stephen Hemminger), iproute2-next
+patches to 'dsa' (David Ahern):
+
+- iproute2: https://patchwork.kernel.org/project/netdevbpf/list/?delegate=7961&state=*
+- iproute2-next: https://patchwork.kernel.org/project/netdevbpf/list/?delegate=123859&state=*
+
+Send patches to netdev@vger.kernel.org and always include the iproute2
+maintainers in the email Cc: list. See the MAINTAINERS file in the
+repository for email addresses and other details:
+
+  https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/tree/MAINTAINERS
+
+For patches that target iproute2's BPF loader, also include
+bpf@vger.kernel.org and the BPF maintainers.
+
+For more information, see also README.devel in the repository:
+
+  https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/tree/README.devel
+
 Co-posting selftests
 ~~~~~~~~~~~~~~~~~~~~
 
-- 
2.53.0

