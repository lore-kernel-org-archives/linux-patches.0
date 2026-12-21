Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874040;
	b=ahXERWeS0xs5lHuAf/ioac6yBCTDQzjcRmdpVJ6Ag1OsyMMC9TFwEql3PKDaq2GTpfyj
	 3rcZqz/n5wSL4S1RIU8x3ftdentjAv7DuTksY+BTuefWEeYWIVfbk/mywklB1tcqKKNvo
	 16A+eZAOOFXHPE9E6JYTzDQ1+Qq9FnJyslNNREy0MrRViVuiTBLGNmiWPFMLGJQ4F5oAn
	 RJYhk/VCcOsnfx3sj8UvuDYwshkUA5+t4D0IdhdpQhyEsZA27C+sR1buqVk+lv0zaljHn
	 sfzPL6i1yF8OOmIW+VRHI9p751g5WRmsI1bYjZViDN3kSvGLXt2UBDVNE4oSjz75FrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DsDMmtNvKlT/azeMhwWDdcLemDoU6bfUM4+s4O+hBvo=;
	b=Vdf5aJdi1AuGyDyy8F1HQ/zzQphDZHQcschdm2XVcHOR24L9etEiorAwabctuZ6zSIiO
	 eHyX7Az1/WsptNI+rQAXTRgu14LWY2G4EQZPIBMe+JYyv+rEHqVJZPX/LcPM38xbXsR6W
	 1zTdZK1yU2+fmBic50kUMvGhrQNQvB+uhdNAYHcYU1c+kSeiJYheEnWZj20XfmswS03Tx
	 tbI+sVt+uHYuH1OhctszpQL+pI0eIZW4zbt3tOp0KFRcxpv2oUGEQRYPvJSWU32K18FpC
	 brVULseJb504IRqTUdSO9JANujrc2Fl2vOnqSfo22C61zPjbcC2RdRRkjDMvJkNqXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSFWDsT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152C360DAA20;
	Mon, 21 Dec 2026 17:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSFWDsT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B09A1F000DD;
	Mon, 21 Dec 2026 17:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874039;
	bh=DsDMmtNvKlT/azeMhwWDdcLemDoU6bfUM4+s4O+hBvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GSFWDsT8CxqxmpXzvgNSmtrsL+45QZZvsnu0cGiUtOq/P9Xdv0+6c7R+j7tmcGXjh
	 MaZU3QWNZtKurzE9lOU4CIJNkTyOyo12gowoeXIxv62Pblt6w45mOJYfkAGvh//Ftj
	 9oq0HHXM1EPRZXPWNDbcJMcUvDk7106Y4tJHxFFpcKc6MnNikxAo5NEyVMlGD9toMj
	 EfpjxuGULkFyKy0MQ7V17bRUqzTzvXPmH6W8soQapS/KA1HKX/UJVMAvd2gvOThUlz
	 A37uWvfBLLfpKviNaRF4zvuBk9KQL+sBLgfrxqbB21vkmpdk6O6WEjiriCHDmNsiHe
	 JgLt/xwi+avrA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "David C.C.M. Gall" <david.ccm.gall@googlemail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	bbrezillon@kernel.org,
	arno@natisbad.org,
	schalla@marvell.com,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] crypto: octeontx - use crypto_memneq() to check HMAC
Date: Mon, 21 Dec 2026 11:56:01 -0500
Message-ID: <20261221171316.1184659-446-sashal@kernel.org>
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

From: "David C.C.M. Gall" <david.ccm.gall@googlemail.com>

[ Upstream commit caad4d7cbca42f075be867490cfad8d204f40710 ]

validate_hmac_cipher_null() compares the computed and received HMAC
with memcmp(), which short-circuits on the first differing byte and
leaks tag-match length via timing. Use crypto_memneq() instead.

Because for cipher_null the validated payload is un-encrypted, this
valid prefix leak allows for authenticated message forgery.

