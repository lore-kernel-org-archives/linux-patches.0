Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873822;
	b=I1Nc0iidrmg9rekDQDX6zIJW/fIEn03jZHp8ZsBErnlVGcbTn8Ldu5VgDwgpE138IrF9
	 CUDbzu0ImWnO9+MGuJyySiRRNVgLQ/PZxDmPz9J1UZL03BWAaR7WEJ4wtZ9/8YTj1BhX1
	 g56zlEEe8hmZYFWtzKy9F1H1+f1ffEjeVGnGNsYmus0X3bFeWvOIX0fTyQ7D6tPNM6Sii
	 i0P2T7scvyhmzGXdvg59atfvB/exj8q8ruvZt0JXsFLtFU1FMsIKL6FFfJ4z1KGVsn/BG
	 ryv5mGVwWWi/ZkFhl1g957EYlojeVpd1YMcMlevTPVjGM0ZBX8kZhP+upqp4HLQLwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=O49KjY42cMzxEF+mDK+/jnjuvUE01jOzTvQSILmnMMs=;
	b=tohq2aPn8WrFK6ddYiXnQkOao+ED2ajqd2bh2lG0sLWACuPXigajYmbRVOj6fRc2t9Gr
	 eCCIj1MERb1CfCMTCXIrsjDl4yateOeCJTZxO8KmdZx6fs2M2CwEVlqWZgpGYr3itbxiP
	 lnbQVFnZEb3UC7AguCl0dm0h803UYFc/ZM0vmiRsH89lrcd4zEF2f18EKIcqN9SRWqioS
	 bmtBvbx5NneqsCZ3kR1tlgsV7dHQZDYuE2FCoPX1CgNiMUBDkzQiUJQDKP2ODbmeIBCmc
	 qdJcGSzB5QOGvID96AgNaNbYrbTXcZMei/GCm+p5YePDmFF6BsQCm72TVC8pIF3+hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5mOsZHr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22326084258;
	Mon, 21 Dec 2026 17:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5mOsZHr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32AD61F00AC4;
	Mon, 21 Dec 2026 17:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873822;
	bh=O49KjY42cMzxEF+mDK+/jnjuvUE01jOzTvQSILmnMMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5mOsZHrkzq3vW6q9SWFiWx7h6K1KPEjriTqVuaT4u2F1H+PaGUBw+giYvTnZH/Cv
	 i0eLe8WzqHO12SjmYXejshxEScwY3dAy2bSNMs4RNhnMTfaGmPLzR/UNWeGdApHhl6
	 l96ZOrJDaYwOGPlIRB98jCJEji9xxO4npbeXRkB0wi4zSRh9xUshoqfLkVPMvzL7xT
	 6utruT3RzZIywHOQv/d35PGweXRxuxeB4CiUSLXj2IO7d6w27q6rLIJovwWTP91Hv9
	 jcbup7vJjKDupbg1eY5ZiK1IogjOatofzowRmnaPlBmdqpLXd1zCODTwT4GXNcrwk6
	 mlJXVOvHq8l6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	jiri@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] devlink: fix the enum behind DEVLINK_ATTR_RELOAD_LIMITS
Date: Mon, 21 Dec 2026 11:54:15 -0500
Message-ID: <20261221171316.1184659-340-sashal@kernel.org>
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

[ Upstream commit 6c53effab88df871c5196b4f026cdac6943283e2 ]

DEVLINK_ATTR_RELOAD_LIMITS carries enum devlink_reload_limit, the spec
says enum devlink_reload_action. The two are unrelated, and have
a different set of values (bits 1, 2 vs bits 0, 1).

AFAICT this is a cosmetic change - both DEVLINK_RELOAD_LIMIT_UNSPEC
and the out of bounds bit 2 will be rejected either way because drivers
don't declare them as supported. User will see either a policy
validation failure or "Requested limit is not supported by the driver".

While at it annotate the right enum for reload-stats-limit

