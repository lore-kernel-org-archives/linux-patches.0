Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875404;
	b=k7szwuTxo4UcxswZ8nhoPgGDuIb7VAgQDsMvadAe4yAPtNXEUFzHHtg/2Xva+Up3StXi
	 GvT0hplWoK2Dq6GeKcwruFqs4RVCJBabuASkAUina4+tFw5S2Tp33oUVQyWXE1/ZRUmNB
	 acwsoghxNrPocHExb9t7yF/egwdICqeB/PiTDhIWtIi2faDf9fHlxkSWQzCwaaFq3tSIz
	 jTQKq/vHD19w1lV2Ks8wiyqaCGYKK1X2LvPkM3mD+LM/KU+qXNu4Ip2KpAO0FS9jE0HGF
	 +tHr2LQbPX5gqMGNAQDFvBhElqVjrW8Szf7kCLkC6s74CgGtnGVO88XdUS1PO2S93wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5odN2dvs4QWJPejJWgCuV3veV41CHyBmD9JKpSlu/Ag=;
	b=FXhRapp5+0auBHejsGWeu39CLzBnbLxP8e44i0oGqSTeoCGGCI/+vbjIoav2+mbcyQ0s
	 IlmNiRN9+kqX3JKK8WLxI/0Vy13Mbywp+Ga/C47/a9+htgqOtKsrQdDYXOA2R0FNyZU6j
	 08MV4+wOZHyYveiuEPHXi+34HSFgPcEnyP1aUU+ksZV8rb12ZFKxJYCuEaVBs+k+5Icny
	 J0xqh/F4oWcERIO5WLCXRYQGY8fMcamD68YlV6ohvV3q9ImTGlWQFJLVnqg4+SrJr3ZMN
	 Bw1retIHHxYBQCjSPmlf3h8AcsshXTYu5XY/XTHHIBJescO5tPQF6SGA+38/K1PFfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaajjGC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35A3608EBE4;
	Mon, 21 Dec 2026 17:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaajjGC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3BE1F000DA;
	Mon, 21 Dec 2026 17:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875403;
	bh=5odN2dvs4QWJPejJWgCuV3veV41CHyBmD9JKpSlu/Ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AaajjGC+XjCJUWItWwxJ98foR+tbtlDYXdCZyqAe9BRY9Sj7pjEMFgGnqRiKY7ukh
	 a0nfTYHL8IvMjUlbAGpxakGYkDDYwgP7Rx1zFG4aH7E6O/TtFs6GXXxLoROuhJvxeb
	 q2R52J1sGk6jPM0iSQLHEPFlnhrRe0ScD/dsT1LJAPr5QON3ESRj/ZMyxoXD+veEOI
	 acvtIXAcjLDid0bz/MtJFka735yvg2DZJohjLHcNidYszu0ko+AF5yqoIAUfgOspKJ
	 Cf044/X1yIAYdUqDOwspd2HAXGAW9Z2/CfUYNJ38DGrQiSab6SguB1IKIzWF3+2+z9
	 aCDAWr/5ZUHoQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "David C.C.M. Gall" <david.ccm.gall@googlemail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	gilad@benyossef.com,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] crypto: ccree - use crypto_memneq() to compare AEAD tag
Date: Mon, 21 Dec 2026 12:08:36 -0500
Message-ID: <20261221171316.1184659-1201-sashal@kernel.org>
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

[ Upstream commit 97e5869514bd4800593d5b13dc01c42f7d6a1ccc ]

cc_aead_complete() compares the computed MAC against the received ICV
with memcmp(), which short-circuits on the first differing byte and
leaks tag-match length via timing. Use crypto_memneq() instead.

Assisted-by: gregkh_clanker_t1000
Signed-off-by: David C.C.M. Gall <david.ccm.gall@googlemail.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The AEAD tag check in this 7.3.6 tree still uses a short-circuiting
`memcmp()`. Replacing it with `crypto_memneq()` is a two-line security
fix that applies cleanly here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [crypto: ccree] [use] [constant-time compare of
the AEAD authentication tag in `cc_aead_complete()`]. The verb is not
"fix", but the body describes a timing leak.

