Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874714;
	b=s7ogX3s3hi5KJXBZsNxAqM2DzYw5fyHaB7LtDBhvxH4YjHNhRHd8ACEahRKy0zmMShbO
	 CuRtWluWGvPVO736/RL3LgqtVscJVQp2W/aevwq9/GA9mSl27XK0Q13hV+yXp1/KmPLdw
	 WQMrQZKwhWF4Cg3I/MUnGHT9+sSOhbct/eisdoCWbilVitw8XRhKXMccg/mo1/Hgq+zd7
	 VyF2nnJxRnubCXyxDYQs3YuK3CgREb0dGWokwvSfkp3HYTqcaW5Jh9dNCvqQzZ+mZXlIs
	 LLsQRB3ipt3ErC3LWxdteIyvKX3IoKtzdwZ3LLGqhX07ZaTLieck2iR7GZNXAErUCcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GcNwAZz5MToEKrhJi3cHrc3SYLBWj4NBVm0Lbq8V1Sw=;
	b=KghiHoV/E3kIrzGriCtvX/SLn2qJNQJqMUF2gVP+hFb4lzQrXRFewQyHxD+M3cP6/AH1
	 ZzFbb5kz25US30C3x8gFBoHDDL4Y1QydP3MS+vNFhsgaAf+mY+3hI2u4iwAQnAQUxPgfT
	 JJbT1oWI8ynsIQMmA4sGkisj005QFzZ5hVfK2ssvCPM/GkCeeKLQgVdpXz07T5yQqeb2U
	 BiCbhuOIQPvVuF48F9Q7UZJwmVwdlvw+wWeCpSHVndUk6x6KRv9h45Ghwuv30qB65nPB1
	 3JN0IIk9HlhLM7vJmcCehqNAZ7ZAkp02vq7ZtatvXrWNXyciQgM0CVSqWM5sjStPwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vx8QSZwV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82119606B9A4;
	Mon, 21 Dec 2026 17:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vx8QSZwV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881FC1F00AEC;
	Mon, 21 Dec 2026 17:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874714;
	bh=GcNwAZz5MToEKrhJi3cHrc3SYLBWj4NBVm0Lbq8V1Sw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vx8QSZwVq3m47BCmMK0y9kHdNbrH8HhUSQooBagh2UW4I8Fmgnwom4WbmqLUdUYWA
	 4sRlC9n+cWRCXsNHqEsMmX+unKlwffNl5SV9q84purhctlPsJ/5bb256ERcESKCzP/
	 VWSrUcSWAGayMd+0P0Pl1MauoQkIkGkzPFUT4zl4AZ9fX4aT2CwXW755185e8lU1By
	 83lJgx4im5A5VM1PL++drUjgAvtPkk6Y3bCv01vfr8E1OpDQ38WJR3truYItMkUfh8
	 dbzRUmZcxgKsbiuD8BnDeineYQpVra/1wO3sh6c4wfaglcLAUo34MqiVmmI6SQFoC9
	 PcjM8og5o2eeA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: devlink: add pad to the subsets carrying padded u64s
Date: Mon, 21 Dec 2026 12:02:15 -0500
Message-ID: <20261221171316.1184659-820-sashal@kernel.org>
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

[ Upstream commit 826e2a736e333cb5a13461fa5098d692e84ccea8 ]

We are missing the pad attribute in a number of subsets.
Worse, dl-attr-stats which is a separate attr space doesn't
define pad, but reuses the value from the root attr set
(DEVLINK_ATTR_PAD). This would break parsing stats on
an arch without CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS.

Link: https://patch.msgid.link/20260915161341.1053476-9-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `826e2a736e33` to the checked-out v7.3.6 tree.** Its strict
Python YNL decoder rejects valid devlink replies containing padding
attribute 61. I verified the failure in all six affected attribute sets.
With only this patch applied to a temporary copy of the local
specification, the same messages decoded correctly, unpadded messages
still passed, and the generated kernel source and header were byte-for-
byte identical.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `netlink: specs: devlink`. The action
  is `add`. The stated intent is to describe padding already emitted
  alongside 64-bit values.
- **1.2 Record:** The complete trailers are `Link:
  https://patch.msgid.link/20260915161341.1053476-9-kuba@kernel.org` and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The commit carries
  no reporter, tester, reviewer, acknowledgment, `Fixes`, or stable
  trailer. [Original submission](https://patch.msgid.link/20260915161341
  .1053476-9-kuba@kernel.org)