Link: https://patch.msgid.link/20260915161341.1053476-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6c53effab88df` to the checked-out v7.3.6 tree.** The current
kernel rejects the documented `devlink dev reload DEV action fw_activate
limit no_reset` request before the driver sees it. iproute2 sends
selector `0x3` and value `0x2`. In a focused test using v7.3.6’s own
validator, that request returned `-EINVAL` with the current policy and
passed with the candidate. This restores an existing administrative
operation on supporting devices. [iproute2 request encoder](https://gith
ub.com/iproute2/iproute2/blob/v6.12.0/devlink/devlink.c#L2476-L2483) ·
[Kernel reload documentation](/home/sasha/linux-
cve/Documentation/networking/devlink/devlink-reload.rst:49) · [Bitfield
validator](/home/sasha/linux-cve/lib/nlattr.c:66)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `devlink`. Action `fix`. The stated intent is
to associate `DEVLINK_ATTR_RELOAD_LIMITS` with the reload-limit enum. |
| 1.2 Tags | The complete trailers are `Link:
https://patch.msgid.link/20260915161341.1053476-2-kuba@kernel.org` and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. |
| 1.3 Body | The author identifies the wrong enum and expects only a
difference in where unsupported values are rejected. The body also
mentions annotating the statistics attribute. It gives no affected
version, crash trace, or user report. |
| 1.4 Hidden impact | The body considers which **value** bits drivers
support. Netlink also validates the **selector** independently. iproute2
sets selector bit 0 while leaving value bit 0 clear. That distinction
explains the failure of a valid request. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `Documentation/netlink/specs/devlink.yaml` changes by
+14/−1 and `net/devlink/netlink_gen.c` by +1/−1. Total +15/−2. The only
changed C object is the static policy table `devlink_reload_nl_policy`.
|
| 2.2 Hunks | The first YAML hunk defines `reload-limit` with `unspec=0`
and `no-reset=1`. The second assigns that enum to the request bitfield.
The third assigns it to the `u8` statistics field. The generated C hunk
changes the request mask from `0x6` to `0x3`. |
| 2.3 Mechanism | Request-validation logic error. For selector `0x3`,
the existing check evaluates `0x3 & ~0x6` to `0x1` and returns
`-EINVAL`. With mask `0x3`, validation passes and the handler extracts
`0x2 & 0x3 = 0x2`, selecting `NO_RESET` alone. |
| 2.4 Quality | The new mask matches `DEVLINK_RELOAD_LIMITS_VALID_MASK`
in the local UAPI. The compatibility risk is specific: a client sending
undefined selector bit 2 alongside a valid value can now receive
`-EINVAL`. The statistics annotation also changes how schema-aware tools
can display the existing `u8`. [UAPI definition](/home/sasha/linux-
cve/include/uapi/linux/devlink.h:370) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f2f9dd164db079` introduced both the wrong YAML enum and
generated mask `6`. Its parent used the UAPI mask in the handwritten
policy. `cebe7306073d4` removed the old small-ops table. The generated
reload policy was in use by v6.7-rc1, and both commits are ancestors of
local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of the blame-identified commit shows the error arose when
devlink commands were described for generated split operations. |
| 3.3 File history | Recent changes include devlink index support,
resource dumping, and nested-device descriptions. The candidate is the
first patch in its series and needs none of those other series patches
to correct this mask. |
| 3.4 Author | `MAINTAINERS` lists Jakub Kicinski as a general
networking maintainer and Jiri Pirko as the devlink maintainer. Path-
limited author history also shows Kicinski maintaining this
specification, including its nested-device descriptions. |
| 3.5 Prerequisites | The local tree already has the UAPI enum,
`bitfield32` generator support, reload handler, and statistics field.
Applying the candidate by itself and regenerating the C policy confirmed
it is standalone. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by patch ID.
It found v1 1/8 on September 10 and v2 1/9 on September 15, 2026. For
this patch, v2 added the commit-message sentence about statistics. In v2
review, Sashiko identified the full-selector failure and suggested a
`Fixes:` tag. Kicinski replied that bit 1 was the only practically
useful limit. The iproute2 encoder confirms the selected value is bit 1
**and** the selector includes bit 0. [v1](https://lore.kernel.org/netdev
/20260910200312.2665792-2-kuba@kernel.org/) · [v2](https://lore.kernel.o
rg/netdev/20260915161341.1053476-2-kuba@kernel.org/) · [Author’s reply](
https://lore.kernel.org/netdev/20260917181926.5bb21a6b@kernel.org/) |
| 4.2 Reviewers | `b4 dig -w` confirmed that netdev, Jiri Pirko,
networking maintainers, and driver contributors were included. The
retrieved discussion contains automated review and the author’s
response. It establishes neither an independent human test nor a formal
NAK. |
| 4.3 Bug report | The commit link leads to the patch submission. The
selector issue was raised in review. I found no independent field report
or affected-user count. |
| 4.4 Series | The other v2 patches concern port, nested-device, region,
line-card, padding, and rate attributes. The local application and
regeneration checks succeeded with patch 1 alone. [Series cover letter](
https://lore.kernel.org/netdev/20260915161341.1053476-1-
kuba@kernel.org/) |
| 4.5 Stable discussion | The reviewer explicitly raised stable-backport
implications on netdev. The successful stable-list search returned
unrelated results, and narrower archive queries encountered server
errors. A separate stable-list request remains unverified. [Review messa
ge](https://lore.kernel.org/netdev/178958611873.22033.170375096187910352
32@kernel.org/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Affected code | No function body changes. `DEVLINK_CMD_RELOAD`
references the modified `devlink_reload_nl_policy` table and dispatches
to `devlink_nl_reload_doit()`. [Operation
registration](/home/sasha/linux-cve/net/devlink/netlink_gen.c:992) |
| 5.2 Callers | Generic Netlink parses the request attributes before
invoking the operation’s `pre_doit` and `doit` callbacks. A policy
failure returns immediately. [Dispatch](/home/sasha/linux-
cve/net/netlink/genetlink.c:1092) |
| 5.3 Callees | `validate_nla_bitfield32()` checks selector, value, and
their consistency. Once parsing succeeds, `devlink_nl_reload_doit()`
checks the selected limit, driver support, and action/limit combination
before calling `devlink_reload()`. Statistics use
`devlink_reload_stat_put()` to emit the limit as `u8`. [Reload
handler](/home/sasha/linux-cve/net/devlink/dev.c:520) · [Statistics
encoder](/home/sasha/linux-cve/net/devlink/dev.c:58) |
| 5.4 Reachability | iproute2 parses `no_reset`, constructs
`DEVLINK_CMD_RELOAD`, and emits the full UAPI selector. The command
requires `CAP_NET_ADMIN`. Both mlx5 and bnxt implement a firmware live-
patch path for `FW_ACTIVATE` with `NO_RESET`. [Permission
check](/home/sasha/linux-cve/net/netlink/genetlink.c:1182) ·
[mlx5](/home/sasha/linux-
cve/drivers/net/ethernet/mellanox/mlx5/core/devlink.c:228) ·
[bnxt](/home/sasha/linux-
cve/drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c:468) |
| 5.5 Sibling patterns | The flash-overwrite bitfield already uses its
own enum and generated mask. The reload-actions-performed field
correctly uses `reload-action`. The mismatch identified here is on
`reload-limits`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe --exact-match HEAD` returned `v7.3.6`,
commit `1a0388846138e`. Its YAML assigns `reload-action` to `reload-
limits`, and the compiled-source policy still specifies `6`. [Local
YAML](/home/sasha/linux-
cve/Documentation/netlink/specs/devlink.yaml:776) · [Local
policy](/home/sasha/linux-cve/net/devlink/netlink_gen.c:337) |
| 6.2 Application | `git apply --check` passed for both files. I also
applied the unmodified patch to temporary copies of the local files and
regenerated the policy with this checkout’s YNL generator. The output
matched the patched C file byte for byte. |
| 6.3 Equivalent fixes | Path-limited history and direct inspection
found no equivalent correction. The old mask is active in the registered
reload operation. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — devlink is the networking device-
management interface. This failure is confined to a privileged reload
operation with an explicit limit. |
| 7.2 Activity | The latest 20 local `net/devlink/` changes include
active work on reload, regions, parameters, and rate management. The
mask itself still blames to the original generated-policy change. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Administrators using iproute2 to request no-reset
firmware activation on supporting devices. The local mlx5 and bnxt
implementations establish concrete hardware paths. |
| 8.2 Trigger | An authorized request with `action fw_activate limit
no_reset`. The policy rejection is deterministic for iproute2’s encoding
and occurs before hardware state matters. |
| 8.3 Severity | **MEDIUM** — the kernel blocks a documented maintenance
operation that lets an administrator require activation without reset or
link flap. The observed failure is `-EINVAL` during validation. |
| 8.4 Trade-off | **High benefit for affected users, low regression
risk.** The patch restores the documented operation and confines
stricter validation to an undefined selector bit. Passing validation
still leaves firmware and device-specific checks in force. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For** — an established client sends the rejected
encoding, two local drivers implement the operation, the focused test
confirms the failure and correction, and the patch applies cleanly.
**Against** — clients using undefined selector bit 2 can lose previously
accepted behavior, and schema-aware statistics output can change.
**Unresolved** — field prevalence, independent hardware testing, and
separate stable-list discussion. |
| 9.2 Stable rules | **1 PASS** — UAPI agreement, six validator cases,
and byte-identical regeneration. **2 PASS** — a real iproute2 command is
affected. **3 PASS** — a supported no-reset maintenance operation is
blocked, a functional regression of medium severity. **4 PASS** — +15/−2
across one spec and its generated policy. **5 PASS** — the UAPI already
defines the operation and enum. **6 PASS** — clean application to
v7.3.6. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exceptions | No exception is needed. The documentation change
accompanies a verified runtime fix. |
| 9.4 Decision basis | Restoring the established userspace request
warrants the small, independently applicable correction on this
checkout. |

### Verification

- **Phase 1.** Matched the supplied subject against path-limited
  upstream history and read the full commit body and trailers with `git
  show`.
- **Phase 2.** Inspected `git diff`, `--numstat`, both UAPI enums, and
  the generated policy. Confirmed four logical hunks, two files, and one
  changed C initializer.
- **Phase 3.** Ran line-limited `git blame`, inspected the introducing
  commit and its parent, checked ancestry with `git merge-base --is-
  ancestor`, and read path-limited file, author, and policy history.
  This identifies the generated mask’s origin and the removal of the
  handwritten policy.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Read the archived v1 feedback, v2 thread, author response, and series
  cover. Direct web access failed and some archive requests returned
  HTTP 403/503. The retrieved mbox established the review discussion.
  The stable-list results were inconclusive.
- **Phase 5.** Traced registration, permission checking, attribute
  parsing, handler dispatch, statistics encoding, and driver callbacks
  in the checkout. Cross-checked the request construction against
  iproute2’s released source and bundled UAPI header. [iproute2 encoder]
  (https://github.com/iproute2/iproute2/blob/v6.12.0/devlink/devlink.c#L
  2476-L2483) · [iproute2 UAPI header](https://github.com/iproute2/iprou
  te2/blob/v6.12.0/include/uapi/linux/devlink.h#L362-L373)
- **Phase 6.** Confirmed the exact release by Git tag and Makefile,
  checked clean application, regenerated the C file from the patched
  local YAML, and compared it byte for byte. The tracked files were
  unchanged by the investigation.
- **Phase 7.** Checked `MAINTAINERS`, devlink’s Kconfig entry, and the
  latest 20 commits scoped to `net/devlink/`.
- **Phase 8.** Compiled the checkout’s `validate_nla_bitfield32()` in a
  focused harness. For `(selector, value) = (3, 2)`, the result changed
  from `-22` to `0`. `(2, 2)` passed both policies, and `(6, 2)` changed
  from `0` to `-22`, confirming the compatibility trade-off. All six
  assertions passed. End-to-end firmware activation on physical hardware
  was unverified.
- **Phase 9.** Compared the verified operation failure, diff size, test
  results, and local applicability against
  `Documentation/process/stable-kernel-rules.rst`. The decision rests on
  the userspace regression and its tested policy correction.

**YES**

 Documentation/netlink/specs/devlink.yaml | 15 ++++++++++++++-
 net/devlink/netlink_gen.c                |  2 +-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 31667f43b8488..5a01304ef9715 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -174,6 +174,18 @@ definitions:
         value: 1
       -
         name: fw-activate
+  -
+    type: enum
+    name: reload-limit
+    entries:
+      -
+        name: unspec
+        doc: no constraints
+      -
+        name: no-reset
+        doc: >-
+          No reset allowed, no down time allowed, no link flap and no
+          configuration is lost.
   -
     type: enum
     name: param-cmode
@@ -775,7 +787,7 @@ attribute-sets:
       -
         name: reload-limits
         type: bitfield32
-        enum: reload-action
+        enum: reload-limit
         enum-as-flags: true
       -
         name: dev-stats
@@ -793,6 +805,7 @@ attribute-sets:
       -
         name: reload-stats-limit
         type: u8
+        enum: reload-limit
       -
         name: reload-stats-value
         type: u32
diff --git a/net/devlink/netlink_gen.c b/net/devlink/netlink_gen.c
index dec00133178d1..30f01901b5877 100644
--- a/net/devlink/netlink_gen.c
+++ b/net/devlink/netlink_gen.c
@@ -334,7 +334,7 @@ static const struct nla_policy devlink_reload_nl_policy[DEVLINK_ATTR_INDEX + 1]
 	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
 	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
 	[DEVLINK_ATTR_RELOAD_ACTION] = NLA_POLICY_RANGE(NLA_U8, 1, 2),
-	[DEVLINK_ATTR_RELOAD_LIMITS] = NLA_POLICY_BITFIELD32(6),
+	[DEVLINK_ATTR_RELOAD_LIMITS] = NLA_POLICY_BITFIELD32(3),
 	[DEVLINK_ATTR_NETNS_PID] = { .type = NLA_U32, },
 	[DEVLINK_ATTR_NETNS_FD] = { .type = NLA_U32, },
 	[DEVLINK_ATTR_NETNS_ID] = { .type = NLA_U32, },
-- 
2.53.0

