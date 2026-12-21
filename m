Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874319;
	b=nHq7hbrBDYdnYPn3/t89a96VRoJqGrGhWZn/XlBknXpaHeLX7ix7XHYezGLumxRY/uQZ
	 EBrc2hA1VOUZu6ycPqwQuQVSnjZ1DT88mI/j58xPf3CSNA7MAiCyh1Tj3W8Ua9sz1hur3
	 OWWEFFaSKn2NXpa4nWeYjgkqZWnmaUtLnrXGn12VGelR9wQnfHpvYd0iGvpsxtiEIbOTI
	 93EenKCaB3iv18jG355JNzvbkLs6ErmXqxfdSCj3dXC7as3+fX+zE1cuYGA6THrvjvnFH
	 LCfU5O8WG89XXzH4Bp5TIG1WYVptEEqDOef/k0pjAoKUmkzYGHL+wFbHv7XIaOZqXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=kyXN2gEngvGhTqOlrqXARpkArwzOs0SMgcy6Sv9wgOc=;
	b=5nArWEPxNHy3318I/LWmMbnP196MMMGnN1MOMOHyiWTqEMq96Vc01lYxBCkRgsdB48Sw
	 rRahXOCSdS6v6N1GFaCrpj1atEDLb2evES8kNqf8/pBv2gxLK2FmY4WOM7MZa0hYyx5YR
	 SrgleLUcdZFr20eBeGKq3cSbTK6Bsi1LM2tZ5AG2TSjrd1/zRtQm+pGXaZ57dKTFyLddH
	 FJXl3evtUP5ygE2H87cB3rkP1cJHhC2dC4BTIf+FVGvJSiDL3UUryMs2UfUoKRGXE0b4m
	 md7HXs9gv7jB8pnIo6WY1yor1ad/EwyHzklr1cWuZ3W4XCqWbg06/F646TsUK2UlX0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2DZgBeT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250EC606E125;
	Mon, 21 Dec 2026 17:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2DZgBeT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E451F000DA;
	Mon, 21 Dec 2026 17:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874318;
	bh=kyXN2gEngvGhTqOlrqXARpkArwzOs0SMgcy6Sv9wgOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2DZgBeT2C8I20ZzaMrUhhRa5RUCNSgyzX6LFq6095RLX3Lua7fAx1wpBBV1sWrRD
	 AFU2YUL81YV14b+jLX0abaZKzaTiTRVDQrgcvOAXK8WtKwZ0zE+W0ZV41oQ4+BrdWH
	 nOIFQ+xMImla0YJImZF1pfe4RZDpCdNOOfu6llb0ZL1ZVnQFhHthHCWdQnlIrJLSz3
	 idsZTPVLBjJOY3VPtmJA0HbkKUsEMjrsOYmNV8M8wImEAlmbTWa7Uoor5hpS6hTAVV
	 G1vbqy0vTO45bz+iIRA/7cdev+7BE+nHrAK6jLuNUO271vx3Aq7B3zLftmeKvYAouM
	 To54OX2n/Y4dA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Justin M. Forbes" <jforbes@fedoraproject.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] crypto: algif_hash - Allow hmac(sha512) for unpriviledged users
Date: Mon, 21 Dec 2026 11:58:33 -0500
Message-ID: <20261221171316.1184659-598-sashal@kernel.org>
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

From: "Justin M. Forbes" <jforbes@fedoraproject.org>

[ Upstream commit 80fb9a85807177d3ca64746d59a68b1c6e8f20a6 ]

By default users cannot run sha512hmac with the current set up. This
is problematic because our kernel builds call this for FIPS compliance.
Rather than have anyone turn off af_alg_restrict all together, let's
allow a common use case.