**Step 1.2:** Record: No `Fixes:`, no `Reported-by:`, no `Tested-by:`,
no `Reviewed-by:`, no `Link:`, no `Cc: stable`. Sign-offs are David
C.C.M. Gall and Herbert Xu (crypto maintainer). `Assisted-by:
gregkh_clanker_t1000` is in the submitted patch itself. Absence of
`Fixes:` and `Cc: stable` is expected for this review and is not a
negative signal.

**Step 1.3:** Record: On AEAD decrypt, `cc_aead_complete()` compares the
computed MAC (`mac_buf`) with the received ICV (`icv_virt_addr`) using
`memcmp()`. `memcmp()` returns at the first differing byte, so
completion latency leaks how long the tag prefix matched. The
replacement is `crypto_memneq()`. No stack trace, no named kernel
version, no reproducer in the message.

**Step 1.4:** Record: This is a bug fix stated directly, not a cleanup
disguised as one. It changes only the comparison primitive used for
authentication.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/crypto/ccree/cc_aead.c`, +2/−2. One
function, `cc_aead_complete()`. Single-file surgical change.

**Step 2.2:** Record: On the decrypt completion path, after a successful
hardware operation, the tag check changes from `if (memcmp(...) != 0)`
to `if (crypto_memneq(...))`. Mismatch handling is unchanged: debug
message, `sg_zero_buffer()` of the destination, `err = -EBADMSG`.
Encrypt and error paths are untouched.

**Step 2.3:** Record: Memory-safety / cryptographic correctness.
`lib/string.c` `memcmp()` breaks out of both the word loop and the byte
loop on the first mismatch, so the running time tracks the matching
prefix length. `crypto_memneq()` (`include/crypto/utils.h`) returns 0
when equal and 1 otherwise, and `__crypto_memneq()` XORs every byte with
`OPTIMIZER_HIDE_VAR`. The boolean condition stays "mismatch".
`cc_aead.c` already includes `<crypto/algapi.h>`, which includes
`<crypto/utils.h>`.

**Step 2.4:** Record: Obviously correct and minimal. Polarity matches.
No new lock, no API change, no extra error path. Regression risk is a
few extra cycles on every AEAD verify, which is the point of a constant-
time compare. `authsize == 0` is already rejected in
`cc_aead_setauthsize()`.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` attributes the `memcmp()` to
`ff27e85a85bbd` ("crypto: ccree - add AEAD support", Gilad Ben-Yossef,
2018-02-15). That commit is an ancestor of HEAD. The compare has been in
this driver since AEAD support was added.

**Step 3.2:** Record: No `Fixes:` tag. The introducing commit is the one
above, and it is in this tree.

**Step 3.3:** Record: Recent `cc_aead.c` history is comment, DMA-
alignment, and string cleanups. None of them touch this compare. The
patch is standalone, not "patch X/Y".

**Step 3.4:** Record: The author is not the ccree maintainer (Gilad Ben-
Yossef, `MAINTAINERS`). The same author landed the same class of fix in
this tree for other drivers, all committed by Herbert Xu on 2026-08-15:
`7064af16d2b41` (sa2ul), `353b3a85136f2` (keembay GCM), `ff2ac77a034e0`
(keembay CCM). Older precedent with an explicit stable tag:
`79960943fdc11` (talitos) and `cb8affb55c7e6` (nx), both "Fix timing
leak" and `Cc: stable@vger.kernel.org`.