Assisted-by: gregkh_clanker_t1000
Signed-off-by: David C.C.M. Gall <david.ccm.gall@googlemail.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The OcteonTX CPT driver verifies HMAC tags for null-cipher AEAD with
`memcmp()`. That comparison stops at the first mismatched byte and leaks
how much of the tag matched. On this tree the bug is present, the
constant-time helper already exists, and the replacement applies
unchanged.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [crypto: octeontx] [use] [constant-time HMAC
compare in `validate_hmac_cipher_null()`]. The verb is not “fix”, but
the body describes a timing leak that allows forgery.

**Step 1.2:** Record: Tags present:
- `Assisted-by: gregkh_clanker_t1000`
- `Signed-off-by: David C.C.M. Gall <david.ccm.gall@googlemail.com>`
- `Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>`

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
`Link:`, or `Cc: stable`. Absence of those tags is expected for this
review. Herbert Xu’s sign-off matches his later “Patch applied” mail
(Phase 4).

**Step 1.3:** Record: `validate_hmac_cipher_null()` compares the
computed and received HMAC with `memcmp()`, which returns on the first
differing byte and leaks the matching prefix length through timing. For
`ecb(cipher_null)` the payload is not encrypted, so a recovered tag is
an authenticated forgery. No stack trace, reproducer, or version range
is given.

**Step 1.4:** Record: This is a security fix written as a helper
substitution. The failure mode is a timing oracle on an authentication
tag, which is the same class as earlier `memcmp()` to `crypto_memneq()`
conversions in the crypto subsystem.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/crypto/marvell/octeontx/otx_cptvf_algs.c`, about +4/−3.
Functions touched: `validate_hmac_cipher_null()` plus a new include.
Scope: single-file surgical change.

**Step 2.2:** Record:
- Include hunk: adds `#include <crypto/utils.h>`, which declares
  `crypto_memneq()`.
- Compare hunk: `memcmp(calc, recv, authsize) != 0` becomes
  `crypto_memneq(calc, recv, authsize)`. Both treat inequality as
  failure and return `-EBADMSG`; equality still returns 0.
  `crypto_memneq()` returns 0 when the buffers match and 1 otherwise
  (`include/crypto/utils.h`).

**Step 2.3:** Record: [logic / side-channel] The bug is a variable-time
tag compare. `memcmp()` stops early; `__crypto_memneq()` xors the whole
range and hides the accumulator from the optimizer
(`lib/crypto/memneq.c`). The length stays `crypto_aead_authsize(tfm)`.