Signed-off-by: Justin M. Forbes <jforbes@fedoraproject.org>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `80fb9a858071` to the checked-out Linux 7.3.6 tree.** Its
default AF_ALG policy makes an unprivileged `bind()` for `hmac(sha512)`
fail with `ENOENT`. Fedora’s kernel RPM build uses `sha512hmac` to
generate HMAC files for the kernel and unified kernel images. The one-
line change restores that operation while allowing build hosts to keep
`af_alg_restrict=1`. In 96 before-and-after policy test cases, that
single permission decision was the only result that changed. [Local
allowlist](/home/sasha/linux-cve/crypto/algif_hash.c:26) · [Fedora build
report](https://lore.kernel.org/linux-
crypto/asE128W4CxHDCFiB@fedora64.linuxtx.org/) · [RPM
spec](https://gitlab.com/cki-project/kernel-ark/-/blob/os-
build/redhat/kernel.spec.template#L2485)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `crypto: algif_hash`. Verb `Allow`. The stated
intent is to permit unprivileged use of the existing HMAC-SHA512
algorithm. |
| 1.2 Tags | `Signed-off-by: Justin M. Forbes
<jforbes@fedoraproject.org>` and `Signed-off-by: Herbert Xu
<herbert@gondor.apana.org.au>` are the complete trailer list. There is
no formal test or review trailer. |
| 1.3 Body | Forbes reports that `sha512hmac` fails for ordinary users
under the default policy and that his kernel builds invoke it for FIPS-
related packaging. The message gives no kernel version, stack trace, or
errno. The local code establishes the errno, and the mailing-list
discussion identifies the packaging step. |
| 1.4 Hidden fix | The word “Allow” describes a compatibility fix. The
original restriction commit added a capability requirement to an
operation that userspace could previously request. The existing table
comment even names `sha512hmac` as a consumer. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `crypto/algif_hash.c`, with one insertion
and one deletion in `hash_allowlist[]`. No function changes. |
| 2.2 Before and after | Before, the entry’s zero flags require the
caller to pass `af_alg_capable()` at restriction level 1. After,
`AF_ALG_UNPRIVILEGED` satisfies the check for the exact name
`hmac(sha512)`. `hash_bind()` can then proceed to normal algorithm
allocation. |
| 2.3 Mechanism | An access-policy mismatch causes a deterministic
failure on the normal socket bind path. `af_alg_check_restriction()`
deliberately returns `-ENOENT` for a disallowed algorithm. |
| 2.4 Quality and risk | The patch uses the flag already used for `sha1`
in the same table. The security trade-off is specific: an unprivileged
process gains access to this keyed hash through AF_ALG at level 1. Level
0 already permits it, and level 2 still rejects AF_ALG socket creation.
|

[Restriction check](/home/sasha/linux-cve/crypto/af_alg.c:138) · [Hash
bind callback](/home/sasha/linux-cve/crypto/algif_hash.c:401) · [Socket
creation check](/home/sasha/linux-cve/crypto/af_alg.c:565)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame attributes the current initializer
to `185c67edbb7cb`, which converted a privilege boolean to flags. The
behavior originated in `2f204fe718f5b`, which added the default
restriction and marked `hmac(sha512)` privileged-only. Ancestry checks
place both changes in v7.3-rc1 and the checked-out release. The first
mainline release with the restriction was v7.3. |
| 3.2 `Fixes` | No `Fixes:` trailer. I checked the introducing commit
directly. Its diff adds both the privileged-only entry and the
restriction check in `hash_bind()`. |
| 3.3 File history | The restriction and flag conversion are the two
most recent changes to `crypto/algif_hash.c` in this tree. A related
core change, `68554337b4aa6`, stops scanning after an exact match. It
retains the same privilege decision. |
| 3.4 Author | The path-limited history also shows Forbes’s earlier
`e56e189855966` crypto configuration change. `MAINTAINERS` lists Herbert
Xu and David S. Miller for the Crypto API. Xu signed this commit as
maintainer. |
| 3.5 Prerequisites | Both the allowlist and `AF_ALG_UNPRIVILEGED` exist
in 7.3.6. The candidate references no prerequisite patch, and its diff
applies standalone. |

### Phase 4 — Mailing lists and external evidence

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the exact patch ID and
found one revision, v1. Eric Biggers initially asked why the privileged
dracut FIPS hook needed this change. After Forbes identified the
unprivileged RPM build, Biggers accepted the code, requested a clearer
commit message, and encouraged removing the packaging dependency on
AF_ALG in the longer term. Xu applied the patch. [Original
submission](https://lore.kernel.org/linux-
crypto/20261003160302.3000325-1-jforbes@fedoraproject.org/) · [Biggers’s
review](https://lore.kernel.org/linux-
crypto/20261003173744.GA158720@quark/) |
| 4.2 Recipients | `b4 dig -w` identified Forbes, Xu, Miller, `linux-
crypto`, and `linux-kernel`. Both listed Crypto API maintainers were
included. Biggers participated in the discussion. |
| 4.3 Bug report | Forbes reported that ordinary users on Fedora 45
could no longer build the kernel RPM from its spec with the restriction
enabled. The spec independently confirms `sha512hmac` invocations for
the kernel image and a UKI. The number of affected users is unknown.
[Forbes’s report](https://lore.kernel.org/linux-
crypto/asE128W4CxHDCFiB@fedora64.linuxtx.org/) · [Kernel image
step](https://gitlab.com/cki-project/kernel-ark/-/blob/os-
build/redhat/kernel.spec.template#L2487) · [UKI
step](https://gitlab.com/cki-project/kernel-ark/-/blob/os-
build/redhat/kernel.spec.template#L2878) |
| 4.4 Series | `b4 dig -a`, the six-message original thread, and the
author/subject archive search identify a standalone patch. No companion
change or later revision surfaced. |
| 4.5 Stable discussion | On October 29, Biggers explicitly requested
this commit for 7.3.y because of the Fedora kernel RPM build regression.
The retrieved stable thread contained that request and no objection.
[Stable-list request](https://lore.kernel.org/stable/20261029230724.GB12
54086@google.com/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The changed object is `hash_allowlist[]`. Its direct
consumer is `hash_bind()`. |
| 5.2 Callers | The registered `"hash"` AF_ALG type sets `.bind =
hash_bind`. `alg_bind()` selects the type and calls `type->bind()` with
the requested algorithm name. |
| 5.3 Callees | `hash_bind()` first calls `af_alg_check_restriction()`.
It propagates an error on denial and calls `crypto_alloc_ahash()` on
permission. The restriction helper compares the full name using
`strcmp()`. |
| 5.4 Reachability | The userspace path is `bind()` → `__sys_bind()` →
`__sys_bind_socket()` → `alg_bind()` → `hash_bind()` →
`af_alg_check_restriction()`. The build user encounters the denial
before the hash is allocated. |
| 5.5 Similar patterns | The same hash table already grants unprivileged
access to `sha1`. The skcipher table uses the same flag for specific
algorithms used by `cryptsetup`. Plain `sha512` and the sibling HMAC
entries retain their own separate permissions. |

[Generic socket dispatch](/home/sasha/linux-cve/net/socket.c:1937) ·
[AF_ALG dispatch](/home/sasha/linux-cve/crypto/af_alg.c:240) · [Hash
type registration](/home/sasha/linux-cve/crypto/algif_hash.c:468) ·
[Sibling allowlist](/home/sasha/linux-cve/crypto/algif_skcipher.c:39)

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Line 26 contains the unflagged entry. The checkout’s
`.config` disables `CONFIG_CRYPTO_USER_API_HASH`, so a kernel built with
that particular config does not expose the path. The source regression
affects supported builds of this tree that enable the hash interface. |
| 6.2 Application | The local `crypto/algif_hash.c` blob and the
candidate’s parent blob are identical (`6e8b5fb82a7f1`). `git apply
--check --verbose` passed against the checkout. No backport adjustment
is needed. |
| 6.3 Equivalent fix | The current table, the restriction helper, and
their path-limited history show that an unprivileged caller is still
denied. The related lookup change did not grant this permission. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **IMPORTANT**, scoped to the optional AF_ALG userspace
hash interface. The tree documents AF_ALG as deprecated and retained for
backward compatibility. This fix serves that stated purpose. |
| 7.2 Activity | The last 20 local `crypto/` commits include several
November fixes. The narrower `algif_hash.c` history shows that the
relevant policy dates to the v7.3 development cycle. |

[AF_ALG documentation](/home/sasha/linux-
cve/Documentation/crypto/userspace-if.rst:14) · [Hash interface
configuration](/home/sasha/linux-cve/crypto/Kconfig:1248)

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Unprivileged callers on build hosts that enable
AF_ALG hashing and provide HMAC-SHA512. Fedora kernel RPM builders are a
documented affected population. |
| 8.2 Trigger | At the default `af_alg_restrict=1`, an exact-name HMAC-
SHA512 bind by a caller lacking the relevant initial-user-namespace
capability fails on each attempt. No timing condition is involved. |
| 8.3 Severity | **MEDIUM** overall, with a blocking effect on the
affected build. The kernel returns `ENOENT` and the reported RPM
packaging operation cannot complete. |
| 8.4 Balance | **High benefit for affected builders, low implementation
risk.** The fix restores the build without requiring a host-wide
relaxation to level 0. The residual risk is the deliberately enlarged
unprivileged AF_ALG surface for one algorithm. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting rests on a documented build
failure, a verified denial in this tree, an exact one-line remedy, and a
clean application. The consideration against it is the deliberate
expansion of a deprecated interface’s unprivileged surface. Testing
covered the policy decision. A booted patched 7.3.6 kernel and a
complete Fedora RPM build remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | A compiled test of the actual
restriction helper and both hash tables found exactly the intended
permission change. |
| Fixes a real user bug | PASS | Forbes reported the build failure, and
the RPM spec confirms the affected invocations. |
| Important issue | PASS | The regression blocks an established
distribution build under the kernel’s default policy. |
| Small and contained | PASS | One table entry, one insertion and one
deletion. |
| No new feature or API | PASS | Restores access to an existing named
algorithm through an existing socket API. |
| Applies to the local tree | PASS | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** The relevant exception is a build fix for distribution
kernel packaging. The failing step generates the image HMAC during RPM
construction.

**9.4 Record:** The narrow permission change is justified for this tree
by the build regression and the ability to retain the rest of the
default restriction policy.

### Verification

- **Phase 1.** Matched the subject in path-limited upstream history.
  `git show` confirmed the author, committer, full message, and two
  trailers.
- **Phase 2.** `git show --numstat --patch` confirmed the one-entry
  diff. Reading the flag definition, capability check, and socket
  creation path established the behavior at restriction levels 0, 1, and
  2.
- **Phase 3.** Ran line-range `git blame`, inspected the introducing and
  flag-conversion diffs, checked release ancestry with `git merge-base
  --is-ancestor`, and searched file, function, and author history with
  path limits. `MAINTAINERS` confirmed the maintainer roles.
- **Phase 4.** Ran `b4 dig` by commit, with `-a`, `-w`, and `-m`. Read
  all six original messages, the Fedora RPM spec, and the separate
  stable-list request. The web viewer and some broad archive queries
  failed. Direct archive retrieval and an exact-subject stable-list
  search recovered the primary sources.
- **Phase 5.** Semcode was unavailable. `git grep` and source inspection
  traced the bind syscall through both callback tables, checked the
  error propagation and exact-name comparison, and identified sibling
  flag users and the existing HMAC-SHA512 provider.
- **Phase 6.** Checked `git describe HEAD`, the Makefile version,
  `.config`, source blob IDs, recent file history, and clean patch
  application. The affected source files had no working-tree changes.
- **Phase 7.** Read the Crypto API maintainer entry, AF_ALG
  documentation, Kconfig, and the last 20 local `crypto/` commits.
- **Phase 8.** Compiled the checkout’s restriction helper with the local
  and candidate tables, supplying controlled sysctl and capability
  values. The first harness compile treated the kernel table’s
  intentional omitted-field initializers as errors. After adjusting that
  harness warning, all 96 cases per table passed: 14 listed names plus
  two unlisted names, three levels, and two capability outcomes. Only
  unprivileged `hmac(sha512)` at level 1 changed, from `-ENOENT` to `0`.
- **Phase 9.** Checked the evidence against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7). The policy test covers authorization; end-to-end RPM
  completion and the affected-user count remain unverified.

**YES**

 crypto/algif_hash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/algif_hash.c b/crypto/algif_hash.c
index 6e8b5fb82a7f1..0d3ec5760de60 100644
--- a/crypto/algif_hash.c
+++ b/crypto/algif_hash.c
@@ -23,7 +23,7 @@ static const struct af_alg_allowlist_entry hash_allowlist[] = {
 	{ "hmac(sha224)" }, /* iwd */
 	{ "hmac(sha256)" }, /* iwd */
 	{ "hmac(sha384)" }, /* iwd */
-	{ "hmac(sha512)" }, /* iwd, sha512hmac */
+	{ "hmac(sha512)", AF_ALG_UNPRIVILEGED }, /* iwd, sha512hmac */
 	{ "md4" }, /* iwd */
 	{ "md5" }, /* iwd */
 	{ "sha1", AF_ALG_UNPRIVILEGED }, /* iwd, iproute2 < 7.0 */
-- 
2.53.0

