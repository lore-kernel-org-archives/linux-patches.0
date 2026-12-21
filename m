Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873689;
	b=s6M3RfPx5g6oscxqWNq2wMjVNukokDTCMw2mOm7T3H/mGFG81hrroJ59gbrPnwrcYvav
	 eiLGAD77znODlsP7KHItsVWkaYoAvDQySLO35+Yd3nPYUi1PHns5bw7yc3enTypyhvNY6
	 cyszusmsKp7hX8tGqXMpJn89FqSk+iRTeKggY18xcscJCSaTaMxB5/AyrMQ4ESf18jiro
	 PBk8RM+hdgBuq/JeUwN/xzj4w+ThqrWaC8qlCVANMM7n4v1i4E36tSECLKD1VgZmS2Hiz
	 MXW4/fRR+Y9ll7o3g8hquEjJpuFfuUIZMY23tI3dBQScE2yKnzYokn625ztv2BTlfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8SxYQWKtH6O3lfFAfoMYgFOnjehWhaGwp+a5GXqpaiE=;
	b=gVYPHw2IYX8e/iqjqzbFAptYEJ/zi+AnHso8hDfEMOMJZJf5UlTqK4QeIs+nhvknYWZS
	 hPfHdUicWPEeW+PymJFwD+5sfmP0u+QPYQY0v+luq1c09G61SQEMtS5aLf1V37j4Y3Elg
	 S//YE5oLPV2QRMtOPNmcIUOvUFypluLZG6k8cig41+thWQ4fwpMB3XOU0z91lKjJrXJAV
	 pJi4piwGFxqLnjzlSzwBqZy320aCT+HyZlQRVzjEX1hVchuxm4Hzb0OJYKa4emNEjeJOx
	 704KR9FBfSS8/w0NY+B2Fc8s4NEZ5jlpnYEmhb36mrm6bhuAI43W1ddTcShLi8IJvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kk5KpF11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAB8606F176;
	Mon, 21 Dec 2026 17:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kk5KpF11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D3C1F000E7;
	Mon, 21 Dec 2026 17:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873689;
	bh=8SxYQWKtH6O3lfFAfoMYgFOnjehWhaGwp+a5GXqpaiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kk5KpF111G9z4oYdF1S7c3QsUhgPVFrU/GguTWuSZl60l/8wYf8Xe10epnsVQl9oe
	 Bv6jdMjBANCPMGB9guN0Miyb38FNkusmvTiEb3PEZwgcxj3Qwi45jSAg1iviu5Wyio
	 Jgnhe3EBlWpDEB42i5ETTX1u+OqLBu2V4s7+uSlbE6qHw93yFfd1lreXQ1BLKo0PQm
	 8ul1ViCiQPY66kw+cfCAcDlZ49O1wyPlgoT0ofgozalB9Pdeq8IQUrhr9i9asQEi00
	 HfitrGhAeFWPDJ7xgQWMfUYOrHbv8a09E9zw/gjfYSMrTJyWi6CCUPTABYHFcLwjQX
	 PYb7NXTbFiiYA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thomas Huth <thuth@redhat.com>,
	Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] crypto: safexcel - Simplify the check for a valid AES key
Date: Mon, 21 Dec 2026 11:53:02 -0500
Message-ID: <20261221171316.1184659-267-sashal@kernel.org>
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

From: Thomas Huth <thuth@redhat.com>

[ Upstream commit 41d39d6f2b1b95c0887345a928b2a53f4f660db6 ]

safexcel_aead_setkey() currently uses aes_expandkey() to check for a valid
AES key, but then does not use the crypto_aes_ctx afterwards anymore,
i.e. this is just a wasteful way of checking the key length, and thus
aes_check_keylen() should be used instead.
This also fixes a potential leak of sensitive data via the stack, since
this function forgot to zeroize crypto_aes_ctx before returning to the
caller.

Suggested-by: Antoine Tenart <atenart@kernel.org>
Signed-off-by: Thomas Huth <thuth@redhat.com>
Acked-by: Antoine Tenart <atenart@kernel.org>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The AEAD setkey path in this tree still expands a full AES key schedule
onto the stack and never clears it. That is a real key leak on hardware
that offloads IPsec, and the replacement check is already present and
equivalent.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [crypto: safexcel] [Simplify] [stop using `aes_expandkey()` in
`safexcel_aead_setkey()` and validate the AES key length with
`aes_check_keylen()`].