**Step 2.4:** Record: The result is the same for equal and unequal tags.
The helper does not sleep or allocate, so it is safe in the completion
worker. No API, lock, or data-structure change. Regression risk is low.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` attributes the `memcmp()` and
`validate_hmac_cipher_null()` to `10b4f09491bfe` (“crypto: marvell - add
the Virtual Function driver for CPT”, committed 2020-03-20).
`aead_request_ctx_dma()` on that path comes from `0a55f4e38556f` (2022).
The buggy compare has been in the driver since it was added.

**Step 3.2:** Record: No `Fixes:` tag. The introducing commit is an
ancestor of `HEAD`.

**Step 3.3:** Record: Recent history of this file is unrelated (setkey,
sort helper, CFB removal, request-complete helpers, DMA alignment).
Nothing in `git log --grep='use crypto_memneq' --
drivers/crypto/marvell` touches this driver. Standalone patch, not
“patch X/Y”.

**Step 3.4:** Record: Herbert Xu is the crypto maintainer and applied
the patch. The author also has three already-merged tag-compare fixes in
this tree: `7064af16d2b41` (sa2ul), `353b3a85136f2` and `ff2ac77a034e0`
(keembay), all `memcmp()` to `crypto_memneq()`. Older precedent in this
tree: `79960943fdc11` (talitos ESP ICV) and `cb8affb55c7e6` (nx
GCM/CCM), both `Cc: stable`.

**Step 3.5:** Record: No prerequisite commit. `crypto_memneq()` has been
in-tree since `6bf37e5aa90f1` and lives in `lib/crypto/memneq.c` behind
`CONFIG_CRYPTO_LIB_UTILS`, which `CRYPTO` selects. This driver selects
`CRYPTO_AEAD` under `CRYPTO`. The patch can apply on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: Submitted Sat 15 Aug 2026, Message-ID
`<aoCdOiyhQZZsFm5S@david.gall>`, https://lists.openwall.net/linux-
kernel/2026/08/15/572. Herbert Xu replied Fri 4 Sep 2026,
https://lists.openwall.net/linux-kernel/2026/09/04/1050, with “Patch
applied. Thanks.” One revision. No NAK and no review changes. `b4 dig`
was not used because this checkout has no commit object for the patch.

**Step 4.2:** Record: To: Srujana Challa, Bharat Bhushan, Herbert Xu,
David Miller, linux-crypto, linux-kernel. Cc: gregkh. The crypto
maintainer applied it; the CPT authors were on the submission.

**Step 4.3:** Record: No bugzilla, syzbot, or `Reported-by` report. The
issue is the tag comparison itself.

**Step 4.4:** Record: A sibling patch the same day, “crypto: octeontx2 -
use crypto_memneq() to check HMAC for cipher_null authenc”
(https://lists.openwall.net/linux-kernel/2026/08/15/570), fixes the same
pattern in `otx2_cptvf_algs.c`. It is a separate change. This commit
does not depend on it. `otx2` in this tree still uses `memcmp()` at line
93.

**Step 4.5:** Record: No stable-list discussion of this patch turned up.
The submission does not carry `Cc: stable`. That is not evidence against
backporting.

Linux 7.3 was tagged 2026-10-18 and 7.3.6 on 2026-11-23. The file blob
in this tree is `096be42e9d0319dece578676bd23cd8d5f8af531`, the same
preimage as the patch index, and the source still calls `memcmp()`. The
fix landed in the crypto tree after the 7.3 window and is not in this
checkout.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Modified function: `validate_hmac_cipher_null()`.

**Step 5.2:** Record: Sole caller is `otx_cpt_aead_callback()`, and only
when `req_type == OTX_CPT_AEAD_ENC_DEC_NULL_REQ` and `is_enc` is false.
That callback is `req_info->callback` from `cpt_aead_enc_dec()`.
Completion runs from `process_pending_queue()` in `otx_cptvf_reqmgr.c`,
invoked by `otx_cpt_post_process()` from `vq_work_handler()` in
`otx_cptvf_main.c`.

Decrypt entry points are the four null-cipher AEAD algorithms, all with
`.decrypt = otx_cpt_aead_null_decrypt` and `cra_priority = 4001`:
- `authenc(hmac(sha1),ecb(cipher_null))`
- `authenc(hmac(sha256),ecb(cipher_null))`
- `authenc(hmac(sha384),ecb(cipher_null))`
- `authenc(hmac(sha512),ecb(cipher_null))`

AES-CBC authenc and GCM do not use this compare; the comment in the
callback says the manual check is only for the null cipher.

**Step 5.3:** Record: The function reads the AEAD request, auth size,
and the two HMAC buffers (`hmac_calc` / `hmac_recv` in
`otx_cptvf_algs.h`). It returns 0 or `-EBADMSG`. No allocation and no
locking.

**Step 5.4:** Record: Reachable when this driver is registered and a
decrypt is issued on those algorithms. `net/xfrm/xfrm_algo.c` lists
`ecb(cipher_null)` as `SADB_EALG_NULL`, so IPsec ESP-NULL plus HMAC is
the network-facing user. Priority 4001 prefers this driver over generic
`authenc`, which already compares with `crypto_memneq()` in
`crypto/authenc.c`. A local AF_ALG user of the same algorithm also hits
the compare, but they set the key themselves; forgery matters when the
verifier holds a key the attacker does not, which is the IPsec case.

**Step 5.5:** Record: The same `memcmp()` remains in
`drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c` and in
`drivers/crypto/ccree/cc_aead.c`. Generic AEAD paths (`authenc`, `gcm`,
`ccm`, `authencesn`) already use `crypto_memneq()`. Allowed auth sizes
here are full or truncated SHA digests (12, 16, 20, 24, 32, 48, 64).
Size 16 uses `__crypto_memneq_16()`; every other size uses the generic
constant-time loop.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The vulnerable `memcmp()` is at
`otx_cptvf_algs.c:108-110`. The bug dates from the driver addition in
March 2020, which is an ancestor of this tree.

**Step 6.2:** Record: Clean apply. The checked-in file hash matches the
patch’s preimage blob. Context lines around the include and the compare
match the diff. `include/crypto/utils.h` and `__crypto_memneq()` are
already present.

**Step 6.3:** Record: No earlier fix of this compare in this file.
OcteonTX2 is still unfixed; that is a different driver and a different
patch.

## Phase 7: Subsystem

**Step 7.1:** Record: [crypto driver, Marvell OcteonTX CPT VF]
[IMPORTANT for systems that offload IPsec to this device; PERIPHERAL
relative to all kernel users]. `CRYPTO_DEV_OCTEONTX_CPT` depends on
`ARCH_THUNDER || COMPILE_TEST`, `PCI_MSI`, and 64-bit.

**Step 7.2:** Record: The file has a modest history of real fixes since
2020 (NULL deref, double free, setkey). The compare itself has not
changed since the driver was introduced.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific. Users of
OcteonTX CPT VF with `authenc(hmac(sha*),ecb(cipher_null))`. On those
machines the priority-4001 registration replaces the constant-time
software implementation.

**Step 8.2:** Record: Trigger is a decrypt of a null-cipher AEAD. A
network attacker who can submit ESP-NULL packets and observe completion
latency can try to recover the tag one byte at a time. The compare runs
after hardware HMAC and queue processing, so the signal is small
relative to that noise. The exploit path is still the standard MAC
timing oracle, and it is the path the driver uses exactly when the
payload is plaintext. An unprivileged local user can exercise the
algorithm only if the device is bound and the crypto user API is
enabled; forging another party’s IPsec tag requires injecting traffic
under that SA.

**Step 8.3:** Record: [authenticated message forgery / AEAD integrity
break] [HIGH on affected hardware]. No oops, leak of key bytes, or
memory corruption. A forged tag on a null cipher accepts attacker-chosen
plaintext.

**Step 8.4:** Record: Benefit is high for OcteonTX IPsec-NULL users and
zero for everyone else, because the change is confined to this driver.
Risk is very low: four lines, identical accept/reject result, helper
already used for this purpose throughout crypto. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record:

For:
- Variable-time HMAC compare on the only software tag check in this
  driver.
- Null cipher means a recovered tag forges an authenticated plaintext.
- Same construction as the talitos ESP ICV fix, which was sent to
  stable, and as the sa2ul/keembay fixes already in 7.3.6.
- Four lines, result-preserving, maintainer applied it, blob matches
  this tree.

Against:
- Limited to OcteonTX CPT and four null-cipher algorithms.
- Timing is taken in a completion worker after hardware crypto, so a
  remote byte-by-byte attack is noisy.
- No syzbot report and no `Cc: stable` on the submission.
- OcteonTX2 still has the same bug; this commit does not fix it.

Unresolved:
- No measurement in this review of how visible the `memcmp()` delta is
  against CPT completion jitter. That does not change the
  classification: this is the established tag-compare bug, and the tree
  already carries the same fix for other drivers.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. Boolean result matches `memcmp()
   != 0`. Crypto maintainer applied it. Same helper as
   `crypto/authenc.c`.
2. Fixes a real bug that affects users? PASS. Null-cipher authenc on
   this hardware verifies tags with a short-circuit compare. Those
   algorithms are registered and used for ESP-NULL.
3. Important issue? PASS. Authentication forgery. Severity HIGH for
   users of this offload, not a crash.
4. Small and contained? PASS. One function, one file, well under 100
   lines.
5. No new features or APIs? PASS. Substitution of an existing helper.
6. Applies to this tree? PASS. Preimage blob matches `v7.3.6`;
   `crypto_memneq()` is already built with `CRYPTO`.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a security bugfix.

**Step 9.4:** Backport it to this 7.3.6 tree. The vulnerable compare is
here, the fix is the standard constant-time tag check, and it drops in
without other commits.

## Verification

- [Phase 1] Parsed subject and body from the candidate patch. Tags:
  Assisted-by gregkh_clanker_t1000, SOB David C.C.M. Gall, SOB Herbert
  Xu. No Fixes, Reported-by, Link, or Cc: stable.
- [Phase 2] Diff is one include plus `memcmp()` to `crypto_memneq()` in
  `validate_hmac_cipher_null()`. Header comment: `crypto_memneq()`
  returns 0 if equal and 1 otherwise.
- [Phase 2] `__crypto_memneq()` in `lib/crypto/memneq.c` is `noinline`
  and folds the whole buffer with `OPTIMIZER_HIDE_VAR`.
- [Phase 3] `git blame -L 99,114`: compare introduced by `10b4f09491bfe`
  (2020-03-20). `git merge-base --is-ancestor` of that commit and of
  `6bf37e5aa90f1` against `HEAD` both succeeded.
- [Phase 3] `git log --oneline --grep='use crypto_memneq' --
  drivers/crypto/marvell` returned nothing. Author’s other tag fixes
  `7064af16d2b41`, `353b3a85136f2`, `ff2ac77a034e0` are in this tree.
  Talitos `79960943fdc11` and nx `cb8affb55c7e6` have `Cc: stable`.
- [Phase 4] Web search and fetch: submission
  https://lists.openwall.net/linux-kernel/2026/08/15/572, Herbert Xu
  “Patch applied” https://lists.openwall.net/linux-
  kernel/2026/09/04/1050. Sibling octeontx2 patch submitted the same
  day. No stable-list thread found for this subject.
- [Phase 4] `b4 dig` not run: the commit is not an object in this
  checkout.
- [Phase 5] Call chain read in tree: `otx_cpt_aead_null_decrypt` →
  `cpt_aead_enc_dec(OTX_CPT_AEAD_ENC_DEC_NULL_REQ, false)` →
  `otx_cpt_aead_callback` → `validate_hmac_cipher_null`. Completion:
  `vq_work_handler` → `otx_cpt_post_process` → `process_pending_queue`.
- [Phase 5] Four null-cipher AEADs at priority 4001. `xfrm_algo.c` has
  `ecb(cipher_null)` / `SADB_EALG_NULL`. Generic
  `crypto_authenc_decrypt_tail` uses `crypto_memneq()`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. `git hash-
  object` of `otx_cptvf_algs.c` =
  `096be42e9d0319dece578676bd23cd8d5f8af531`, matching the patch index.
  Source lines 108–110 are still `memcmp()`. `CRYPTO` selects
  `CRYPTO_LIB_UTILS`.
- [Phase 6] Linux 7.3 tag date 2026-10-18; 7.3.6 commit date 2026-11-23.
  Patch applied 2026-09-04 and is not in this tree.
- [Phase 8] Failure mode taken from the commit text and from the null-
  cipher decrypt path. Remote timing practicality against worker jitter
  was not measured.
- UNVERIFIED: Whether the octeontx2 sibling was applied upstream after
  7.3. It is still vulnerable in this tree and is not required for this
  patch.

**YES**

 drivers/crypto/marvell/octeontx/otx_cptvf_algs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c b/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c
index 096be42e9d031..70befbdd442b8 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c
@@ -16,6 +16,7 @@
 #include <crypto/sha1.h>
 #include <crypto/sha2.h>
 #include <crypto/xts.h>
+#include <crypto/utils.h>
 #include <crypto/scatterwalk.h>
 #include <linux/sort.h>
 #include <linux/module.h>
@@ -105,9 +106,9 @@ static inline int validate_hmac_cipher_null(struct otx_cpt_req_info *cpt_req)
 	req = container_of(cpt_req->areq, struct aead_request, base);
 	tfm = crypto_aead_reqtfm(req);
 	rctx = aead_request_ctx_dma(req);
-	if (memcmp(rctx->fctx.hmac.s.hmac_calc,
-		   rctx->fctx.hmac.s.hmac_recv,
-		   crypto_aead_authsize(tfm)) != 0)
+	if (crypto_memneq(rctx->fctx.hmac.s.hmac_calc,
+			  rctx->fctx.hmac.s.hmac_recv,
+			  crypto_aead_authsize(tfm)))
 		return -EBADMSG;
 
 	return 0;
-- 
2.53.0

