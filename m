Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875304;
	b=JpaoxcOFptoMlb7YsZg+rrxriyJ5Wmi+q4y0boWdxnZhcXPuyZnPkRSkM7qu6kxr46OB
	 rF7PLp/6HyglwmZqScjd3S/GVY1fhW7SrEYbg1Cj3bQGb4smK7HuO/wyAEjCEeGMpz/wa
	 bqmkJRMYey3vKAG7WORxdSjw7xsxlaVl+RhVFi4jotF/Dul29MoIhSfvhyXCzF5sN4eFl
	 E54NebnTyALQVMLNbX/mKVknhNlQks/7ZSV5zGpADbfZOSSyWG8Yu8aEIl9bAFdZXay5a
	 MSiV/6IVUBXnL4pbiZxvd36yF2vR3UXonUAdlYzZ5F2Niibu3VItnROqaO7adDynZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6+7eUPPr6X6bDINlH1Q1nbyyJd9rM7fENCGjSmv+WyQ=;
	b=GD5DjubXi39Y9O00IczF4izHeHYz8YInwmxeCgyQpQPcyMy8KmuPlTnlxGjUE3F0sX4V
	 aZbj+d1V4J61Kc3PUytOdobIxvDgBqZf2Mvtvze0skH7/4Y0m2ssV95D4Af3GLDOPVms2
	 4YOmvCBSm77DDwFtsdPWYYUEaNmwF++MNQoh05WtzIN+3d7W62+00S5uuy7uu0pFGv/hA
	 SQ8lFJ6Ro9Z2ZQhFbvIVOfawQuqBJfBA/biARlu74cYlQi6tYFV2s82M8sfIf0zP0+iSZ
	 wPvn+PIoGzoy6znbQKRmTHByKkFcCyGyww+bdrL52pCchaP+P70wox8Sb+z/JEdX5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1623aWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5F06074FAE;
	Mon, 21 Dec 2026 17:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1623aWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB771F000D9;
	Mon, 21 Dec 2026 17:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875304;
	bh=6+7eUPPr6X6bDINlH1Q1nbyyJd9rM7fENCGjSmv+WyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y1623aWWEftHJE1cMunyeZkg4p/yzhOr2M2rD1y7s/2euyY4T37V+mhvGovGXzF/5
	 qJsiX9BaQn4N2hx8VNjmaQhVVmWYizt8Am/vDh/h2hlF96IjqpAZ8rWQoPer3HYAO3
	 sZ9W2NLQVHyRYGBBRUum7jqcqvr+2XlYGpa1xlKCoxUKCstcpEGXtwASQIcqyq0mJi
	 r+shWMg7IhT6ENLXTOghv+s9xY5kp5xyzSmij0QZ3WAkiwW5m56W3PdHcLjBca6zQi
	 7XUdUQiF5eDCMSHbVJxmGaynLm/xVTZlUcXNsPE+1EdNVwQDXZmsdmApGTGCKM3DjL
	 rGb+3W6wzgMPw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: conntrack: fix the per-CPU stats reply
Date: Mon, 21 Dec 2026 12:07:41 -0500
Message-ID: <20261221171316.1184659-1146-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit f869aa4ceaa2daeb4320a0d83fa212dad3709785 ]

