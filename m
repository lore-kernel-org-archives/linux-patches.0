Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875358;
	b=R6NATCaduR4lPjuiI8bKT7VsDTTXsfJmji/LOZZWJU1XhQT+8h1sjs3UT0GGFSPum7x2
	 DxwyLQipdvo0oGirYH2OjjWOQMkFPjzUjMFM+g2rtab/t+h3oWzRMlXCd+GfAkcCE7/5j
	 CwKqcdXcDBLyGWotQb19JuFzyLhuL9Hl54BLa06+jt1+uz4a7bR2rVrqqgIKjOOZw9Ouq
	 M7ccgABfL9saT6+Xsze5p6yjrWdTP2Fjotm3clRykXOvk5WCFunKJv2Kit9JiNDSL8Wxo
	 addK1rsnmcrGqFeXyK9Ub5mm/ytz+zahUxmbIQC9SsS1XaHKPo45VJeWL95aB+WVv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=DmNyZSNta4UKWzKEeHFVfcUbXcVw2G+rBaOrZaElJfs=;
	b=v+GQSuk2i0tRKisPMp8CGDPDfZMz11adfbfCnqvGdFklMXGyGlki1ukuUMg7n3Ab9jc6
	 kQ4xZCgYLLB1F8Ra/iNERI7Bup9BzYnvdBqvjRdlODo0ZSMeOsmzZgxhmE6B3r2uciPJB
	 2/d72ZkI1XM+BK6iW6DnqgEQVQ9yHJV0Af3pp+3LzjcfsKvrw7TE6Bf71ty5iqjOrz6Pf
	 uQswBjVETAAVhkOgd39hu38+IeWfVTaOe1Apsq3VIFPVb2uKlxAF4raFxr6eVJ6toDwI5
	 USXGwVzdon/paAyTWNZG0U8mg9//b+3RG52SMkyLZb1o8PADTGmQPhWTHYWn5JOPNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y13Csni/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2225F61A8113;
	Mon, 21 Dec 2026 17:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y13Csni/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC43E1F000DA;
	Mon, 21 Dec 2026 17:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875358;
	bh=DmNyZSNta4UKWzKEeHFVfcUbXcVw2G+rBaOrZaElJfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y13Csni/nGkM/aMqDrhOYnlhdJS4Tvvx30Yz8BmxE3U9vYt3aGGNIIyvr33CnyvOO
	 bUHBnAOUQspOsraYPXwwpf34mSjdTVQJly8oxTGBYdKmEjd5DgBLuQaUXs1jG6dpqu
	 IMPhakXBlWEsdbmxeUZLCnJNqfLn2oTzRPUFV74zHfJAfQWaZmtLxvGbeKvACHxqvq
	 ouOVuuUhR5nf+REmOBIesd1xfppXcWhxd/71aRftPYyWpOr9vLJxecOXLWrzp5hRK/
	 GkL2EuZpEcnsOriDC0E3QvuCFgqgIssCoH3uz7NUl8SqsD76LGZYWHidXWGz6IpaOD
	 UxtXBDWJ0QKFQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Jiri Pirko <jiri@resnulli.us>,
	Tariq Toukan <tariqt@nvidia.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] netlink: specs: devlink: fix resource-scope type
Date: Mon, 21 Dec 2026 12:08:12 -0500
Message-ID: <20261221171316.1184659-1177-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Asbjørn Sloth Tønnesen <ast@fiberby.net>

[ Upstream commit bef8442f5ffab8b6b846199850247fe5e2d383f0 ]

The correct type for resource-scope is flags, not enum:

- DEVLINK_RESOURCE_SCOPE_DEV is _BITUL(0) aka. 1, not 0.
- DEVLINK_RESOURCE_SCOPE_PORT is _BITUL(1) aka. 2, not 1.

This patch also removes "enum-as-flags", as it is now redundant,
these changes does not change the generated policy.

Before this patch, this generated devlink-user.c function call:
devlink_resource_scope_str(DEVLINK_RESOURCE_SCOPE_DEV) returned "port",
not "dev", as it didn't use ffs() to convert the value.

CC: Jiri Pirko <jiri@resnulli.us>
CC: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Reviewed-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Asbjørn Sloth Tønnesen <ast@fiberby.net>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260925213918.204767-5-ast@fiberby.net
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: "netlink: specs: devlink: fix resource-scope type"
(upstream bef8442f5ffab) for the v7.3.6 tree