- **1.3 Record:** The author identifies missing padding declarations in
  several subsets. The statistics nest has its own numbering but the
  kernel emits the root `DEVLINK_ATTR_PAD` inside it. The stated symptom
  is a statistics parsing failure on architectures without
  `CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS`. The message gives no
  affected release, user report, or crash trace.
- **1.4 Record:** This is a functional fix despite the subject’s use of
  “add.” The YAML controls attribute lookup in the in-tree decoder. The
  missing entry causes an exception on a valid message. [Decoder
  lookup](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1045)

### Phase 2 — Diff

- **2.1 Record:** One file changes,
  `Documentation/netlink/specs/devlink.yaml`, with 14 insertions and
  zero deletions across six upstream hunks. No function is modified.
  [Local specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/devlink.yaml:991)
- **2.2 Record:** Five subsets gain a reference to the root `pad`. They
  are `dl-dpipe-table`, `dl-dpipe-entry`, `dl-resource`, `dl-region-
  chunk`, and `dl-health-reporter`. The sixth hunk gives `dl-attr-stats`
  its own `pad` entry with type `pad` and explicit value 61. All six
  changes affect normal reply decoding.
- **2.3 Record:** This is a protocol-description error. Subsets inherit
  the numeric ID of a listed root attribute. The independent stats set
  numbers its counters 0, 1, and 2, so an implicit next entry would get
  3. The explicit 61 matches the kernel UAPI. YNL looks up the numeric
  ID before it can recognize and skip padding. [Attribute
  numbering](/home/sasha/linux-
  cve/tools/net/ynl/pyynl/lib/nlspec.py:213) · [Kernel
  UAPI](/home/sasha/linux-cve/include/uapi/linux/devlink.h:486)
- **2.4 Record:** The fix is surgical. Both schema versions validated.
  The patched decoder preserved the tested counter values, and
  regenerating the kernel devlink source and header produced identical
  files. Regression risk is very low.

### Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diffs identify
  `f2f9dd164db0` for the dpipe table, dpipe entry, and resource subsets,
  first present in v6.7. Commit `68c84289bcc0` introduced the region
  chunk, health reporter, and stats sets, first present in v6.8. Both
  commits are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. I checked the
  introducing commits directly. The earlier partial devlink
  specification, `74bf6477c18b`, contained none of these six sets.
- **3.3 Record:** Recent local changes `496a3e469fe0` and `d9a8d1dc40a6`
  describe nested devlink handles. Neither supplies the missing padding.
  Upstream, the candidate was one member of a larger devlink
  specification series.
- **3.4 Record:** Jakub Kicinski is listed as a general networking
  maintainer. His nearby commits cover devlink nested handles and region
  attributes. Jiri Pirko is the listed devlink maintainer. [Networking
  maintainers](/home/sasha/linux-cve/MAINTAINERS:19014) · [Devlink
  maintainer](/home/sasha/linux-cve/MAINTAINERS:7539)
