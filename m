Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874778;
	b=utKSFcHL/oHXQcEsUfYNOmIhNZqFUAmYlrgnrdbeeSITPoPrhn+JQflPAkgN+2V/50Kw
	 weD4Qz5mYUf02yD08qutv2Uk7YOzuz72Is0730U25HbEjHxeFaySl2MW6yZbYaBXwbRCa
	 R0TtmvZFyCPIq198jMyxwuvr5Ri5IBt8mDwf4yvPnYmn8rTdvdOFY9BU0DeYtmqSU5y4b
	 5soneiKeoeYbkrqd8IM1AWpNl6W+r/n6EDiWaNiympBM3frbS8kS/rGZhFKrx9bLFWKaK
	 7TmlGBU4cwjuoI3q4VyK5v3wrM1bitbKjaI7cX4FrA8p1tmKLspIiK5xfZv/17kqqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xQR2t0ST5aTVcLkya44NRA3x/IzEkLp+fmFJptPfNfU=;
	b=XDrRRWkET8SjYGKFTftFBkZrM9N5On0LnzGH6DdImwbDaod2dduJ2omhQCySZ8LWDWUB
	 /1VN+Qdbn0reIV88XW9WJzwRjt5jZjKvNlZH/kPmoHrc4g6h5b0frnANgakVRQ9wrzf30
	 Np0U4SE/H8Eza++3DOLd908xkEYoXJavPb2Pk+QwD3d2rzrCKbWLQqw/mcuWUJjLJaO+Q
	 XVdjo/M5k1q/nZKTGRSGToebtbQ7PS6e20OEZAHCtx62ERM8TQuyih01eq5bwJfCnOrTa
	 9F5hz74LdjZMS7EgtfNmT6jo5ZWdpmSLf1lbnOyp/vGWJ8zbfBPkSE8CkvMsJXCAcVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0IYt+gv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5136148078;
	Mon, 21 Dec 2026 17:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0IYt+gv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D39A1F008B4;
	Mon, 21 Dec 2026 17:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874777;
	bh=xQR2t0ST5aTVcLkya44NRA3x/IzEkLp+fmFJptPfNfU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a0IYt+gv29p4wzkUv/sWlT+EjQ4FABQVr4zEFoXkIbm0pcSHH0MJHt0eMQDCoqe+k
	 bZemVZOhT9h3Vvi7EDQVHbaJKTAwq4BQ10eOS8W1DNaOc97VF+fDLOThSPf/uo9YHk
	 OIz13WqmKG8ILVGcgVIksUcXdtKz6TIGXnejfKsw0Een5s7eAKL+tK9C3WyjKsCPSb
	 W48S5gvf4wHaifaoAB4blAJOphpp9KWNG+wTYCEASNyntotKGYEp3mfwyj8lnMd6vZ
	 4vJ6NMtt+2i+FjJWDx6sA5slNt0kJlyFR3lpNQMJ3QDfaRJ8/97dl6yuwGNRgOk9zO
	 Z6qottGabT/CA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: conntrack: fix the nat-attrs attribute IDs
Date: Mon, 21 Dec 2026 12:02:51 -0500
Message-ID: <20261221171316.1184659-856-sashal@kernel.org>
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

[ Upstream commit 58c7df883ada6d97107cffc07e3b3bb965a761a8 ]

The enum for attr IDs says:

     CTA_NAT_V4_MINIP,
  #define CTA_NAT_MINIP CTA_NAT_V4_MINIP
     CTA_NAT_V4_MAXIP,
  #define CTA_NAT_MAXIP CTA_NAT_V4_MAXIP
     CTA_NAT_PROTO,
     CTA_NAT_V6_MINIP,
     CTA_NAT_V6_MAXIP,

Move nat-proto to the right place in the YAML spec to make sure
the attr IDs match.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260910003852.2184031-5-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `58c7df883ada6` to the checked-out **v7.3.6** tree. Its
conntrack specification assigns the wrong wire IDs to three NAT
attributes. I verified that the local YNL encoder produces all three
incorrect IDs and that applying this patch alone makes all five NAT IDs
match the local UAPI. The patch applies cleanly.

## Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 | The subsystem is `netlink: specs: conntrack`. The verb is `fix`.
The stated intent is to align the YAML attribute IDs with `enum
ctattr_nat`. |
| 1.2 | The complete trailers are `Reviewed-by: Hangbin Liu
<liuhangbin@kylinos.cn>`, `Link:
https://patch.msgid.link/20260910003852.2184031-5-kuba@kernel.org`, and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There is no reporter,
tester, `Fixes`, `Acked-by`, or stable trailer. |
| 1.3 | The author identifies the root cause directly. The UAPI places
`CTA_NAT_PROTO` between the IPv4 and IPv6 bounds, while the YAML places
it last. The message gives no affected version, crash trace, or user
incident. |
| 1.4 | This is an explicit correctness fix. Its significance comes from
the numbering rule: declaration order determines the serialized ID when
`value` is omitted. [Netlink specification rules](/home/sasha/linux-
cve/Documentation/userspace-api/netlink/specs.rst:202) |

## Phase 2 — Diff and wire IDs

| Attribute | v7.3.6 YNL encoder | Patched YNL encoder | v7.3.6 UAPI |
|---|---:|---:|---:|
| `nat-v4-minip` | 1 | 1 | 1 |
| `nat-v4-maxip` | 2 | 2 | 2 |
| `nat-proto` | 5 | 3 | 3 |
| `nat-v6-minip` | 3 | 4 | 4 |
| `nat-v6-maxip` | 4 | 5 | 5 |

| Step | Record: finding |
|---|---|
| 2.1 | One file, one hunk, four lines added and four removed in
`Documentation/netlink/specs/conntrack.yaml`. No function changes. |
| 2.2 | The hunk moves the existing `nat-proto` nest immediately after
`nat-v4-maxip`. Its type and nested port definition stay intact. |
| 2.3 | This is a wire-format description bug. For example, the old
encoder labels a protocol nest with ID 5, which the kernel defines as
the IPv6 maximum address. [Local specification](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:307) · [UAPI
enum](/home/sasha/linux-
cve/include/uapi/linux/netfilter/nfnetlink_conntrack.h:158) |
| 2.4 | The fix is surgical. Both YAML versions pass schema validation,
but only the patched version passes the numeric UAPI comparison.
Regression risk is low because the edit is confined to the incorrect
ordering. |

## Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 | Blame attributes the entire misordered block to Florian
Westphal’s `23fc9311a526a`, which introduced the conntrack
specification. It first shipped in v6.15. Ancestry checks place it after
v6.14, in v6.15-rc1, and in this checkout. The UAPI ordering predates
the YAML. |
| 3.2 | There is no `Fixes` target. I inspected the introducing commit
identified by blame and confirmed its presence in `HEAD`. |
| 3.3 | Recent local changes `2a004bfb62bdb` and `8b348496cbec0` correct
the conntrack filter type and dump masks. Neither corrects the NAT IDs.
The candidate was submitted in a series. |
| 3.4 | Jakub Kicinski is listed as a YNL and networking maintainer. His
adjacent conntrack commits corrected the timestamp type, reply attribute
lists, and SCTP state names. [YNL maintainers](/home/sasha/linux-
cve/MAINTAINERS:30079) |
| 3.5 | The sibling commits change separate definitions. Applying and
testing this hunk by itself on v7.3.6 established that it has no series
prerequisite here. |

## Phase 4 — Mailing-list evidence