**Step 1.2**
Record: Tags present:
- Suggested-by: Antoine Tenart \<atenart@kernel.org\> (safexcel author)
- Signed-off-by: Thomas Huth \<thuth@redhat.com\>
- Acked-by: Antoine Tenart \<atenart@kernel.org\>
- Signed-off-by: Herbert Xu \<herbert@gondor.apana.org.au\> (crypto
  maintainer)

No Fixes:, Reported-by:, Tested-by:, Cc: stable, or Link: tag. That
absence is expected for this review and is not treated as a negative
signal. No syzbot report.

**Step 1.3**
Record: `safexcel_aead_setkey()` calls `aes_expandkey()` only to reject
a bad AES key length, then never reads `struct crypto_aes_ctx`. The
schedule stays on the stack because the function never zeroizes it.
Symptom is leftover AES key material after every successful AES AEAD
`setkey`. No version range and no crash trace are given. Root cause, as
stated by the author: the expand result is unused, and the missing
`memzero_explicit()` leaves the key schedule live on return.

**Step 1.4**
Record: Hidden bug fix: yes. The subject says "simplify", and the body
also describes a stack leak of sensitive key material. The code change
removes the only copy of that material.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/crypto/inside-secure/safexcel_cipher.c`, one function,
`safexcel_aead_setkey()`. About +1/−2 lines. Single-file surgical
change.

**Step 2.2**
Record:
- Drop the stack `struct crypto_aes_ctx aes`.
- `SAFEXCEL_AES` arm: `aes_expandkey(&aes, keys.enckey, keys.enckeylen)`
  becomes `aes_check_keylen(keys.enckeylen)`. The error path (`goto
  badkey` on nonzero) is unchanged.
- Success and `badkey` paths still `memzero_explicit(&keys)`. They never
  cleared `aes`.
- Affected path: AES AEAD `setkey` after `crypto_authenc_extractkeys()`,
  including the RFC3686 CTR case that strips the nonce before the length
  check. Normal path, not only the error path.

**Step 2.3**
Record: Memory-safety / key-erasure bug. `aes_expandkey()`
(`lib/crypto/aes.c`) rejects a bad length via `aes_check_keylen()` and
otherwise writes `key_length` plus both round-key arrays.
`AES_MAX_KEYLENGTH` is `15 * 16`, so `struct crypto_aes_ctx` is 60+60
`u32`s plus `key_length` (484 bytes). The round keys include the raw
key. After the call, this function copies `keys.enckey` into `ctx->key`
and never reads `aes`. Sibling helpers in the same file
(`safexcel_skcipher_aes_setkey`, CTR, XTS, CCM) call
`memzero_explicit(&aes, sizeof(aes))`. This one does not.

**Step 2.4**
Record: Obviously correct and minimal. `aes_check_keylen()` returns
`-EINVAL` or `0` for the same lengths `aes_expandkey()` accepts, so
accept/reject behavior matches. No new API, no locking, no change to the
key stored in the driver context. Regression risk is low: a NULL
`enckey` with a valid length would already fault on the later
`keys.enckey` copy.

## Phase 3: Git history

**Step 3.1**
Record: `git blame -L 403,507` shows the `struct crypto_aes_ctx aes` and
the `aes_expandkey()` call coming from `0e17e3621a28a` (Pascal van
Leeuwen, 2019-07-26, "crypto: inside-secure - add support for
authenc(hmac(sha*),rfc3686(ctr(aes))) suites"). `git merge-base --is-
ancestor 0e17e3621a28a6 HEAD` succeeds. The `memzero_explicit(&keys)`
lines date from the 2018 introduction of the function. The AES context
was never scrubbed.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The introducing commit is in this
tree.

**Step 3.3**
Record: Recent history of this file is feature work (MD5 authenc, AES
library API, error handling), not another fix for this leak. `git log
--grep=aes_check_keylen -- drivers/crypto/inside-secure` is empty. The
change is standalone. It was submitted as patch 8/10 and later 2/11 of a
zeroize series; the next patch switches other functions to
`__cleanup(aes_zeroize_ctx)` and is not required for this one.

**Step 3.4**
Record: Thomas Huth is not the safexcel maintainer. Antoine Tenart
suggested and acked the change. The same author already has
`542299e662947` in this tree ("crypto: inside-secure - Zeroize temporary
arrays on stack with sensitive data"), which scrubs key bytes in
`safexcel_hash.c` for the same reason.

**Step 3.5**
Record: No prerequisite commit. `aes_check_keylen()` is a static inline
in `include/crypto/aes.h`, and this file already includes that header.
`aes_zeroize_ctx` does not exist in this tree and is not used by this
diff. Applies on its own.

## Phase 4: Mailing list

**Step 4.1**
Record: Original submission is `[PATCH v5 08/10] crypto: safexcel -
Simplify the check for a valid AES key`, Message-ID
`20260810093009.608090-9-thuth@redhat.com` (10 Aug 2026):
https://lists.openwall.net/linux-kernel/2026/08/10/674. Antoine replied
the same day with Acked-by and no changes requested:
https://lists.openwall.net/linux-kernel/2026/08/10/1459. The committed
diff matches that submission. It was carried again as patch 2 of `[PATCH
00/11] libcrypto: Provide more __cleanup functions for zeroizing data`
(`20260813134953.979481-1-thuth@redhat.com`). No NAK. No reviewer asked
for Cc: stable.

**Step 4.2**
Record: To: Herbert Xu, David S. Miller, Antoine Tenart. Cc: linux-
crypto, Eric Biggers, linux-kernel. The driver author and the crypto
maintainer both signed off.

**Step 4.3**
Record: No bugzilla, syzbot, or user report. The failure mode is
described only in the patch.

**Step 4.4**
Record: Patch 9/10 ("zeroize crypto_aes_ctx with
`__cleanup(aes_zeroize_ctx)`") is a follow-up for the skcipher/CCM/XTS
paths and depends on a new helper that this tree does not have. This
patch does not depend on it. The cover letter's other patches add
libcrypto helpers and are unrelated.

**Step 4.5**
Record: No stable-list discussion found for this subject.

`b4 dig -c` was not run: the commit object is not in this checkout, so
there is no local hash to pass. The openwall copies match the diff and
the Acked-by in the commit message. lore.kernel.org search returned HTTP
403.

## Phase 5: Code semantics

**Step 5.1**
Record: Only `safexcel_aead_setkey()` is modified.

**Step 5.2**
Record: It is the `.setkey` method of the safexcel authenc AEAD
templates (HMAC-MD5/SHA1/SHA2/SM3 with CBC-AES and RFC3686 CTR-AES, and
the same via `safexcel_aead_setkey` wrappers). Those register at
`SAFEXCEL_CRA_PRIORITY` (300) with `CRYPTO_ALG_KERN_DRIVER_ONLY`. Call
chain: `crypto_aead_setkey()` in `crypto/aead.c` calls
`crypto_aead_alg(tfm)->setkey()`. Kernel callers include IPsec
`esp_init_aead()` / `esp_init_authenc()` in `net/ipv4/esp4.c` and
`net/ipv6/esp6.c`. AF_ALG can bind algorithms that set
`CRYPTO_ALG_KERN_DRIVER_ONLY` (`crypto/af_alg.c` allows that flag). Not
an interrupt handler; it runs in process context when a key is
installed.

**Step 5.3**
Record: Callees on this path: `crypto_authenc_extractkeys()`,
`aes_expandkey()` (today) / `aes_check_keylen()` (after the fix),
`verify_aead_des_key` / `verify_aead_des3_key` for the other ciphers,
`safexcel_hmac_setkey()`, `memzero_explicit()` on `keys`.

**Step 5.4**
Record: Reachable whenever a safexcel AES AEAD tfm is keyed. On a
machine with this driver loaded, priority 300 prefers it over generic
software authenc for IPsec. Unprivileged AF_ALG can hit it only if the
caller is allowed to bind that algorithm; the important case is kernel
IPsec SAs. The leaked material is the SA's AES key schedule, not an
attacker-chosen key.

**Step 5.5**
Record: Every other `aes_expandkey()` in this file is followed by
`memzero_explicit(&aes)`. The AEAD helper is the one that forgot. The
XTS early return before `memzero_explicit` is a separate path and is
what patch 9/10 addresses; `aes_expandkey()` cannot fail the second call
when the first call used the same length, so that path is not why this
patch matters.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). `safexcel_aead_setkey()` still has `struct crypto_aes_ctx
aes` and `aes_expandkey(&aes, keys.enckey, keys.enckeylen)` at lines 410
and 441, and both exits zeroize only `keys`. The bug is in this tree and
has been since 2019.

**Step 6.2**
Record: The pre-change source matches the patch context, including the
surrounding DES/3DES/SM4 arms and the `keys` zeroize.
`aes_check_keylen()` is already in this tree. Expected to apply cleanly,
with at most a line-number fuzz (`@@ -390` in the submission vs. the
function starting at line 372 here).

**Step 6.3**
Record: No earlier version of this fix. `542299e662947` zeroizes
different stack buffers in `safexcel_hash.c`. It does not touch
`safexcel_aead_setkey()`.

## Phase 7: Subsystem

**Step 7.1**
Record: `drivers/crypto/inside-secure`, Inside Secure SafeXcel
EIP-97/EIP-197 (`CRYPTO_DEV_SAFEXCEL`). Criticality: IMPORTANT for
boards that offload IPsec to this engine, peripheral otherwise. The
Kconfig text says it accelerates AES-CBC/HMAC-SHA AEAD.

**Step 7.2**
Record: The file is still actively changed (MD5 authenc landed in this
tree in Feb 2026). The buggy lines themselves are from 2019 and have
been stable since.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Users of SafeXcel AEAD (IPsec authenc on those
SoCs, and anyone who allocates these tfms). Config-specific:
`CONFIG_CRYPTO_DEV_SAFEXCEL`.

**Step 8.2**
Record: Every successful AES `setkey` on those AEADs. That is SA setup,
not a rare error path. A local user can reach it through AF_ALG when
binding is permitted; the sensitive case is the kernel installing an
IPsec key. Not a timing race.

**Step 8.3**
Record: Failure mode is leftover AES key and round keys (484 bytes) on
the kernel stack after `setkey` returns. Round keys are enough to
decrypt. Exposure is through a later stack dump, crash dump, or another
memory disclosure, which is why this code is supposed to use
`memzero_explicit`. Severity: HIGH security bug, not a panic.

**Step 8.4**
Record: Benefit is high for systems that actually use this offload:
IPsec keys stop being left on the stack at every rekey. Risk is very low
(two-line behavioral equivalent, maintainer ack, no new API). Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real missing zeroization of an AES key schedule on the success
path; same class of bug as `542299e662947`, which is already in this
tree; fix is smaller than adding a `memzero_explicit` because the
schedule is unused; `aes_check_keylen()` is exactly the check
`aes_expandkey()` uses; driver author suggested and acked it; crypto
maintainer applied it; code and helper both exist here; no dependency on
the `__cleanup` follow-up.

Against: no user report or CVE; disclosure needs a second channel (dump
or memory read); hardware-specific; submitted inside a cleanup series
whose subject is "simplify".

Unresolved: upstream SHA was not retrieved locally (`b4 dig` needs a
hash this checkout does not have). lore.kernel.org itself returned 403;
the thread was read from the openwall mirror of the same Message-ID.

**Step 9.2**
1. Obviously correct and tested? PASS. Equivalent to the existing length
   check; Acked-by the driver author and applied by Herbert Xu. No
   separate Tested-by.
2. Fixes a real bug that affects users? PASS. Successful AES AEAD
   `setkey` leaves the key schedule on the stack.
3. Important issue? PASS. Key-material leak (HIGH), the case
   `memzero_explicit` exists for. Not a crash or corruption bug.
4. Small and contained? PASS. One function, a couple of lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Bug and `aes_check_keylen()` are both in
   v7.3.6.

**Step 9.3**
Record: Not a device ID, quirk, DT, build, or documentation exception.
It qualifies as a security bug fix.

**Step 9.4**
This should be backported to v7.3.6. `safexcel_aead_setkey()` writes a
full AES key schedule to the stack and returns without clearing it,
while every neighboring helper in the same file does clear it. Replacing
the unused expand with `aes_check_keylen()` removes that copy and keeps
the same accept/reject result. The patch does not need the later
`__cleanup` helper, which is absent here.

Verification:
- [Phase 1] Parsed the supplied message: Suggested-by/Acked-by Antoine
  Tenart, SOB Thomas Huth and Herbert Xu; no Fixes/Reported-by/Cc:
  stable
- [Phase 2] Read `safexcel_aead_setkey()` (lines 403–507): `aes` is only
  passed to `aes_expandkey()`; exits zeroize `keys` only
- [Phase 2] Read `aes_expandkey()` (`lib/crypto/aes.c` 327–335): sole
  failure is `aes_check_keylen()`; otherwise it fills
  `key_enc`/`key_dec`
- [Phase 2] Read `aes_check_keylen()` (`include/crypto/aes.h` 131–143):
  `-EINVAL` unless length is 16, 24, or 32
- [Phase 2] `AES_MAX_KEYLENGTH` is `15 * 16`; context is two 60-word
  arrays plus `key_length`
- [Phase 2] Other `aes_expandkey()` sites at lines 381, 1373, 2556,
  2573, 2762 are paired with `memzero_explicit(&aes)`
- [Phase 3] `git blame`: leak introduced by `0e17e3621a28a`
  (2019-07-26); ancestor of HEAD
- [Phase 3] `git log --oneline -30 -- drivers/crypto/inside-
  secure/safexcel_cipher.c`: fix not present
- [Phase 3] `542299e662947` is a different zeroize fix in
  `safexcel_hash.c`, already in this tree
- [Phase 3] `git grep aes_zeroize_ctx`: no matches; this patch does not
  need it
- [Phase 4] Openwall v5 08/10 matches the diff; Antoine Acked-by with no
  changes
- [Phase 4] Cover `20260813134953.979481-1` lists this patch beside an
  independent `__cleanup` patch
- [Phase 4] Stable-list search: no discussion found
- [Phase 4] UNVERIFIED: `b4 dig` not run (no local commit object);
  lore.kernel.org fetch returned 403
- [Phase 5] `.setkey = safexcel_aead_setkey` on the authenc templates;
  `crypto_aead_setkey()` calls `alg->setkey`
- [Phase 5] IPsec `esp_init_aead()` in `net/ipv4/esp4.c` calls
  `crypto_aead_setkey()`; priority is 300
- [Phase 6] `git describe HEAD` = `v7.3.6`; buggy `aes_expandkey()`
  still at line 441; `#include <crypto/aes.h>` at line 13