- **3.5 Record:** The patch references no prerequisite commit. The root
  padding definition, all six sets, and YNL’s padding handling already
  exist locally. Applying and testing this patch alone established that
  no companion patch is required for this fix.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the upstream commit to v2 patch 8/9.
  The first submission was patch 8/8. Both revisions have the same patch
  ID, and the author marked v2 unchanged. Sashiko’s automated review
  suggested a `Fixes:` trailer for backport tracking. I found no patch-
  specific NAK or requested code change in the retrieved discussion. [V1
  review](https://lists.openwall.net/netdev/2026/09/11/390) · [V2
  submission](https://lists.openwall.net/netdev/2026/09/15/564) · [V2
  review](https://lists.openwall.net/netdev/2026/09/16/517)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that the
  patch went to David Miller and copied `netdev`, Jiri Pirko, and other
  networking maintainers. The retrieved patch has no independent human
  review or test trailer.
- **4.3 Record:** The commit link leads to the patch submission. I found
  no separate reporter, affected-user count, or hardware test report
  there.
- **4.4 Record:** The series also covered port-function policy, nested
  handles, region multiplicity, and rate validation. The v2 cover letter
  identifies changes to other patches. The local standalone test
  establishes this patch’s independence. [Series cover
  letter](https://lists.openwall.net/netdev/2026/09/15/548)
- **4.5 Record:** The retrieved netdev discussion contains the automated
  backport-tracking suggestion. Direct stable-list searches returned
  HTTP 403, and indexed searches did not establish a separate stable
  nomination or objection. Stable-list history is **unverified** and
  carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The patch changes six schema definitions. The relevant
  existing functions are the devlink reply builders,
  `devlink_nl_put_u64()`, the netlink alignment helpers, and
  `YnlFamily._decode()`.
- **5.2 Record:** The kernel emits the affected values while
  constructing dpipe table and entry replies, resource descriptions,
  region-read chunks, health-reporter replies, and trap, trap-group, or
  policer statistics. YNL’s normal `do()` and `dump()` reply path calls
  `_decode()` with the operation’s attribute set.
  [Dpipe](/home/sasha/linux-cve/net/devlink/dpipe.c:156) ·
  [Resources](/home/sasha/linux-cve/net/devlink/resource.c:174) ·
  [Regions](/home/sasha/linux-cve/net/devlink/region.c:764) ·
  [Health](/home/sasha/linux-cve/net/devlink/health.c:259) · [YNL reply
  path](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1427)
- **5.3 Record:** `devlink_nl_put_u64()` passes `DEVLINK_ATTR_PAD` to
  `nla_put_u64_64bit()`. When alignment requires it, `nla_align_64bit()`
  emits a zero-payload attribute before the u64. On receipt, strict YNL
  raises on an unknown ID and skips an attribute whose declared type is
  `pad`. [Devlink emitter](/home/sasha/linux-
  cve/net/devlink/devl_internal.h:227) · [Alignment test and
  emission](/home/sasha/linux-cve/include/net/netlink.h:2364) ·
  [Decoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1054)
- **5.4 Record:** One verified path is `DEVLINK_CMD_TRAP_GET` →
  `devlink_nl_trap_get_doit()` → `devlink_nl_trap_fill()` →
  `devlink_trap_stats_put()` → `devlink_nl_put_u64()`. The handler
  returns the message through `genlmsg_reply()`. This is reachable
  through an ordinary userspace query against a device exposing the
  trap. [Operation registration](/home/sasha/linux-
  cve/net/devlink/netlink_gen.c:1191) · [Stats
  serialization](/home/sasha/linux-cve/net/devlink/trap.c:209) · [Reply
  handler](/home/sasha/linux-cve/net/devlink/trap.c:304)
- **5.5 Record:** The devlink root already declares `pad`, and the
  ethtool specification also uses typed padding. Upstream commit
  `398f802dba01` applies the same subset-padding correction to DPLL.
  [Devlink root padding](/home/sasha/linux-
  cve/Documentation/netlink/specs/devlink.yaml:466) · [Ethtool
  padding](/home/sasha/linux-
  cve/Documentation/netlink/specs/ethtool.yaml:462)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile confirms 7.3.6. All six incomplete
  definitions are present in the checked-out file. [Kernel
  version](/home/sasha/linux-cve/Makefile:2) · [Local stats
  definition](/home/sasha/linux-
  cve/Documentation/netlink/specs/devlink.yaml:1276)
- **6.2 Record:** `git apply --check --verbose` accepted all six
  upstream hunks with line offsets only. Applying the same diff to a
  temporary copy succeeded without edits.
- **6.3 Record:** The scoped file history and current schema showed no
  equivalent local repair. The unpatched decoder failed on attribute 61
  in every affected set.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — devlink is a networking device-
  management interface. The affected users are those reading the
  relevant device information through a consumer of this specification.
  [Devlink operations](/home/sasha/linux-
  cve/net/devlink/netlink_gen.c:1191)
- **7.2 Record:** The subsystem is active. The recent path-limited
  history includes resource-dump support, health-reporter configuration,
  nested-handle descriptions, and region fixes. Blame dates these
  particular schema omissions to 2023.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified impact is configuration- and client-
  specific. It affects strict schema-driven clients reading padded
  replies from a devlink device that exposes the requested information.
- **8.2 Record:** The kernel emits the pad when
  `CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS` is unset and the message
  position requires alignment. This is deterministic for a given layout.
  Trap GET and dump have no generic-netlink admin-permission flag, so an
  unprivileged reader can encounter the issue on a visible device. Field
  frequency is unverified. [Alignment condition](/home/sasha/linux-
  cve/include/net/netlink.h:2364) · [Trap operation
  flags](/home/sasha/linux-cve/net/devlink/netlink_gen.c:1191) ·
  [Permission checks](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1182)
- **8.3 Record:** **MEDIUM** — userspace loses the requested reply. In
  the nested-stats test, the local decoder raised `Space 'dl-attr-stats'
  has no attribute with value '61'`. With the patch, the same bytes
  returned 12 packets and 345 bytes.
- **8.4 Record:** The benefit is restoring affected device queries. The
  risk is very low given the existing UAPI value, successful padded and
  unpadded controls, and identical generated kernel code. The benefit
  outweighs the risk.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting is the reproduced parser
  failure, verified kernel encoding, clean standalone application, and
  successful regression controls. The limiting factors are the
  architecture- and client-specific exposure. Live affected-hardware
  behavior, deployment prevalence, and separate stable-list discussion
  remain unverified.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | UAPI value checked at compile
  time. Padded and unpadded decoder tests passed with the patch. |
  | Fixes a real user-facing bug | PASS | The local strict decoder
  rejected valid input in all six sets. |
  | Important issue | PASS | A valid management query can lose its
  entire reply. Severity is medium. |
  | Small and contained | PASS | One YAML file, 14 additions, six hunks.
  |
  | No new feature or API | PASS | The patch describes an attribute the
  kernel already emits. |
  | Applies to this checkout | PASS | All upstream hunks applied without
  adjustment. |

- **9.3 Record:** The applicable exception is a
  documentation/specification correction. Its demonstrated effect on the
  decoder also qualifies it as a functional fix.
- **9.4 Record:** Recommend backporting the upstream change as written
  to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show` verified the author, message, two trailers, and supplied blob IDs.
|
| 2 | Compared both Git blobs, inspected every hunk, and ran `git diff
--check`. Confirmed 14 additions, zero deletions, and a clean whitespace
check. |
| 3 | Ran line-limited blame, inspected both introducing diffs and the
initial partial spec, and checked release and `HEAD` ancestry with `git
merge-base --is-ancestor`. Read path-limited file and author histories
and the relevant `MAINTAINERS` entries. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. The mbox helper
encountered HTTP 503. Direct download of the compressed v2 thread
succeeded and yielded 21 messages. Patchwork confirmed identical v1/v2
patch IDs, and the thread verified recipients and feedback. Direct
stable archive queries returned 403. |
| 5 | Traced operation registration, reply builders, padding helpers,
numeric lookup, and recursive userspace decoding in local source.
Compiled assertions against the local UAPI confirming pad ID 61 and
stats IDs 0, 1, and 2. Inspected the sibling DPLL diff. |
| 6 | Checked the tag, Makefile, exact `HEAD`, current YAML, and scoped
history. Dry-ran the patch, then applied it only to a temporary copy.
Verified the reviewed checkout files still matched `HEAD`. |
| 7 | Read the devlink maintainer entry, Kconfig/build wiring, and
recent history under `net/devlink` and `Documentation/netlink/specs`. |
| 8 | Validated both schemas and exercised the checkout’s actual Python
decoder offline. All six padded fixtures failed before and passed after.
All six unpadded controls passed both times. A nested stats reply
preserved both counters. Read the generic-netlink permission checks and
trap operation flags. The test host has efficient unaligned access, so
live strict-alignment hardware was not exercised. |
| 9 | Regenerated `netlink_gen.c` and `netlink_gen.h` from both
specifications. Both outputs matched each other and the tracked files
byte for byte. Compared the demonstrated functional impact and patch
scope with the local stable rules. |

**YES**

 Documentation/netlink/specs/devlink.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index d61b6bf14a9c5..85b6fb5a78afb 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -1030,6 +1030,8 @@ attribute-sets:
         name: dpipe-table-resource-id
       -
         name: dpipe-table-resource-units
+      -
+        name: pad
 
   -
     name: dl-dpipe-table-matches
@@ -1064,6 +1066,8 @@ attribute-sets:
         name: dpipe-entry-action-values
       -
         name: dpipe-entry-counter
+      -
+        name: pad
 
   -
     name: dl-dpipe-entry-match-values
@@ -1202,6 +1206,8 @@ attribute-sets:
         name: resource-unit
       -
         name: resource-occ
+      -
+        name: pad
 
   -
     name: dl-resource-list
@@ -1252,6 +1258,8 @@ attribute-sets:
         name: region-chunk-data
       -
         name: region-chunk-addr
+      -
+        name: pad
 
   -
     name: dl-fmsg
@@ -1292,6 +1300,8 @@ attribute-sets:
         name: health-reporter-auto-dump
       -
         name: health-reporter-burst-period
+      -
+        name: pad
 
   -
     name: dl-attr-stats
@@ -1306,6 +1316,10 @@ attribute-sets:
       -
         name: stats-rx-dropped
         type: u64
+      -
+        name: pad
+        type: pad
+        value: 61
 
   -
     name: dl-trap-metadata
-- 
2.53.0