### Phase 1: Commit message
- **1.1** Subsystem `netlink: specs: devlink`. The verb is "fix": the
  `resource-scope` definition is declared as `enum` but should be
  `flags`.
- **1.2** Tags:
  - Reviewed-by: Moshe Shemesh, Jakub Kicinski (YNL/netdev maintainer),
    Hangbin Liu.
  - CC: Jiri Pirko, Tariq Toukan.
  - Link: patch.msgid.link/20260925213918.204767-5-ast@fiberby.net.
    Applied by Paolo Abeni.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3** The uapi values are `DEVLINK_RESOURCE_SCOPE_DEV = _BITUL(0) =
  1` and `PORT = _BITUL(1) = 2`. The spec declares them as enum values 0
  and 1. As a result, the generated libynl helper
  `devlink_resource_scope_str(DEVLINK_RESOURCE_SCOPE_DEV)` returns
  "port" instead of "dev". The message says the kernel policy does not
  change.
- **1.4** Nothing hidden: this is an explicit spec/documentation fix
  with a described userspace-visible symptom.

### Phase 2: Diff
- **2.1** One file, `Documentation/netlink/specs/devlink.yaml`, +1/-2:
  `type: enum` becomes `type: flags`, and the now-redundant `enum-as-
  flags: true` on `resource-scope-mask` is removed.
- **2.2** I regenerated code from the local spec and from the patched
  spec with `tools/net/ynl/pyynl/ynl_gen_c.py`:
  - **Kernel source and header:** identical before and after. The
    regenerated output also matches the committed
    `net/devlink/netlink_gen.c`, apart from the include filename, and
    the policy stays `NLA_POLICY_MASK(NLA_U32, 0x3)`.
  - **User header:** identical.
  - **User source:** the only difference is one added line, `value =
    ffs(value) - 1;`, in `devlink_resource_scope_str()`.
- **2.3** Category: logic/type fix in generated userspace code, plus a
  documentation correction. Before the fix, value 1 maps to "port" and
  value 2 runs past the 2-entry strmap and returns NULL.
- **2.4** The fix is obviously correct. Regression risk to the kernel is
  zero because generated kernel code is byte-identical.

