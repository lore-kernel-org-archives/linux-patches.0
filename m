Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873340;
	b=4NW9WljLvHEGdN/k+BBC2P+cXjkd7fklVD4/p095cfT98Vu5Vrz7Jh4TohPg5c9pzCqs
	 WzQ7Hz+qGC1eUg9TulURkyptMjV6U6Xqc/UmJLxbngJguwxOj8zHtanXqw6jUJQqru6gt
	 DVT51NgudPo3fzKjcoGTxkmg6Oby21md8hlnzSeo8lZHwQ6XriSgqywDtUSYs1raPYRc3
	 bTm3j18egqGlOEIjZFRHFO4jbHy16PX4waFz7kic+RV8S80l5DqjoHMlWCF4DWJhEQFX9
	 j4vc2T+TiQGr2Fmhfuh+qVW8nDi2895LKyYSxr13diY9uGZEXWsSjgV12Kj4bp1dZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1Yy4eWxgLuy6vfax+YGyvdZRxRIaoZKnNU7MDaye8xs=;
	b=ox0KTBaECK1LA+6sHtsklIfoRxzGLGd2AHwkW76QQ6yGi9FTXHxrDGESfxpKo5LBshvL
	 OPBB23TwLspvkReUdmJkpTuUaZnujZALMg043mq63Zefj43Atg9ks8NScJjQiboYBr/n1
	 BaVK6rLr5+R7C9e4qxAG3idCGnXEgFBh/lVyk6y/RSvP4ZV/NThZQNY9xNSfyd3k/+rNW
	 Zbw9LfHGozC0ZIo+8zngx7p3SdNsvbI+/waiEHCJkaj2RTXeYcOejlkpGh9YB9EUkegBv
	 06W7KB6cizVHbuOBAh79eQpFnYL2yBu9C+/iwfDAuGdcDUDH0bnvhQzbZ4fyvfLEHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWGCn9pl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3C9606B9AE;
	Mon, 21 Dec 2026 17:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWGCn9pl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13321F000E7;
	Mon, 21 Dec 2026 17:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873340;
	bh=1Yy4eWxgLuy6vfax+YGyvdZRxRIaoZKnNU7MDaye8xs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bWGCn9plhcSksVDnIhMBlOPXuNwLDpMRL/HyVJIB9SWyBQDxl3veZ2RiwRN8i75Fi
	 gq+6NuawYZZIT9/P61/EkIXWAR3PEXtNhXaJdk+asf1w+iU96BskkJfOdf7tH8iv19
	 S5Ver1xytvRO3WVu7EaMjBerYB7uX7ZEQ61QDFA1mgFfPRThtttV+FHSrHXje0S46L
	 sarEH2OLrRKWTnxTG/eJ4PBt2deO23u8qPV+ysrB1j6RzWpzaM2JQIdxZO1HvyGBS9
	 jHSRWH6u2YiT/kBs8j8mEUqy6CPctUjKE3u9fs5jSimTl6com/8C9/9FUAFzmRER+g
	 SpfNfPDI7YTLA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: devlink: populate multi-attr attrs for region read and line card
Date: Mon, 21 Dec 2026 11:49:53 -0500
Message-ID: <20261221171316.1184659-78-sashal@kernel.org>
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

[ Upstream commit b1380f907cb0e02f12114a2d94a7e20a59fda723 ]

Three attributes are emitted repeatedly inside their nest:

 - devlink_nl_region_read_fill() calls
   devlink_nl_cmd_region_read_chunk_fill() once per 256 byte unit
 - devlink_nl_region_snapshots_id_put() emits one
   DEVLINK_ATTR_REGION_SNAPSHOT sub-nest per entry on the region's
   snapshot list
 - devlink_nl_linecard_fill() emits one DEVLINK_ATTR_LINECARD_TYPE per
   linecard->types_count entry

In all three cases we're missing the multi-attr properties, and the
attributes themselves are missing from the attr list used by C code gen.