ctnetlink_ct_stat_cpu_fill_info() emits CTA_STATS_INVALID but
does not emit CTA_STATS_SEARCHED. Update the attr list, and
remove the false annotation of invalid as obsolete.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260910003852.2184031-7-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f869aa4ceaa2` to the checked-out **Linux v7.3.6** tree. Its
generated `get-stats` documentation advertises `searched` and omits
`invalid`. The local kernel emits `invalid` in every successful per-CPU
stats record. I applied the candidate by itself to a copy of the v7.3.6
specification and verified that the corrected reply lists all ten
attributes emitted by the kernel, in order. [Local
specification](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:638) · [Kernel reply
encoder](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_netlink.c:2499)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `netlink: specs: conntrack`, verb `fix`. The
stated intent is to correct the per-CPU statistics reply specification.
|
| 1.2 Tags | `Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>` and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The only other
trailer is the [Link to the submission](https://patch.msgid.link/2026091
0003852.2184031-7-kuba@kernel.org). |
| 1.3 Body | The author identifies two errors. The reply list
substitutes `searched` for `invalid`, and the attribute definition
labels `invalid` obsolete. The message gives no affected version, crash
trace, or user incident. |
| 1.4 Hidden fix | The subject and body describe the bug directly. The
observable symptom is an incorrect published description of the reply. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`Documentation/netlink/specs/conntrack.yaml`, with two insertions and
two deletions in two hunks. No function changes. |
| 2.2 Before and after | The first hunk replaces the `obsolete`
description of `invalid` with “packets which could not be tracked.” The
second removes `searched` from the `get-stats` dump reply and lists
`invalid` immediately after `found`. |
| 2.3 Mechanism | The machine-readable reply list disagrees with the
encoder. The local UAPI header also marks `CTA_STATS_SEARCHED` as
unused, and conntrack increments `invalid` when it cannot associate a
packet with a connection. [UAPI enum](/home/sasha/linux-
cve/include/uapi/linux/netfilter/nfnetlink_conntrack.h:246) · [Counter
update](/home/sasha/linux-cve/net/netfilter/nf_conntrack_core.c:2050) |
| 2.4 Quality | The corrected list matches every `nla_put_be32()` in the
encoder. Local YNL parsing confirmed identical attribute IDs, types,
byte orders, and operation IDs before and after. Regression risk is very
low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both errors originated in `23fc9311a526a`, Florian
Westphal’s addition of the conntrack dump specification. Its first
mainline release was v6.15, and it is an ancestor of local `HEAD`. The
encoder history predates the specification. `392025f87a510` added the
`invalid` output, and `8e8118f893138` later removed `searched` from the
output. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of the commit identified by blame independently confirmed
that it introduced both incorrect YAML entries. |
| 3.3 File history | Local commits `2a004bfb62bdb` and `8b348496cbec0`
corrected the filter type and dump masks. Both incorrect stats entries
survived those edits. The candidate belongs to a seven-patch series. |
| 3.4 Author | Jakub Kicinski is listed as a YNL and networking
maintainer. His adjacent conntrack changes cover timestamps, reply
lists, SCTP names, NAT IDs, and helper information. [YNL
maintainers](/home/sasha/linux-cve/MAINTAINERS:30079) |
| 3.5 Prerequisites | The patch uses attributes and an operation already
defined in v7.3.6. Applying and validating patch 6 alone confirmed it
has no prerequisite from the series. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the exact patch ID to
`[PATCH net-next 6/7]` and found one revision, v1. Hangbin Liu reviewed
the series and confirmed that the changes matched the conntrack code.
The retrieved thread contained no objection or stable nomination. [Submi
ssion](https://lore.kernel.org/netdev/20260910003852.2184031-7-
kuba@kernel.org/) ·
[Review](https://lore.kernel.org/netdev/aqJQ2rz2HDF5FTM3@fedora/) |
| 4.2 Recipients | `b4 dig -w` confirmed the recipients included YNL
maintainer Donald Hunter, Netfilter maintainers Pablo Neira Ayuso and
Florian Westphal, and the `netdev` and `netfilter-devel` lists. Hangbin
supplied the recorded review. [Cover thread](https://lore.kernel.org/net
dev/20260910003852.2184031-1-kuba@kernel.org/T/) |
| 4.3 Bug report | The commit link leads to the patch. The cover letter
describes issues found during review. An archive search for both
attribute names found the submission and historical patches. I found no
separate incident report or affected-user count. |
| 4.4 Series | Patches 1–5 cover other conntrack definitions. Patch 7
adjusts other obsolete attributes. The isolated apply and validation
establish that patch 6 can travel independently. [Series](https://lore.k
ernel.org/netdev/20260910003852.2184031-1-kuba@kernel.org/T/) |
| 4.5 Stable discussion | Two stable-list archive searches, one for the
subject and one for both constants plus `conntrack`, returned “No
results found.” The verdict rests on the local implementation and tests.
|

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The patch modifies YAML only. The corresponding kernel
function is `ctnetlink_ct_stat_cpu_fill_info()`. |
| 5.2 Callers | Its sole direct caller is
`ctnetlink_ct_stat_cpu_dump()`, which iterates possible CPUs and obtains
each CPU’s statistics for the network namespace. [Dump
callback](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_netlink.c:2525) |
| 5.3 Callees | The encoder builds the header with `nfnl_msg_put()`,
emits ten big-endian counters with `nla_put_be32()`, and finishes with
`nlmsg_end()`. It cancels an incomplete record on failure.
[Encoder](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_netlink.c:2486) |
| 5.4 Reachability | A userspace `IPCTNL_MSG_CT_GET_STATS_CPU` dump
reaches `ctnetlink_stat_ct_cpu()`, which starts the dump callback.
`nfnetlink_rcv()` requires `CAP_NET_ADMIN` in the user namespace
governing the socket’s network namespace. [Dispatch](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_netlink.c:3791) · [Permission
check](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:659) · [Namespace
lookup](/home/sasha/linux-cve/net/netlink/af_netlink.c:899) |
| 5.5 Similar patterns | A search of `include`, `net`, and `tools` found
`CTA_STATS_SEARCHED` only in the UAPI enum. The separate proc statistics
output also reads `st->invalid`, corroborating that the counter is
active. [Proc statistics](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_standalone.c:456) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agreed. The false `obsolete` annotation is
at line 513 and the erroneous reply list starts at line 648.
[Annotation](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:513) · [Reply
list](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:648) |
| 6.2 Apply check | `git apply --check --verbose` accepted both upstream
hunks with line offsets only. Applying the exact patch to a temporary
copy of the `HEAD` file also succeeded. No backport adjustment is
needed. |
| 6.3 Equivalent fix | Path-limited history and direct inspection
confirmed that both errors remain at `HEAD`. Generating the reference
documentation from the unpatched file reproduced both. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, scoped to the Netfilter conntrack
statistics interface and its Netlink specification. |
| 7.2 Activity | The last 20 commits touching
`Documentation/netlink/specs` include active interface corrections,
including the two local conntrack fixes identified in Phase 3. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Readers of the conntrack reference and consumers
relying on its reply list receive the incorrect description. Access to
the running kernel’s interface depends on `CONFIG_NF_CT_NETLINK`.
[Kconfig](/home/sasha/linux-cve/net/netfilter/Kconfig:366) |
| 8.2 Trigger | Generating the reference from the shipped YAML
reproduces the error deterministically. On the wire, every successful
per-CPU record includes `invalid`, even when its value is zero. Reading
the specification requires no privilege. Issuing the dump requires the
capability identified in Phase 5. |
| 8.3 Severity | **LOW** for kernel runtime. The demonstrated failure is
an incorrect interface reference. A deployed application failure, data
loss, or security impact is unverified. |
| 8.4 Trade-off | The benefit is concrete and narrowly scoped. Stable
users get an accurate definition of a counter the kernel already
exposes. The two YAML edits carry very low regression risk and require
no runtime change. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the reproduced documentation
error, exact agreement with the local encoder after patching,
independent review, and clean standalone application. The limiting
factor is severity. The number of affected users and any deployed client
failure remain unknown.

**9.2 Record:** The stable criteria evaluate as follows. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local schema validation, YNL
parsing, before-and-after documentation generation, and exact comparison
with the encoder. |
| Fixes a real user-facing bug | PASS | The generated reference
demonstrably lists the wrong field and mislabels a live counter. |
| Important crash, security, corruption, or deadlock issue | FAIL | The
verified impact is documentation accuracy, with low runtime severity. |
| Small and contained | PASS | Two insertions and two deletions in one
specification. |
| No new feature or API | PASS | Existing counters, IDs, types, and
message encoding are preserved. |
| Applies to this tree | PASS | Both original hunks apply cleanly to
v7.3.6. |

**9.3 Record:** This qualifies under the requested documentation-fix
exception. It corrects the meaning and contents of a machine-readable
interface used to generate the reference.

**9.4 Record:** Backport the candidate independently to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git rev-parse`, `git describe HEAD`,
and the Makefile. A path-limited subject search found the exact upstream
commit on `origin/master`. `git show` confirmed the author, body, and
three trailers. The optional `v7.4` final-tag lookup was unavailable and
was unnecessary for identifying the candidate. |
| 2 | `git show --numstat` and the two diff hunks established the scope.
Read the local UAPI enum, the complete encoder, and the `invalid`
increment paths. |
| 3 | Ran line-limited blame on both YAML regions and the encoder.
Inspected the introducing commits, checked ancestry against `HEAD` and
the release boundaries, and examined path-limited file, author, and
function-name history. Checked maintainer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read the saved
11-message thread. Direct archive HTML access returned HTTP 403. The
archive’s mailbox endpoint supplied the thread and search results,
including explicit empty results for both stable-list queries. |
| 5 | Semcode was unavailable. Used source searches and function-body
inspection to verify the caller, dispatch table, dump registration,
encoder, capability check, namespace lookup, UAPI constants, and proc
counter. |
| 6 | Checked local file history and searched for an equivalent
correction. Ran a clean-apply check and applied the exact diff to a
temporary copy. Validated both YAML versions against `netlink-raw.yaml`.
YNL parsed all 15 attribute definitions with the same IDs and types and
retained `0x104` for the request and reply. The patched reply matched
all ten encoder fields in order. |
| 7 | Read the YNL, Netfilter, and networking maintainer entries and
examined the last 20 path-limited specification commits. |
| 8 | Checked the Kconfig and Makefile wiring. Ran the in-tree RST
generator before and after patching. Its output changed in exactly the
reply list and the `invalid` description. No live kernel dump was run,
and no deployed client failure was verified. |
| 9 | Compared those results with the checked-out stable rules and the
requested documentation exception. Verified that the tracked
specification was untouched by the tests. |

**YES**

 Documentation/netlink/specs/conntrack.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/conntrack.yaml b/Documentation/netlink/specs/conntrack.yaml
index df19026243852..1357a34b88831 100644
--- a/Documentation/netlink/specs/conntrack.yaml
+++ b/Documentation/netlink/specs/conntrack.yaml
@@ -530,7 +530,7 @@ attribute-sets:
         name: invalid
         type: u32
         byte-order: big-endian
-        doc: obsolete
+        doc: packets which could not be tracked
       -
         name: ignore
         type: u32
@@ -665,8 +665,8 @@ operations:
         reply:
           value: 0x104
           attributes:
-            - searched
             - found
+            - invalid
             - insert
             - insert-failed
             - drop
-- 
2.53.0