- [Phase 8] Failure mode: AES key schedule left on the kernel stack
  after successful `setkey`, severity HIGH

**YES**

 drivers/crypto/inside-secure/safexcel_cipher.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/crypto/inside-secure/safexcel_cipher.c b/drivers/crypto/inside-secure/safexcel_cipher.c
index a8349b684693e..f07d043c67d45 100644
--- a/drivers/crypto/inside-secure/safexcel_cipher.c
+++ b/drivers/crypto/inside-secure/safexcel_cipher.c
@@ -407,7 +407,6 @@ static int safexcel_aead_setkey(struct crypto_aead *ctfm, const u8 *key,
 	struct safexcel_cipher_ctx *ctx = crypto_tfm_ctx(tfm);
 	struct safexcel_crypto_priv *priv = ctx->base.priv;
 	struct crypto_authenc_keys keys;
-	struct crypto_aes_ctx aes;
 	int err = -EINVAL, i;
 	const char *alg;
 
@@ -438,7 +437,7 @@ static int safexcel_aead_setkey(struct crypto_aead *ctfm, const u8 *key,
 			goto badkey;
 		break;
 	case SAFEXCEL_AES:
-		err = aes_expandkey(&aes, keys.enckey, keys.enckeylen);
+		err = aes_check_keylen(keys.enckeylen);
 		if (unlikely(err))
 			goto badkey;
 		break;
-- 
2.53.0