Link: https://patch.msgid.link/20260915161341.1053476-7-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b1380f907cb0` to the checked-out v7.3.6 tree.** I reproduced
the defect with the local YNL decoder. Given two 256-byte chunks in one
reply, it returned only the chunk at offset 256. With the candidate
applied, it returned both chunks at offsets 0 and 256. The same test
confirmed that the fix preserves multiple snapshot IDs and supported
line-card types. The patch applies cleanly, and the generated kernel C
source and header are byte-identical before and after.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `netlink: specs: devlink`. Action `populate`.
The intent is to describe repeated attributes in devlink replies and
expose their enclosing attributes to C code generation. |
| 1.2 Tags | `Link:
https://patch.msgid.link/20260915161341.1053476-7-kuba@kernel.org` and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>` are the complete
trailers. |
| 1.3 Body | The author identifies three kernel emission loops, one per
region-read chunk, region snapshot, or supported line-card type. The
spec omits their multiplicity and relevant reply attributes. The message
gives no affected version, crash trace, or user report. |
| 1.4 Hidden fix | The verb understates the effect. The local Python
decoder overwrites earlier entries, and the generated C reply structures
omit fields the kernel supplies. Both effects were verified locally. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/netlink/specs/devlink.yaml`,
with 24 insertions and 4 deletions. No function is modified. |
| 2.2 Hunk behavior | The first three changes mark `region-snapshot`,
`region-chunk`, and nested `linecard-type` as repeatable. For `region-
get`, the patch removes the request-list anchor and explicitly adds
`region-size`, `region-max-snapshots`, and `region-snapshots` to the
reply. The `region-read` dump reply gains `region-chunks`. The
`linecard-get` reply gains `linecard-state`, `linecard-type`, `linecard-
supported-types`, and `nested-devlink`. Both GET dump replies inherit
the corrected lists. Every request description compares equal after YAML
expansion. |
| 2.3 Mechanism | This is a reply-decoding correctness bug. Python YNL
assigns a scalar for an attribute declared singular, overwriting its
previous value. The C generator uses each operation’s reply list to
determine which fields its parser exposes. |
| 2.4 Quality and risk | The change matches the kernel emitters and
scopes multiplicity to the correct nests. In particular, the current
line-card type still decodes as one string, while the supported types
decode as a list. The compatibility consideration is the corrected
Python result shape and the changed layout of regenerated userspace C
reply structures. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `7199c86247e9` introduced the abbreviated region and line-
card GET descriptions, first released in v6.6. `f2f9dd164db0` introduced
the abbreviated region-read reply, first released in v6.7.
`68c84289bcc0` introduced the three subset entries without multiplicity,
first released in v6.8. All three are ancestors of this checkout. |
| 3.2 Fixes target | No `Fixes:` trailer was supplied. The provenance
above comes from line blame and release-tag ancestry. |
| 3.3 Related changes | This is patch 6 of a nine-patch series. The
relevant earlier change describes `nested-devlink`, which the candidate
names in the line-card reply. The local tree contains that definition in
`d9a8d1dc40a6`. |
| 3.4 Author | `MAINTAINERS` lists Jakub Kicinski for both YNL and
general networking. His local spec history includes the `nested-devlink`
definition and `496a3e469fe0`, which describes the parent-device
namespace ID. |
| 3.5 Prerequisites | The local generator supports subset overrides,
repeated nests, and repeated strings. Applying only this candidate to
the local spec was sufficient to generate, compile, and exercise the
corrected userspace parsers. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found v1 on September 10 and v2 on September 15. Automated review of v1
identified that `region-get` still omitted its snapshot list. V2 added
it along with region size and maximum snapshot count. V2 is the revision
matching the commit. No NAK appeared in the retrieved thread. [V1
review](https://lists.openwall.net/netdev/2026/09/11/393) · [V2
submission](https://lists.openwall.net/netdev/2026/09/15/554) |
| 4.2 Recipients | `b4 dig -w` confirmed that the submission included
`netdev`, devlink maintainer Jiri Pirko, YNL maintainer Donald Hunter,
and networking maintainers. The patch-specific v2 feedback I found was
automated. [Original submission](https://patch.msgid.link/20260915161341
.1053476-7-kuba@kernel.org) |
| 4.3 Bug report | The commit link leads to the patch. The v2 review
described last-value-wins decoding and suggested a `Fixes:` tag. I
verified the decoding behavior independently. No separate field report
or affected-user count was established. [V2
review](https://lists.openwall.net/netdev/2026/09/16/554) |
| 4.4 Series context | Patch 3 supplied the `nested-devlink` description
already present locally. Patch 8, `826e2a736e33`, addresses a separate
omission of alignment padding in several subsets, including `dl-region-
chunk`. Its effect is distinguishable in testing below. |
| 4.5 Stable discussion | The retrieved netdev thread contained no
explicit stable nomination or objection. Direct stable-archive requests
returned HTTP 403 or 503, and indexed searches found no separate
request. The wider stable-list history remains unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The patch changes YAML. The three kernel producers
named in the message are `devlink_nl_region_read_fill()`,
`devlink_nl_region_snapshots_id_put()`, and
`devlink_nl_linecard_fill()`. |
| 5.2 Callers | `devlink_nl_region_read_dumpit()` calls the read filler.
The region GET do and dump paths reach the snapshot helper through
`devlink_nl_region_fill()`. Line-card GET do, dump, and notification
paths call the line-card filler. |
| 5.3 Callees | The read filler obtains at most 256 bytes per iteration
and calls `devlink_nl_cmd_region_read_chunk_fill()` to emit data and
address. The snapshot helper calls `devlink_nl_region_snapshot_id_put()`
once per list entry. The line-card filler calls `nla_put_string()` once
per supported type and emits the current type separately. |
| 5.4 Reachability | Generic Netlink dispatch registers all three
operations. Region GET and line-card GET allow unprivileged queries for
visible objects. Region READ sets `GENL_ADMIN_PERM`, which dispatch
checks against `CAP_NET_ADMIN`. |
| 5.5 Similar patterns | The same spec already marks repeated DPIPE
table nests and device-info version nests with `multi-attr`. The line-
card change uses the subset override so that only the supported-types
nest changes multiplicity. |

Sources for these paths are the local [region
implementation](/home/sasha/linux-cve/net/devlink/region.c:94), [line-
card implementation](/home/sasha/linux-cve/net/devlink/linecard.c:73),
[operation registrations](/home/sasha/linux-
cve/net/devlink/netlink_gen.c:1029), and [Python reply
decoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:999).

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `HEAD` is exactly `v7.3.6`, commit `1a0388846138`.
Its spec contains all three singular subset entries and all three
incomplete reply descriptions. |
| 6.2 Backport difficulty | Clean apply. `git apply --check --verbose`
accepted all seven default-context hunks with line offsets only. The
local schema validated the patched YAML. |
| 6.3 Other fixes | The local `nested-devlink` and parent-device
corrections do not fix these replies. The baseline decoder and generated
headers independently demonstrate that the defect persists at `HEAD`. |

### Phase 7 — Subsystem and maintainer context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for devlink diagnostics and
management. The affected consumers use the machine-readable networking
spec to interpret device replies. |
| 7.2 Activity | The local 20-commit histories show active maintenance
in both `net/devlink/` and `Documentation/netlink/specs/`, including
region snapshot lifetime fixes and devlink specification corrections. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of spec-driven devlink clients querying devices
with regions or line cards. Kernel support is gated by
`CONFIG_NET_DEVLINK`. |
| 8.2 Trigger | A reply containing two or more like-named entries in one
nest deterministically loses earlier entries in the old Python decoder.
Generated C clients lack the omitted reply fields even for one entry.
The operation-specific privilege checks are recorded in step 5.4. |
| 8.3 Severity | **MEDIUM.** A successful diagnostic read can silently
return incomplete data to the application. In the two-chunk test, 256 of
512 payload bytes were absent from the decoded result. The snapshot
inventory and supported-type list were likewise truncated. |
| 8.4 Trade-off | The benefit is complete diagnostic output on the
affected paths. Kernel regression risk is very low: generated kernel
source and header compared byte-for-byte equal. The practical risk is
confined to consumers of the corrected userspace representations. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is a reproduced loss of
reply data, a clean standalone application, and successful Python and
generated C parser tests. The considerations against are the userspace
result-shape change and the separate padding limitation. A strict Python
decoder rejected a chunk containing `DEVLINK_ATTR_PAD` both before and
after this patch. That limitation does not diminish the demonstrated fix
for repeated entries. Live-hardware behavior and deployment prevalence
remain unverified.

**9.2 Record:** Assessment against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local Python and generated C
parsers preserved both entries in all three test cases. |
| Fixes a real user-visible bug | PASS | The original Python decoder
discarded data, and original C reply structures omitted it. |
| Important issue | PASS | Silent loss of requested diagnostic data
meets the rules’ user-visible correctness threshold. |
| Small and contained | PASS | One YAML file, +24/−4. |
| No new feature or kernel API | PASS | The kernel already emits these
attributes. All parsed request descriptions and generated kernel code
compare equal. |
| Applies to this tree | PASS | The exact patch passed the apply check
and worked against the v7.3.6 tools. |

**9.3 Record:** The documentation/specification correction exception
applies. The executable decoder tests also establish a functional
benefit.

**9.4 Record:** The verified benefit to devlink users and the small
regression surface justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, exact HEAD tag, and
project-memory location. The matching project had no `memory/` index. A
path-limited subject lookup and `git show` confirmed the upstream SHA,
author, body, and both trailers. |
| 2 | Inspected the full diff, blob IDs, and `--numstat`. Compared
parsed YAML before and after. Only the indicated replies gained
attributes, and all request descriptions compared equal. |
| 3 | Ran line-range blame, path-limited file and author histories, `git
show`, and `git merge-base --is-ancestor` checks against HEAD and
release tags. Read the maintainer entries and generator type handling. A
malformed initial maintainer-search expression was corrected and rerun
successfully. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved thread, the
netdev archive copies, and the series patches. Direct archive access was
intermittent. The stable-list search limitation is recorded in step 4.5.
|
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace registrations, callers, loops, attribute writes, sibling specs,
and decoder assignment behavior. |
| 6 | Ran `git apply --check`, applied the patch to a temporary copy of
the local spec, validated it, and generated userspace and kernel C
sources and headers before and after. Both userspace versions compiled.
Both kernel outputs compared identical. The checkout’s reviewed files
remained clean. |
| 7 | Checked `MAINTAINERS`, `net/Kconfig`, `net/Makefile`, and path-
limited subsystem histories for ownership, configuration, and activity.
|
| 8 | Ran local Python decoding against paired chunks, snapshot IDs, and
type strings. Ran the three patched generated C reply parsers on in-
memory Netlink messages and checked counts, values, chunk addresses, and
payload bytes. Two initial test-harness compile errors in dump-list
cleanup were corrected before the successful run. Separately confirmed
the pre-existing strict-Python padding error. |
| 9 | Checked the local stable rules, upstream ancestry, patch scope,
apply result, and test results. No live-device test, field incidence
estimate, or exhaustive stable-list result was used to decide the
verdict. |

**YES**

 Documentation/netlink/specs/devlink.yaml | 28 ++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 85b6fb5a78afb..584fa11591b15 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -1235,6 +1235,7 @@ attribute-sets:
     attributes:
       -
         name: region-snapshot
+        multi-attr: true
 
   -
     name: dl-region-snapshot
@@ -1249,6 +1250,7 @@ attribute-sets:
     attributes:
       -
         name: region-chunk
+        multi-attr: true
 
   -
     name: dl-region-chunk
@@ -1339,6 +1341,7 @@ attribute-sets:
     attributes:
       -
         name: linecard-type
+        multi-attr: true
 
   -
     name: dl-selftest-id
@@ -1985,7 +1988,7 @@ operations:
         post: devlink-nl-post-doit
         request:
           value: 42
-          attributes: &region-id-attrs
+          attributes:
             - bus-name
             - dev-name
             - index
@@ -1993,7 +1996,15 @@ operations:
             - region-name
         reply: &region-get-reply
           value: 42
-          attributes: *region-id-attrs
+          attributes:
+            - bus-name
+            - dev-name
+            - index
+            - port-index
+            - region-name
+            - region-size
+            - region-max-snapshots
+            - region-snapshots
       dump:
         request:
           attributes: *dev-id-attrs
@@ -2059,6 +2070,7 @@ operations:
             - index
             - port-index
             - region-name
+            - region-chunks
 
     -
       name: port-param-get
@@ -2458,14 +2470,22 @@ operations:
         post: devlink-nl-post-doit
         request:
           value: 78
-          attributes: &linecard-id-attrs
+          attributes:
             - bus-name
             - dev-name
             - index
             - linecard-index
         reply: &linecard-get-reply
           value: 80
-          attributes: *linecard-id-attrs
+          attributes:
+            - bus-name
+            - dev-name
+            - index
+            - linecard-index
+            - linecard-state
+            - linecard-type
+            - linecard-supported-types
+            - nested-devlink
       dump:
         request:
           attributes: *dev-id-attrs
-- 
2.53.0