**Step 3.5:** Record: No prerequisite commit. `CRYPTO` selects
`CRYPTO_LIB_UTILS`, which builds `lib/crypto/memneq.c`.
`CRYPTO_DEV_CCREE` depends on `CRYPTO`, so `__crypto_memneq()` is linked
whenever this driver is built. The patch can be applied on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: The submission is
https://lists.openwall.net/linux-kernel/2026/08/15/573 and
https://patchew.org/linux/aoCdZiqJjb5XDHHz@david.gall/ (Message-ID
`<aoCdZiqJjb5XDHHz@david.gall>`, 2026-08-15). Single v1 patch. Herbert
Xu replied on 2026-09-04 (`<apqXG0nEOByk-ABA@gondor.apana.org.au>`):
"Patch applied. Thanks." No NAK, no requested changes, no stable
nomination in the thread. `b4 dig` cannot be pointed at this commit
because it is not in this checkout; the same tool on the sibling sa2ul
commit found one v1 and an apply mail. lore.kernel.org returned 403 to
direct fetch.

**Step 4.2:** Record: To/Cc on the submission: Gilad Ben-Yossef (ccree
maintainer), Herbert Xu, David S. Miller, `linux-crypto`, `linux-
kernel`, and `gregkh@linuxfoundation.org`. The crypto maintainer applied
it.