| Step | Record: finding |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to patch 4/7. Its revision
search returned v1 only. Hangbin Liu reviewed the series against the
conntrack code. The retrieved thread contains no NAK, requested change
to this hunk, or stable nomination. [Original patch](https://patch.msgid
.link/20260910003852.2184031-5-kuba@kernel.org) ·
[Review](https://lore.kernel.org/netdev/aqJQ2rz2HDF5FTM3@fedora/) |
| 4.2 | Original recipients included YNL maintainer Donald Hunter,
Netfilter maintainers Florian Westphal and Pablo Neira Ayuso, and the
`netdev` and `netfilter-devel` lists. Hangbin supplied the review
trailer. |
| 4.3 | The cover letter credits Clashiko with raising pre-existing
issues. The thread and targeted searches yielded no separate user
report, affected-user count, or production failure specific to these NAT
IDs. [Cover letter](https://lore.kernel.org/netdev/20260910003852.218403
1-1-kuba@kernel.org/) |
| 4.4 | The other six patches address timestamps, reply attribute lists,
SCTP names, helper info, per-CPU stats, and obsolete attributes. Patch 2
supplies relevant context: `CTA_NAT_SRC` and `CTA_NAT_DST` are input-
only. I verified that against the local kernel. [Patch 2](https://lore.k
ernel.org/netdev/20260910003852.2184031-3-kuba@kernel.org/) |
| 4.5 | Independent stable-list discussion is **unverified**. Direct
archive searches returned HTTP 403, and stable-specific b4 queries
returned server errors. |

## Phase 5 — Code semantics and reachability

| Step | Record: finding |
|---|---|
| 5.1 | No functions are modified. The relevant consumers are
`SpecAttrSet.__init__()`, `YnlFamily._add_attr()`, and
`YnlFamily._decode()`. |
| 5.2 | The YNL CLI loads the family specification. The request encoder
calls `_add_attr()`, which processes nested sets recursively. Both `nat-
src` and `nat-dst` reference this same `nat-attrs` set. [YNL
encoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:821) |
| 5.3 | `SpecAttrSet` assigns consecutive values starting at 1 and
builds lookup tables by name and ID. The encoder writes `attr.value` to
the attribute header. The decoder looks up the received type by ID. [ID
assignment](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/nlspec.py:218)
· [Decoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1045) |
| 5.4 | The kernel consumes these nests on conntrack creation through
`ctnetlink_new_conntrack()`, `ctnetlink_create_conntrack()`,
`ctnetlink_setup_nat()`, and the NAT parser. The local YAML exposes only
`get` and `get-stats`, and the kernel does not emit these nests in
ordinary dumps. The verified user-space effect is incorrect
serialization by a consumer of the specification. [Local
operations](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:562) · [Kernel NAT
setup](/home/sasha/linux-cve/net/netfilter/nf_conntrack_netlink.c:1906)
|
| 5.5 | The adjacent `nat-proto-attrs` port minimum and maximum already
match UAPI IDs 1 and 2. Within `nat-attrs`, the comparison found exactly
the three mismatches shown above. |

## Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. The
checked-out YAML contains the original faulty order at lines 307–326. |
| 6.2 | `git apply --check --index` passed. The exact diff also applied
with zero fuzz to a temporary copy of the local file, which I used for
the encoder test. No backport adjustment is needed. |
| 6.3 | The path-limited history and the encoder output agree that this
checkout has no equivalent correction. |

## Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 | **IMPORTANT** — Netlink specifications for the Netfilter
conntrack userspace interface. The change is confined to its machine-
readable description. |
| 7.2 | The local history shows active specification maintenance,
including the two conntrack filter and mask corrections and recent
changes to other Netlink family descriptions. |

## Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 | The affected population is users and tools deriving conntrack
NAT attribute IDs from this YAML. |
| 8.2 | The mismatch is deterministic whenever a consumer uses one of
the three affected names. Offline encoding requires no privileges.
Actual kernel NAT setup uses conntrack Netlink and NAT support, and
nfnetlink checks `CAP_NET_ADMIN` for the socket’s network namespace.
Production frequency is unverified. [Capability
check](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:659) |
| 8.3 | **MEDIUM for interface correctness.** The encoder test
demonstrated wrong wire IDs for both source and destination NAT nests.
No live request failure, crash, data loss, or security impact was
established. |
| 8.4 | The benefit is a verified correction for schema consumers. Risk
is low: one declaration moves, the kernel ABI is established, and all
five resulting IDs match it. |

## Phase 9 — Stable decision

| Step | Record: finding |
|---|---|
| 9.1 | **For inclusion:** the defect exists locally, the encoder test
measures its effect, the patch has independent review, and it applies
alone. **Limiting factors:** the local specification has no create
operation, and no production incident was verified. Independent stable-
list discussion remains unknown. |
| 9.2 | The six criteria are recorded below. |
| 9.3 | The **incorrect-documentation exception** applies. The benefit
is measurable because tooling consumes this document as a wire-format
specification. |
| 9.4 | The demonstrated interface correction and clean standalone
application justify inclusion in v7.3.6. |

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — the patched encoder matched
the compiled local UAPI for all five attributes under both NAT parents.
|
| Fixes a real user-facing bug | **PASS** — the local encoder emitted
three incorrect IDs before the change. |
| Fixes an important issue | **PASS** — three fields in a published
binary interface description identify the wrong data. Severity is
limited to interface correctness. |
| Small and contained | **PASS** — one four-line block moves within one
YAML file. |
| Introduces no new feature or API | **PASS** — the existing fields
acquire their established UAPI numbers. |
| Applies to the local tree | **PASS** — the exact patch passed the
index check and the temporary-copy test. |

## Verification

- **Phase 1.** Identified the tree from `git describe HEAD`, `git rev-
  parse`, and the Makefile. A path-limited subject search found the
  upstream object. `git show --format=fuller` verified the body and
  trailers.
- **Phase 2.** Inspected the full patch and numstat, the local YAML,
  `enum ctattr_nat`, and the documented implicit-ID rule. Compiled a
  probe against the checkout’s UAPI header. The first compile treated
  the raw-header warning as an error. The exported-header-mode retry
  succeeded and printed `1 2 3 4 5`.
- **Phase 3.** Ran line-limited blame on the YAML and UAPI, inspected
  `23fc9311a526a`, checked release and `HEAD` ancestry, and examined
  file-, author-, and subject-limited histories. Compared the preceding
  series hunks and checked the author’s `MAINTAINERS` entries.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the
  11-message thread. The installed b4 required separate `-w` and `-m`
  calls. Web fetches failed, but b4 recovered the original discussion.
  Subject and attribute-name searches returned the series. Stable-
  specific archive queries remained unavailable after retry.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function reads to trace YNL serialization, kernel dispatch, NAT
  parsing, and uses of both NAT parent IDs and the compatibility alias.
  Compared the neighboring port enum with the YAML.
- **Phase 6.** Checked local history and ancestry, ran `git apply
  --check --index`, and applied the patch to a temporary copy. Both
  specifications validated. The local YNL encoder produced `1 2 5 3 4`
  before and `1 2 3 4 5` after for both `nat-src` and `nat-dst`, in the
  field order shown above. The tracked checkout remained clean.
- **Phase 7.** Read the YNL, networking, and Netfilter maintainer
  entries and the last 20 path-limited commits under
  `Documentation/netlink/specs`.
- **Phase 8.** Checked the operation list, Kconfig, kernel NAT policy,
  and namespace capability check. Testing was offline. Live request
  outcomes, production frequency, and affected-user counts remain
  unverified.
- **Phase 9.** Compared the verified scope, user-visible encoding
  defect, and standalone test with the [local stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9).

**YES**

 Documentation/netlink/specs/conntrack.yaml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/netlink/specs/conntrack.yaml b/Documentation/netlink/specs/conntrack.yaml
index 81da2c02a43fb..81079793fc961 100644
--- a/Documentation/netlink/specs/conntrack.yaml
+++ b/Documentation/netlink/specs/conntrack.yaml
@@ -320,16 +320,16 @@ attribute-sets:
         name: nat-v4-maxip
         type: u32
         byte-order: big-endian
+      -
+        name: nat-proto
+        type: nest
+        nested-attributes: nat-proto-attrs
       -
         name: nat-v6-minip
         type: binary
       -
         name: nat-v6-maxip
         type: binary
-      -
-        name: nat-proto
-        type: nest
-        nested-attributes: nat-proto-attrs
   -
     name: seqadj-attrs
     attributes:
-- 
2.53.0