### Phase 3: Git history
- **3.1** Blame shows that both the `resource-scope` definition and
  `resource-scope-mask` come from 1bc45341a6ea4 ("devlink: Add resource
  scope filtering to resource dump"), in next-20260410, i.e. v7.1. That
  commit is in this tree.
- **3.2** There is no Fixes: tag. The effective culprit is
  1bc45341a6ea4, which is present here.
- **3.3** This is patch 4/9 of the "netlink: specs: enum alignment
  fixes" series. The other patches touch rt-link, ethtool, nl80211 and
  tc specs and are independent of this one.
- **3.4** The author (Asbjørn Sloth Tønnesen) is a regular YNL spec
  contributor. Jakub, the YNL maintainer, reviewed it.
- **3.5** No prerequisites. `git apply --check` of the upstream patch on
  v7.3.6 succeeds cleanly.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` shows v1 (2026-09-11) and v2 (2026-09-25). The
  applied version is v2, where Moshe asked for the redundant `enum-as-
  flags` to be dropped.
- **4.2** netdev, Jakub, Donald Hunter, Moshe and Paolo were on Cc.
- **4.3** No bug report; the author found it by code inspection.
- **4.4** The series patches are independent spec edits. It was applied
  to net-next on 2026-09-29.
- **4.5** The thread has no stable nominations, objections or NAKs.
  Hangbin Liu replied with a Reviewed-by.

### Phase 5: Code semantics
- **5.1–5.3** The only affected generated function is
  `devlink_resource_scope_str()` in the user-space libynl `devlink-
  user.c`, which is built from the spec under `tools/net/ynl`.
- **5.4** I found no in-tree caller of `devlink_resource_scope_str` in
  `tools/` or the selftests. The Python YNL already decoded the
  attribute correctly, because `ynl.py` honours `enum-as-flags`. Other
  spec consumers (the rendered netlink docs and third-party generators)
  currently see dev=0 / port=1, which is wrong.
- **5.5** Sibling spec problems are fixed in the same series.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The buggy spec lines are present (lines
  161 and 893), and the uapi defines `_BITUL` masks.
- **6.2** Applies cleanly.
- **6.3** No other fix for this is present.

### Phase 7: Subsystem
- Devlink netlink spec, i.e. documentation plus the source for codegen.
  Peripheral. YNL specs are actively developed.

### Phase 8: Impact and risk
- **8.1** Affected: users of the in-tree C libynl devlink helper and
  anyone reading or consuming the devlink spec. Kernel runtime is
  unaffected.
- **8.2** Triggered whenever the helper is called with a scope value. No
  security relevance.
- **8.3** Wrong or NULL string from a helper, and incorrect documented
  values. Severity is LOW.
- **8.4** Benefit is low but real: it corrects the spec and docs for a
  uapi present in this tree. Risk is essentially zero: I verified that
  generated kernel code is identical, and the user-side change is one
  correct line.

### Phase 9: Synthesis
**For backporting:**
- It is a real, verified error in a spec that ships with this tree.
- It is a documentation/spec correction with zero kernel risk.
- It was reviewed by the YNL maintainer and applies cleanly.
- The feature has been present since v7.1.

**Against backporting:**
- Low severity.
- No in-tree caller of the affected helper.
- It went through net-next with no Fixes: tag.

**Stable rules checklist:**
1. Obviously correct and tested: PASS.
2. Fixes a real bug: PASS. The wrong spec type and wrong helper output
   are verified.
3. Important issue: FAIL on severity alone. It is covered by the
   documentation/spec-fix exception.
4. Small and contained: PASS (3 lines, one YAML file).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**Exception category:** documentation fix. The spec documents uapi
values that are wrong for this tree.

The fix corrects how the devlink netlink spec describes a uapi bitmask
that exists in 7.3. It has zero effect on generated kernel code and
fixes the generated userspace string helper. With no risk and a small
real benefit, it fits the documentation-fix exception.

### Verification
- [Phase 1] Parsed the tags: three Reviewed-by (including Jakub
  Kicinski). No Fixes:, Reported-by or stable Cc.
- [Phase 2] Diff is in `devlink.yaml` only, +1/-2.
- [Phase 2] Regenerated kernel source/header and user source/header from
  the local spec and the patched spec. Only diff: `value = ffs(value) -
  1;` in the user `devlink_resource_scope_str()`. Patched kernel output
  matches the committed `net/devlink/netlink_gen.c`, with policy
  `NLA_POLICY_MASK(NLA_U32, 0x3)`.
- [Phase 2] The generated strmap has 2 entries indexed 0 and 1, so
  without `ffs()`, DEV (1) gives "port" and PORT (2) gives NULL.
  Verified from the generated output and `_put_enum_to_str_helper()`.
- [Phase 3] `git blame`: lines from 1bc45341a6ea4, contained in
  next-20260410 (v7.1 cycle) and present in this tree.
- [Phase 3] Upstream commit bef8442f5ffab is in origin/master (`git
  describe --contains`: next-20260929).
- [Phase 4] `b4 dig -a`: v1 on 2026-09-11, v2 0/9 on 2026-09-25; the
  applied version is v2 patch 4/9.
- [Phase 4] Thread mbox: Hangbin Liu Reviewed-by; patchwork bot says
  applied to net-next by Paolo; no stable discussion or NAKs.
- [Phase 5] grep of `tools/net/ynl` and the selftests found no callers
  of `devlink_resource_scope_str` or users of `resource_scope`.
- [Phase 5] `pyynl/lib/ynl.py` lines 801 and 930 honour `enum-as-flags`,
  so Python decoding was already correct.
- [Phase 6] `git describe`: v7.3.6. The uapi header defines
  `DEVLINK_RESOURCE_SCOPE_DEV`/`PORT` as `_BITUL` masks. `git apply
  --check` of the upstream patch succeeds.
- UNVERIFIED: whether any out-of-tree consumer of libynl or the spec
  actually calls this helper or relies on these values.

**YES**

 Documentation/netlink/specs/devlink.yaml | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 584fa11591b15..292ecd8dc648f 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -158,7 +158,7 @@ definitions:
       -
         name: entry
   -
-    type: enum
+    type: flags
     name: resource-scope
     entries:
       -
@@ -903,7 +903,6 @@ attribute-sets:
         name: resource-scope-mask
         type: u32
         enum: resource-scope
-        enum-as-flags: true
         doc: |
           Bitmask selecting which resource classes to include in a
           resource-dump response. Bit 0 (dev) selects device-level
-- 
2.53.0

