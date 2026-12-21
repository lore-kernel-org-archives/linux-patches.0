Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874645;
	b=Vi2DouuVL6U6y/5DYo8QFqw0kKjGaa0Tk3DXHWZjdmDG+I37lhz9XtA1hZzYpcWpGJSl
	 HTgRgcBKBWvkp1pX6W0kYI8WhQ3Aaewx0QfnGSD8O4fy3ehL6/HvuNybSwRNFHZJ2KbBZ
	 ILoqgjqRlmONcFCYqMMIv8CW2HZlE9hqBqqT41d0XXIj7SiwHFLya5NioLwj6USSuMUi9
	 WYdYjrdh7ZfZULVMIBdzuVThLj9beURMzjCUmrnCwwgaTMOjrRVieCL+YV+ExZs0kxWrU
	 CT/GLwXhHRywRUiG/lLZUHy3fbHJCGdv0gDEjyx/hJg44bL+qMyWliQ3t3gzW9sokNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ybzeEfBJ9Yj8dgRobShjSJem/E0Rlpgf+c2zXUiailc=;
	b=PUcT3ZAdVBthkVcBow2wDQltwQvrkjw/2uw9hKDp6JW/rF49Jns/C6Lbx8XbhUT/1lfZ
	 oK9QhDdo41uatTFRh7ZVCMXRDovSs5uDSc/ImgUNACL5HIgOjyyLI1TykQWdVmS1iRqyg
	 0XoZi8KnpKUb9gF2BN8FUhrJGXOYwbsB1JRiWJEz8WsGYe4t9dbjeENU3PQ+UCzO6xbZN
	 4QgPDdHirkg/g9OBpWSPlpWr7isaMqMxxJyDOEw9NwFFw29xvHhv5qIqMmjR2cRnRYxJ4
	 bUVXCmoLy0l0dXZhO6H5eMJIY/Dz8nsLkP7ChGiw7NDu9nb/bhwj/12QzSOEttEJ3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRAp2Xtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F80960B2E8D;
	Mon, 21 Dec 2026 17:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRAp2Xtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237131F000DC;
	Mon, 21 Dec 2026 17:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874645;
	bh=ybzeEfBJ9Yj8dgRobShjSJem/E0Rlpgf+c2zXUiailc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QRAp2XtqfNYy75UfDDvqb8CS2E9fnowRqf1FGqnl2MoehSUKjdD9HnRDa1ZcvGDco
	 e+1IvRCVn1myJJvE9yn9PyWIKEcxjo+LpGHUv6NgoHUHH884x3RF5rS0hd1eMpG6ot
	 3IhK7G9Ut84Lr7a1v9OA+zbC+MZ4dcd9KruoUosBu3jUICc8gbk7dnWnBLyt6dffRc
	 5LRBMc3l3lTCQi84mIxsV8x6UPzuxbIWoK7yq/RzACQMdWLrRie5ZaccD8P/cEel9P
	 pMpbC7t76HsWEgDpMAngFOtZWCZNZgRqWtVtvtKAFAtkKQPQNqrDBP51bQOmhmUrrI
	 dorPCii41T+IA==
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
Subject: [PATCH AUTOSEL 7.3-6.6] crypto: octeontx2 - use crypto_memneq() to check HMAC for cipher_null authenc
Date: Mon, 21 Dec 2026 12:01:37 -0500
Message-ID: <20261221171316.1184659-782-sashal@kernel.org>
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

[ Upstream commit aaab22844300556823474f57aa7622e87606afb0 ]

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

The OcteonTX2 cipher-null HMAC check in this tree still uses `memcmp()`.
That leaks how much of the tag matched and, because the payload is not
encrypted, lets an attacker forge an authenticated message. The
replacement is a four-line switch to `crypto_memneq()` and applies
cleanly here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [crypto: octeontx2] [use] [constant-time HMAC
compare in `validate_hmac_cipher_null()` for
`authenc(hmac(sha*),ecb(cipher_null))`]. The verb is “use”, but the body
is a security fix.

**Step 1.2:** Tags present:
- `Assisted-by: gregkh_clanker_t1000` (same tag is on this author’s
  other AEAD `crypto_memneq` commits already in this tree)