**Step 4.3:** Record: No bug-report `Link:` or `Reported-by:`. The
defect is identified by code inspection. The driver itself documents the
check as a CPU compare (`cc_buffer_mgr.c`: "ICV verification is made by
CPU compare").

**Step 4.4:** Record: Not a multi-patch series. Sibling driver fixes are
independent and already present in this tree. This ccree change does not
depend on them.

**Step 4.5:** Record: No stable-list discussion of this ccree patch
turned up. Nothing indicates it was rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Only `cc_aead_complete()` is modified.

**Step 5.2:** Record: The sole assignment is `cc_req.user_cb =
cc_aead_complete` in `cc_proc_aead()`. Decrypt entry points that reach
it: `cc_aead_decrypt`, `cc_rfc4309_ccm_decrypt`,
`cc_rfc4106_gcm_decrypt`, `cc_rfc4543_gcm_decrypt`. Those are the
`.decrypt` callbacks of the registered AEAD algorithms (authenc, CCM,
GCM, and the IPsec RFC 4106/4309/4543 variants).

**Step 5.3:** Record: On decrypt success the function unmaps DMA,
restores `req->iv`, compares `mac_buf` (hardware digest written to
`mac_buf_dma_addr`) with `icv_virt_addr` (received tag from the request
scatterlist), and then calls `aead_request_complete()`. The compare sits
on the request-completion latency path.

**Step 5.4:** Record: Reachable from in-kernel AEAD users of this
hardware, including IPsec ESP via the RFC algorithms, and from
unprivileged userspace when `CRYPTO_USER_API_AEAD` is enabled (its
Kconfig text says it gives unprivileged programs access to kernel AEAD
algorithms). Only systems with a CryptoCell REE device and
`CONFIG_CRYPTO_DEV_CCREE` (713, 703, 712, 710, 630) actually dispatch
requests here. Tag lengths in this driver are 4–16 bytes for CCM/GCM and
up to the hash size for authenc.

**Step 5.5:** Record: This is the only `memcmp()` left under
`drivers/crypto/ccree/`. The same tag compare in atmel-aes, talitos,
sa2ul, keembay, stm32, tegra, and others already uses `crypto_memneq()`.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`, 2026-11-23). `cc_aead_complete()`
still calls `memcmp()` at `drivers/crypto/ccree/cc_aead.c:229`. The bug
is present. It was introduced with AEAD support in 2018.

**Step 6.2:** Record: The hunk context in the candidate matches this
file line for line (`@@ -209,42 +209,42 @@`). Expected to apply cleanly,
with no local divergence around the compare.

**Step 6.3:** Record: `git log --grep='memneq' -- drivers/crypto/ccree/`
is empty. No earlier fix for this compare is in this tree. The sa2ul and
keembay fixes are different drivers.

## Phase 7: Subsystem

**Step 7.1:** Record: Hardware crypto driver (`drivers/crypto/ccree/`).
Criticality IMPORTANT for CryptoCell platforms, PERIPHERAL relative to
the whole kernel. The failing property is AEAD integrity (INT-CTXT): a
forged tag is accepted as authentic.

**Step 7.2:** Record: The driver is still maintained (Gilad Ben-Yossef,
status Supported) but the compare itself has been stable since 2018.
Recent commits in the file are small cleanups.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific. Users of Arm
TrustZone CryptoCell REE AEAD (IPsec on those SoCs, and AF_ALG AEAD if
that interface is on).

**Step 8.2:** Record: Every successful decrypt completion runs the
compare. An observer who can submit ciphertexts and time completion
learns the matching tag prefix, then extends it. Unprivileged
reachability requires `CRYPTO_USER_API_AEAD` plus this hardware being
the chosen implementation. IPsec use requires the ability to send
traffic through an SA that uses this driver. DMA unmap runs before the
compare and adds noise; that does not remove the data-dependent early
exit from the completion path. No public ccree-specific exploit was
found.

**Step 8.3:** Record: Timing oracle on authentication-tag verification.
Failure mode is tag recovery / forgery, not a crash. Severity HIGH
(security). The same class was backported for talitos and nx with `Cc:
stable`.

**Step 8.4:** Record: Benefit is high for CryptoCell AEAD users: it
closes a tag oracle with the helper the crypto API provides for this.
Risk is very low: two lines, same control flow, symbol already
available, maintainer applied the identical patch. Benefit outweighs
risk.

## Phase 9: Synthesis

**Step 9.1:** For: real timing leak in the actual CPU ICV check; generic
`memcmp()` early-outs; `crypto_memneq()` is constant-time and already
the local idiom; two-line change matches this file; present since 2018;
crypto maintainer applied it; sibling fixes for the same bug are already
in this tree; older identical fixes carried `Cc: stable`; reachable from
AEAD decrypt, including unprivileged AF_ALG where that API is enabled.
Against: limited to CryptoCell hardware; no dedicated bug report or
exploit; completion-path noise makes a practical attack harder than the
`memcmp()` leak itself; no `Tested-by`. Unresolved: lore.kernel.org
fetches returned 403, so the thread was read via the openwall and
patchew copies; arch-specific `memcmp()` overrides were not each
disassembled (the generic implementation, and the `memcmp()` contract,
do early-exit).

**Step 9.2:**
1. Obviously correct and tested? PASS. Polarity and includes checked in
   this tree. Maintainer applied it. No separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Decrypt tag check is data-
   dependent in time on hardware that ships this driver.
3. Important issue? PASS. Security (AEAD tag oracle), severity HIGH.
4. Small and contained? PASS. +2/−2, one function.
5. No new features or APIs? PASS.
6. Can apply to the local tree? PASS. Context matches `v7.3.6` exactly,
   and `crypto_memneq()` is already built with `CRYPTO`.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as an ordinary security bugfix.

**Step 9.4:** Backport it to this 7.3.6 tree. The authentication
decision for ccree AEAD is a CPU `memcmp()` of the tag, that compare
leaks the matching prefix, and the replacement is the constant-time
helper this tree already uses for the same check in other drivers.

Verification:
- [Phase 1] Parsed the subject and body from the candidate. Tags
  present: `Assisted-by`, two `Signed-off-by`. No `Fixes:`, `Reported-
  by:`, `Cc: stable`, or `Link:`.
- [Phase 2] Diff is `memcmp()` → `crypto_memneq()` in
  `cc_aead_complete()` only. `include/crypto/utils.h` documents return 0
  if equal, 1 otherwise. `lib/crypto/memneq.c` folds every byte with
  `OPTIMIZER_HIDE_VAR`. `lib/string.c` `memcmp()` breaks on the first
  differing word and byte.
- [Phase 2] `cc_aead.c` includes `<crypto/algapi.h>`, which includes
  `<crypto/utils.h>`. `authsize == 0` is rejected in
  `cc_aead_setauthsize()`.
- [Phase 3] `git blame -L 209,250 drivers/crypto/ccree/cc_aead.c`:
  compare introduced by `ff27e85a85bbd`. `git merge-base --is-ancestor
  ff27e85a85bbd HEAD` succeeded.
- [Phase 3] `git log --oneline -20 -- drivers/crypto/ccree/cc_aead.c`:
  no related tag-compare change. `git log --grep='memneq' --
  drivers/crypto/ccree/` empty.
- [Phase 3] Sibling commits in this tree: `7064af16d2b41`,
  `353b3a85136f2`, `ff2ac77a034e0`. Stable precedent: `79960943fdc11`,
  `cb8affb55c7e6`, both with `Cc: stable`.
- [Phase 3] `crypto/Kconfig` `CRYPTO` selects `CRYPTO_LIB_UTILS`;
  `lib/crypto/Makefile` builds `memneq.o` into `libcryptoutils.o`.
  `CRYPTO_DEV_CCREE` depends on `CRYPTO`.
- [Phase 4] Web search and openwall/patchew: v1 submitted 2026-08-15,
  Herbert Xu "Patch applied" 2026-09-04. No NAK. `b4 dig -c
  7064af16d2b41` and `-a`: sa2ul sibling is a single v1. lore.kernel.org
  fetch of the ccree message returned 403.
- [Phase 4] Stable-list web search for this subject did not find a
  discussion.
- [Phase 5] Call site: `cc_proc_aead()` sets `cc_req.user_cb =
  cc_aead_complete`. Decrypt callers: `cc_aead_decrypt`,
  `cc_rfc4309_ccm_decrypt`, `cc_rfc4106_gcm_decrypt`,
  `cc_rfc4543_gcm_decrypt`.
- [Phase 5] `cc_buffer_mgr.c` sets `icv_virt_addr` from the request SGL
  and comments that ICV verification is a CPU compare. Hardware writes
  the computed MAC to `mac_buf_dma_addr`.
- [Phase 5] `crypto/Kconfig` `CRYPTO_USER_API_AEAD` is documented as
  unprivileged userspace access. GCM auth sizes 4–16 and RFC4106 sizes
  8/12/16 read from `cc_gcm_setauthsize` / `cc_rfc4106_gcm_setauthsize`.
- [Phase 5] `git grep` of `memcmp` under `drivers/crypto/ccree` finds
  only this call. Other crypto drivers already call `crypto_memneq` for
  AEAD tags.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`; local
  source still has `memcmp` at line 229. Hunk context matches. No
  existing ccree memneq commit.
- [Phase 7] `MAINTAINERS` CCREE entry: Gilad Ben-Yossef, Supported,
  `drivers/crypto/ccree/`.
- [Phase 8] Failure mode is a tag timing oracle on decrypt completion,
  severity HIGH. No ccree-specific exploit located.
- UNVERIFIED: Did not fetch the lore thread directly (HTTP 403). Did not
  measure whether DMA-unmap noise makes the oracle impractical on real
  CryptoCell silicon. Those gaps do not change the verdict: the leak is
  in the source, and the fix is the standard two-line replacement.

**YES**

 drivers/crypto/ccree/cc_aead.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/ccree/cc_aead.c b/drivers/crypto/ccree/cc_aead.c
index 088c4603047f0..d57a98f89e536 100644
--- a/drivers/crypto/ccree/cc_aead.c
+++ b/drivers/crypto/ccree/cc_aead.c
@@ -226,8 +226,8 @@ static void cc_aead_complete(struct device *dev, void *cc_req, int err)
 		goto done;
 
 	if (areq_ctx->gen_ctx.op_type == DRV_CRYPTO_DIRECTION_DECRYPT) {
-		if (memcmp(areq_ctx->mac_buf, areq_ctx->icv_virt_addr,
-			   ctx->authsize) != 0) {
+		if (crypto_memneq(areq_ctx->mac_buf, areq_ctx->icv_virt_addr,
+				  ctx->authsize)) {
 			dev_dbg(dev, "Payload authentication failure, (auth-size=%d, cipher=%d)\n",
 				ctx->authsize, ctx->cipher_mode);
 			/* In case of payload authentication failure, MUST NOT
-- 
2.53.0