- `Signed-off-by: David C.C.M. Gall <david.ccm.gall@googlemail.com>`
- `Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>` (crypto
  maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
`Link:`, or `Cc: stable@`. That absence is expected for this review and
is not a reason to reject the patch.

**Step 1.3:** Record: `validate_hmac_cipher_null()` compares the
computed and received HMAC with `memcmp()`, which returns on the first
differing byte and leaks the matching-prefix length through timing. With
`ecb(cipher_null)` the payload is plaintext, so that leak is an oracle
for forging a valid authentication tag. Symptom: authenticated-message
forgery. No kernel version range is named. Root cause, as stated by the
author: short-circuiting tag compare on the null-cipher path.

**Step 1.4:** Record: This is not a disguised cleanup. The message
states the bug, the leak, and the forgery consequence directly.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c` (+4/−3). Adds
`#include <crypto/utils.h>` and changes the compare in
`validate_hmac_cipher_null()`. Single-file surgical fix.

**Step 2.2:** Record: Before, a successful null-cipher decrypt compared
`hmac_calc` and `hmac_recv` with `memcmp()` over
`crypto_aead_authsize()` and returned `-EBADMSG` on mismatch. After, the
same compare uses `crypto_memneq()`, which returns 1 on mismatch and 0
on match, so the `-EBADMSG` / success result is unchanged. Affected
path: AEAD decrypt completion when `req_type ==
OTX2_CPT_AEAD_ENC_DEC_NULL_REQ` and `is_enc` is false. Encrypt and non-
null ciphers do not call this function.

**Step 2.3:** Record: [memory-safety / cryptographic side channel].
`memcmp()` stops at the first mismatch. `crypto_memneq()`
(`lib/crypto/memneq.c`) XORs the whole tag and uses `OPTIMIZER_HIDE_VAR`
so the compiler cannot restore an early exit. Tag length is public
(`authsize`); only the tag bytes are secret. Buffers are `u8
hmac_calc[64]` and `u8 hmac_recv[64]`. The AEAD core rejects `authsize >
maxauthsize`, and these algorithms’ max is at most `SHA512_DIGEST_SIZE`
(64), so the length is in range for both the old and new compare.

**Step 2.4:** Record: Obviously correct and semantics-preserving. No new
API, no lock, no change to the error code. Extra work is a full scan of
at most 64 bytes. Regression risk is negligible. `__crypto_memneq` is
`EXPORT_SYMBOL`, and the driver is `tristate`, so a modular build can
call it.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` shows the `memcmp` lines come from
`6f03f0e8b6c8` (Srujana Challa, 2021-01-22), “crypto: octeontx2 -
register with linux crypto framework”. `aead_request_ctx_dma()` on the
line above is from `d887dec105cd` (Herbert Xu, 2022-12-09). Both commits
are ancestors of `HEAD`. The compare itself has not changed since the
driver registered these algorithms.

**Step 3.2:** No `Fixes:` tag. The introducing commit is the one in step
3.1, and it is in this tree.

**Step 3.3:** Record: Recent history of this file is unrelated (engine-
group lookup, authenc setkey, DMA alignment, `request_complete`
helpers). Nothing in that history replaces this compare. Standalone
patch, not “patch X/Y”.

**Step 3.4:** Record: David C.C.M. Gall is not the OcteonTX2 maintainer.
Three earlier commits by the same author are already in this tree, all
committed 2026-08-15 and signed off by Herbert Xu:
- `7064af16d2b41` crypto: sa2ul - use `crypto_memneq()` to compare AEAD
  tag
- `353b3a85136f2` crypto: keembay - use `crypto_memneq()` to compare GCM
  AEAD tags
- `ff2ac77a034e0` crypto: keembay - use `crypto_memneq()` to compare CCM
  AEAD tags

This OcteonTX2 change is the same fix pattern. It is not in this tree:
`git log --grep=crypto_memneq -- drivers/crypto/marvell/octeontx2/` is
empty, and the file still calls `memcmp()`.

**Step 3.5:** Record: No prerequisite series. `crypto_memneq()` has been
in `lib/crypto/memneq.c` since `6bf37e5aa90f` and is what
`crypto/authenc.c` already uses for the generic decrypt check
(`crypto_memneq(ihash, ahreq->result, authsize)`). The patch applies to
the blob that is checked out:
`HEAD:drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c` is
`8d9f394d6b50e…`, the same index as the diff.

The older `drivers/crypto/marvell/octeontx/otx_cptvf_algs.c` still has
the same `memcmp` in its own `validate_hmac_cipher_null()`. This commit
does not touch that driver. That leftover is not a dependency and does
not make this fix incorrect.

## Phase 4: Mailing list

**Step 4.1:** Record: Submitted Sat, 15 Aug 2026, Message-ID `<aoCdBZ-
kLQ0rciFi@david.gall>`, archived at https://lists.openwall.net/linux-
kernel/2026/08/15/570 and https://patchew.org/linux/aoCdBZ-
kLQ0rciFi@david.gall/. Herbert Xu replied Fri, 4 Sep 2026: “Patch
applied. Thanks.” (https://lists.openwall.net/linux-
kernel/2026/09/04/1024). One revision only. No NAK, no requested
changes, no `Cc: stable` line in the body. `lore.kernel.org` returned
403, so the lore URL itself was not fetched; the openwall copy is the
full thread.

`b4 dig -c` was not run: this commit is not in the local repository, so
there is no hash to pass. The openwall thread is the original
submission.

**Step 4.2:** Record: To: Srujana Challa, Bharat Bhushan (Marvell),
Herbert Xu, David S. Miller, `linux-crypto`, `linux-kernel`. Cc:
`gregkh@linuxfoundation.org`. The crypto maintainer applied it. No other
review mail is in the thread.

**Step 4.3:** No `Reported-by:` and no bug-tracker link. The report is
the patch itself (code inspection), consistent with the author’s other
tag-compare fixes.

**Step 4.4:** Record: Not a multi-patch series. The Aug 2026
keembay/sa2ul commits are the same class of fix and are already in 7.3;
this one was applied on 4 Sep 2026, after that batch, and missed v7.3
(tagged 2026-10-18).

**Step 4.5:** Record: No stable-list discussion found. A lore stable
search returned 403. Nothing in the openwall thread says the patch was
rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `validate_hmac_cipher_null()` only. The include is
file-scope.

**Step 5.2:** Record: Sole caller is `otx2_cpt_aead_callback()`, and
only when the CPT completion status is 0, `req_type ==
OTX2_CPT_AEAD_ENC_DEC_NULL_REQ`, and the request is a decrypt. That
callback is installed by `cpt_aead_enc_dec()`. Null decrypt entry points
are `otx2_cpt_aead_null_decrypt()`, wired as `.decrypt` for:
- `authenc(hmac(sha1),ecb(cipher_null))` (`cpt_hmac_sha1_ecb_null`)
- `authenc(hmac(sha256),ecb(cipher_null))`
- `authenc(hmac(sha384),ecb(cipher_null))`
- `authenc(hmac(sha512),ecb(cipher_null))`

Priority is 4001, so once the CPT VF probes and `cpt_register_algs()`
runs, these names prefer this driver over generic `authenc`. Call
context is the async completion path, then `crypto_request_complete()`.

**Step 5.3:** Record: The function reads the request transform and DMA
request context and compares the two HMAC buffers. On decrypt,
`create_aead_null_output_list()` copies the received tag from the source
scatterlist into `hmac_recv` and points the CPT output at `hmac_calc`.
The hardware produces the tag; software decides accept or `-EBADMSG`.
Non-null AEAD leaves that check to the hardware and does not use this
function.

**Step 5.4:** Record: Reachable from any crypto-API user of those four
names after the OcteonTX2 CPT VF has registered them
(`otx2_cpt_crypto_init()` from the VF probe). That includes in-kernel
IPsec (ESP-NULL + HMAC) and `AF_ALG`. An unprivileged local `AF_ALG`
user picks the key, so forging against that key is meaningless. The
security-relevant oracle is verification under a key the attacker does
not know, typically ESP-NULL on this offload. A remote sender can submit
packets; whether the few-nanosecond `memcmp` gap is visible through CPT
plus interrupt jitter is not demonstrated in the thread. The leak is
still the one the generic stack already closed: `crypto/authenc.c` uses
`crypto_memneq` for the same check, and this driver replaces that
implementation at priority 4001.

**Step 5.5:** Record: The same `memcmp` remains in
`drivers/crypto/marvell/octeontx/otx_cptvf_algs.c` (OcteonTX v1,
introduced by `10b4f09491bf` in 2020). No other `memcmp` of these HMAC
fields exists in the OcteonTX2 driver.

## Phase 6: This tree

**Step 6.1:** Record: Local tree is v7.3.6 (`git describe HEAD`,
`Makefile` `VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`, tag date of
v7.3 is 2026-10-18). The buggy `memcmp` is present at
`otx2_cptvf_algs.c:93`. The bug has been in the driver since it gained
these algorithms in 2021.

**Step 6.2:** Record: Clean apply. The checked-out blob hash matches the
patch index `8d9f394d6b50e`, and the surrounding lines match the hunk.
`include/crypto/utils.h` provides `crypto_memneq()`.

**Step 6.3:** Record: No earlier fix for this compare in this file. The
generic `authenc` path is already constant-time; this hardware path is
not.

## Phase 7: Subsystem

**Step 7.1:** Record: [drivers/crypto, Marvell OcteonTX2 CPT]
[PERIPHERAL hardware, IMPORTANT for machines that offload IPsec to it].
`CRYPTO_DEV_OCTEONTX2_CPT` depends on `ARCH_THUNDER2 || COMPILE_TEST`,
`PCI_MSI`, `64BIT`, and `NET_VENDOR_MARVELL`. `COMPILE_TEST` only builds
it; the algorithms register when a CPT device probes.

**Step 7.2:** Record: The file is still actively maintained (engine-
group rework and an authenc setkey fix are among the last 20 commits),
but this compare has been stable since 2021.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific. Users of
OcteonTX2 CPT who decrypt with `authenc(hmac(sha*),ecb(cipher_null))`.
That is the standard ESP-NULL integrity suite, and the driver registers
it on purpose. Everyone else is unaffected.

**Step 8.2:** Record: Trigger is a null-cipher AEAD decrypt whose CPT
completion status is success. Common on hosts that use this offload for
ESP-NULL; absent otherwise. A remote packet sender can hit the IPsec
path. A local user can hit `AF_ALG` only with a key they chose. The
timing window is real in the CPU compare, and small next to hardware
completion latency. No public reproducer is attached to the patch.

**Step 8.3:** Record: [authenticated-message forgery via a tag-prefix
timing oracle] [HIGH]. Not a crash or a memory-corruption bug. If the
oracle is usable, tag recovery is linear in the tag length (256 tries
per byte) instead of exponential, and the recovered tag authenticates
attacker-chosen plaintext. Failure result stays `-EBADMSG`.

**Step 8.4:** Record: Benefit is high for those platforms because
loading this driver currently replaces a constant-time generic verify
with a short-circuit one. Risk is very low: same result, at most 64
extra bytes of compare, no API or locking change. Benefit outweighs
risk.

## Phase 9: Synthesis

**Step 9.1:** For: real MAC-verify side channel; forgery is explained
and is specific to unencrypted cipher-null; generic `authenc` already
uses `crypto_memneq`; crypto maintainer applied the patch; same
author/maintainer pattern is already in 7.3 for other drivers; bug
present since 2021; patch matches this blob exactly; no functional
behavior change.

Against: no `Reported-by`, no measured exploit, and CPT completion
jitter may hide a remote timing signal; only four algorithms on one
vendor’s CPT; the v1 OcteonTX driver keeps the same bug. None of that
makes this patch unsafe or unnecessary.

Unresolved: lore.kernel.org fetches returned 403, so the lore copy of
the thread was not read (openwall has the same messages). No proof the
timing delta is observable over CPT latency. Upstream commit hash was
not in this repository, so `b4 dig -c` was not run.

**Step 9.2:**
1. Obviously correct and tested? PASS. Boolean result matches `memcmp()
   != 0`. Maintainer applied it. No separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Null-cipher decrypt on
   this offload accepts or rejects the tag with a leaking compare. Users
   of that offload lose the guarantee generic `authenc` already
   provides.
3. Important issue? PASS. Security: tag forgery on unencrypted
   authenticated data. Severity HIGH, not a panic.
4. Small and contained? PASS. One function, +4/−3, well under 100 lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Blob `8d9f394d6b50e` is the file in
   v7.3.6, and `crypto_memneq()` is already exported.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a normal security bugfix.

**Step 9.4:** Backport it to this 7.3.6 tree. The null-cipher HMAC check
is the software substitute for what generic `authenc` does with
`crypto_memneq`, it has been wrong since the driver was added, and the
fix does not change success or failure results.

## Verification

- [Phase 1] Parsed subject and body: timing leak in
  `validate_hmac_cipher_null()`, forgery because cipher-null leaves the
  payload unencrypted. Tags: two Sign-offs plus `Assisted-by:
  gregkh_clanker_t1000`. No `Fixes:`, `Reported-by:`, `Cc: stable`, or
  `Link:`.
- [Phase 2] Diff matches the tree: `memcmp` at `otx2_cptvf_algs.c:93-95`
  becomes `crypto_memneq`; include `crypto/utils.h`. `crypto_memneq()`
  returns 1 if unequal (`include/crypto/utils.h`). `__crypto_memneq()`
  does not early-exit (`lib/crypto/memneq.c`). HMAC buffers are 64 bytes
  (`otx2_cptvf_algs.h:110-111`). `crypto_aead_setauthsize()` rejects
  `authsize > maxauthsize` (`crypto/aead.c:69-70`).
- [Phase 3] `git blame -L 84,99`: `memcmp` from `6f03f0e8b6c8`
  (2021-01-22). `git merge-base --is-ancestor` confirms that commit and
  `d887dec105cd` are in `HEAD`. `git log --grep=crypto_memneq --
  drivers/crypto/marvell/octeontx2/` is empty. Same author’s
  sa2ul/keembay commits `7064af16d2b41`, `353b3a85136f2`,
  `ff2ac77a034e0` are in this tree. Identical `memcmp` still in
  `drivers/crypto/marvell/octeontx/otx_cptvf_algs.c:108`.
- [Phase 3] Generic compare already constant-time:
  `crypto/authenc.c:246`.
- [Phase 4] Openwall: patch `<aoCdBZ-kLQ0rciFi@david.gall>` (15 Aug
  2026); Herbert Xu “Patch applied” (4 Sep 2026). Single version, no
  NAK. Recipients include Marvell authors, Herbert Xu, David Miller,
  linux-crypto; Cc gregkh. lore.kernel.org fetch: 403. No stable-list
  thread found.
- [Phase 5] Call chain from the file: `otx2_cpt_aead_null_decrypt` →
  `cpt_aead_enc_dec(NULL_REQ, decrypt)` → callback →
  `validate_hmac_cipher_null`. Algorithms registered in
  `cpt_register_algs()` at priority 4001, from VF probe via
  `otx2_cpt_crypto_init()`. Received tag copied in
  `create_aead_null_output_list()`.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`; v7.3
  tagged 2026-10-18. File blob
  `8d9f394d6b50ea0680653ff44423adb249672625` matches the patch index.
  Kconfig: `CRYPTO_DEV_OCTEONTX2_CPT`.
- [Phase 8] Failure mode is tag forgery on plaintext, not an oops.
  Timing exploitability across CPT latency is UNVERIFIED (no reproducer
  in the thread). That uncertainty does not change the result: the fix
  is the same primitive the generic path already requires, and it cannot
  change accept/reject behavior.
- UNVERIFIED: upstream git SHA (commit is not in this clone).
  UNVERIFIED: a measured end-to-end timing exploit. UNVERIFIED:
  lore.kernel.org HTML (403); openwall was used instead.

**YES**

 drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c b/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c
index 8d9f394d6b50e..3ccf17d031c68 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c
@@ -11,6 +11,7 @@
 #include <crypto/xts.h>
 #include <crypto/gcm.h>
 #include <crypto/scatterwalk.h>
+#include <crypto/utils.h>
 #include <linux/sort.h>
 #include <linux/module.h>
 #include "otx2_cptvf.h"
@@ -90,9 +91,9 @@ static inline int validate_hmac_cipher_null(struct otx2_cpt_req_info *cpt_req)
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

