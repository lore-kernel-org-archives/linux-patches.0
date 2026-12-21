Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873335;
	b=TWPu2eAv2w8foMyyJd6HeQf4zSWXKNuACYdUkhlRGyRCDwUApfGOwu5fvtvKO2RiCElO
	 SlRp0xqEethYWrb3f4UkG16On31dZgjpUK8ED6ZwrbhWJ9HfVPvyuu7VBZ1pJtN3w6IKa
	 FpPvFhh3zl2u9OqztNar71IYbvT+uFtrtu+wozup07e57je+dz27bcbJOfuefjujEw3rx
	 o0zlNONEOpxrfZ9Hen4bBPz/ttw1WUk9AHIH5KaweFKEyp8gSFE7qhsTY86D60zhv/LWd
	 4nXasxXvIeoJmBWTVnW6ilP2laUcZsRpAbqDB5jeHTKIguo4e7aao4W+dCkrFo4UXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lGQQ2rMVw+iw1uIxn2ysSTdyDs1HZC9ghG5UpmitAWA=;
	b=Cp/gpHtvfw/0+fK1SHvSRnRdnDL5uYHQP/xfahOKCKdBH1IYAu9asXH1LiwwjBxKLclO
	 u4awToIhw51DbguNuE0ijuPcr6Kxj5gY4MtW0oHR161yhV0OGKE77FFYGPLiDwiIPI+mC
	 AHT30FK0opccGou+QH5W6VhbSaya/JfeCm8jGvZhUyPOC0P7Nmfx8oIQTIquPRgRUTIYa
	 w9Ndat4xk+h6adPTM7QSXru0+spUBQCB4ZI12IgaaF6X7RyoRrJafYds85Z1xlgjk9qdg
	 YwyBWDI4V2/xuJ8Mm2Mb4KvnQ9nCjlNUR2pctbWX615PRb/QqimcwOO8QDsp/e28Ucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oissqxaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819A9606A33B;
	Mon, 21 Dec 2026 17:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oissqxaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93D71F000E7;
	Mon, 21 Dec 2026 17:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873335;
	bh=lGQQ2rMVw+iw1uIxn2ysSTdyDs1HZC9ghG5UpmitAWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oissqxajjp9d1xMnZZqNUpqCY449BTIRxArka61SJBKibmkhlVrntVsnU1tGxwVA6
	 xKpzsJ9teDCsctEdn97USJBll2sLoMyqNP5peJuI1SsBKDrcQur//WsC0PEIGidws4
	 PHGgnhVImJzhKMvGwK/oN2w5VQ7KQs5mdLV4SDHo/vFYZXM/D91YmnfMwwfkiAEKfX
	 BTXOhU5YMK0L4C2AKovlBQb5jaTgYipT7624SCXiNVtCtGAjAeNWkOqAJzhhLLXgIA
	 4lUJ8+ke/RjRXSkYwpK5baO6wuEJuIAB0ZkvLubqvHgHlQ3ULS76q+6V+Y6ax5qRpB
	 L7X1idVpspaxg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srish Srinivasan <ssrish@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jejb@linux.ibm.com,
	zohar@linux.ibm.com,
	dhowells@redhat.com,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] keys/trusted/tpm2: Validate TPM2_Create object sizes separately
Date: Mon, 21 Dec 2026 11:49:50 -0500
Message-ID: <20261221171316.1184659-75-sashal@kernel.org>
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

From: Srish Srinivasan <ssrish@linux.ibm.com>

[ Upstream commit 9dbaf2346de978331f202d1a700b07af84c5795b ]

TPM2_Create returns outPrivate, outPublic, creationData, creationHash and
creationTicket in its response parameter area. However, only outPrivate and
outPublic are included in the trusted key blob. The size of the blob is
therefore not determined by the size of the complete response parameter
area.

tpm2_seal_trusted() currently compares the size of the complete response
parameter area against MAX_BLOB_SIZE. This can reject a valid response
when the remaining response outputs cause the entire response parameter
area to exceed MAX_BLOB_SIZE, even though the outPrivate and outPublic
TPM2B structures consumed by tpm2_key_encode() remain small enough to be
encoded in the key blob.

This is observed when creating larger trusted keys using the swtpm TPM 2.0
emulator backed by libtpms.

For example, requesting a 113-byte key succeeds, 114 fails.

~$ keyctl add trusted trusted_key1 "new 113 keyhandle=0x81000001" @u
520504613
~$ keyctl add trusted trusted_key2 "new 114 keyhandle=0x81000001" @u
add_key: Argument list too long
~$

Remove the MAX_BLOB_SIZE check on the complete response parameter area.
Instead, use the response length passed to tpm2_key_encode() to validate
that the outPrivate and outPublic TPM2B structures are fully contained
in the response before accessing them.

Previously, a response parameter area larger than MAX_BLOB_SIZE was
rejected with -E2BIG before ASN.1 encoding. With this change, if the
resulting encoded blob does not fit in payload->blob, the error returned by
asn1_encode_sequence() is propagated instead.

Also, use scope-based cleanup to simplify resource management.

Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
Link: https://lore.kernel.org/r/20260926184203.479203-1-ssrish@linux.ibm.com
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to v7.3.6 (YES). It isn't a crash fix. It
fixes a documented key-creation request that fails, and it adds bounds
checks on data returned by the TPM. It needs a small context change to
apply.

## Phase 1: Commit message

- **1.1** Record: subsystem `keys/trusted/tpm2`. Verb "Validate", which
  here is a correctness fix. The intent is to stop rejecting valid
  TPM2_Create responses, and to check the outPrivate/outPublic sizes
  against the actual response length.
- **1.2** Record: tags are `Signed-off-by: Srish Srinivasan` (IBM),
  `Link: lore 20260926184203.479203-1-ssrish@linux.ibm.com`, `Reviewed-
  by: Jarkko Sakkinen` (TPM/KEYS-TRUSTED maintainer), and `Signed-off-
  by: Jarkko Sakkinen`. There are no Reported-by, Tested-by, Fixes or
  Cc: stable tags.
- **1.3** Record:
  - **Bug:** `tpm2_seal_trusted()` compares the size of the whole
    TPM2_Create response parameter area against MAX_BLOB_SIZE (512).
    That area includes outPrivate, outPublic, creationData, creationHash
    and creationTicket, but only outPrivate and outPublic go into the
    blob.
  - **Symptom:** `keyctl add trusted k "new 114 keyhandle=..."` fails
    with E2BIG ("Argument list too long"); 113 works. The documented
    range is 32–128 bytes.
  - **Where seen:** swtpm/libtpms. No kernel version is named.
- **1.4** Record: this is an open bug fix (wrongly rejected valid
  input). It also hides a hardening change: the TPM-supplied TPM2B sizes
  are now checked against the response length before being dereferenced.

## Phase 2: Diff analysis

- **2.1** Record: one file, `security/keys/trusted-keys/trusted_tpm2.c`,
  +24/−18. Two functions change, `tpm2_key_encode()` and
  `tpm2_seal_trusted()`. It is a single-file surgical change.
- **2.2** Record, before → after per hunk:
  - **`tpm2_key_encode()`, before:** `priv_len` (a u16) is read from the
    TPM data without any check against `len`. `get_unaligned_be16(src +
    priv_len)` can read up to about 64 KB past the 4096-byte response
    buffer. A size of 0xFFFE or 0xFFFF wraps the u16 when 2 is added.
  - **`tpm2_key_encode()`, after:** `len < 4` returns -EINVAL. `priv_len
    + 2 > len` and `priv_len + pub_len > len` return -EIO. The lengths
    are now u32. Scratch memory uses `__free(kfree)`, which replaces the
    goto/kfree error path.
  - **`tpm2_seal_trusted()`:** the `blob_len > MAX_BLOB_SIZE` check is
    dropped. The TPM_BUF_INVALID check and the `buf->length - offset <
    blob_len` check stay.
- **2.3** Record: two things are fixed. The main one is a logic fix: a
  size check applied to the wrong quantity. The second is memory safety:
  TPM-provided sizes were not validated before access. That second issue
  (a 2-byte out-of-bounds read) is only reachable with a malformed or
  malicious TPM response.
- **2.4** Record: the output is still bounded. `asn1_encode_sequence()`
  limits writes to `sizeof(payload->blob)`, and the scratch-size WARN
  check is unchanged. No new write path. Low regression risk. One
  caveat: on 64-bit, a response whose `blob_len` has the top bit set
  becomes negative as an `int`. That passed the old check and still
  passes after this patch, so it is neither fixed nor introduced here.

## Phase 3: Git history

- **3.1** Record:
  - The parsing in `tpm2_key_encode()` comes from f2219745250f ("use
    ASN.1 TPM2 key format", v5.13).
  - The E2BIG check goes back to 2e19e10131a08 (2019), reworked by
    3d9e043dab0a0.
  - Since v5.13 only priv and pub are stored, but the whole-area check
    was kept. It has been overly strict ever since.
- **3.2** Record: there is no Fixes: tag. The logical origin is
  f2219745250f, which is in this tree.
- **3.3** Record: the mainline parent is d909d83901496 ("move TPM-
  specific fields into struct trusted_key_tpm"). It is part of the PKWM
  refactor series and is not in this tree. That causes only a context
  difference: `private->` versus `options->`. No mainline follow-up
  fixes to 9dbaf2346de97 exist.
- **3.4** Record: the author (IBM) is an active contributor to trusted
  keys (the PKWM series, f92d0ccb05bf9). The maintainer reviewed the
  patch over three revisions.
- **3.5** Record: there is no functional prerequisite. `__free()`
  already exists and is used in this file.

## Phase 4: Mailing list

- **4.1** Record: `b4 dig -a` found three revisions, v1 (09-02), v2
  (09-10) and v3 (09-27). The applied version is v3, the latest. Jarkko
  asked for simpler checks, for -EIO instead of -EFAULT, and for
  `__free`. He then gave Reviewed-by: "leaves the tree to cleaner
  state". There were no NAKs. The Sashiko bot made one Low-severity
  style remark about mixing goto and `__free` in `tpm2_seal_trusted()`,
  which was not acted on. No one asked for stable.
- **4.2** Record: the TPM maintainer (Jarkko) reviewed it on linux-
  integrity.
- **4.3** Record: there is no separate bug report. The commit message
  has a reproducer.
- **4.4** Record: this is a standalone patch, not part of a series.
- **4.5** Record: there is no thread on the stable list.

## Phase 5: Code semantics

- **5.1** Record: `tpm2_key_encode()` and `tpm2_seal_trusted()`.
- **5.2** Record: `tpm2_seal_trusted()` is the TPM2 `seal` operation of
  trusted keys. It runs from `trusted_instantiate()` on
  `add_key("trusted", "new N ...")`. `tpm2_key_encode()` has only this
  one caller.
- **5.3** Record: the callees are the `asn1_encode_*` helpers and
  `kmalloc`. The data comes from `tpm_transmit_cmd()` into a kzalloc'd
  TPM_BUFSIZE buffer.
- **5.4** Record: the path is reachable from userspace via `keyctl add
  trusted`. The E2BIG failure is deterministic for key sizes above the
  TPM's overhead threshold.
- **5.5** Record: the load path (`tpm2_key_decode()`) already limits
  priv+pub to MAX_BLOB_SIZE, so blobs from the patched seal path stay
  loadable. The sibling bounds fixes 114f00d738f15 and 11077cbcc2695 are
  in this tree; the latter was tagged Cc: stable (v5.13+).

## Phase 6: Local tree

- **6.1** Record: the tree is v7.3.6. The buggy check (line 339) and the
  unchecked parsing (lines 34–40) are both present.
- **6.2** Record: as-is, `git apply --check` fails on the `private->`
  context. After changing `private->blobauth_len`/`keyhandle` to
  `options->` and dropping the `private` declaration line, `git apply
  --recount --check` succeeds on all 5 hunks.
- **6.3** Record: no equivalent fix is in this tree.

## Phase 7: Subsystem

- **7.1** Record: `security/keys`, TPM2 trusted keys. IMPORTANT (used
  for EVM, encrypted keys and dm-crypt key material on TPM systems).
- **7.2** Record: actively maintained, with several 2026 fixes in this
  file.

## Phase 8: Impact and risk

- **8.1** Record: users of TPM2 trusted keys, including VMs whose vTPM
  is swtpm/libtpms.
- **8.2** Record: triggered on any trusted-key creation whose full
  TPM2_Create response exceeds 512 bytes. With swtpm that means 114–128
  byte keys.
  - A policy digest (outPublic) or blobauth (outPrivate sensitive area)
    lowers that threshold byte for byte. This follows from the template
    the kernel sends, but I did not test it.
  - Triggering needs permission to add trusted keys.
- **8.3** Record: a documented operation fails with E2BIG. Severity
  MEDIUM, with no crash. The hardening part covers a LOW-severity out-
  of-bounds read from a malformed TPM response.
- **8.4** Record: moderate benefit, low risk (42 lines in one file,
  maintainer-reviewed, output still bounded, in mainline since v7.4-rc1
  with no follow-ups).

## Phase 9: Synthesis

- **9.1** Record:
  - **For:** documented key sizes don't work, and the reproducer is
    deterministic. The fix adds validation of untrusted TPM sizes (u16
    wrap, out-of-bounds header read). It is small, reviewed by the
    maintainer over three revisions, has no follow-ups, and blob
    compatibility is kept.
  - **Against:** no crash or corruption. The limitation has existed for
    years. The `__free` cleanup is mixed in. A context adjustment is
    needed.
  - **Unresolved:** whether hardware TPMs hit the same threshold; only
    swtpm is shown.
- **9.2** Record:
  1. Obviously correct and tested: PASS (reviewed; reproducer in the
     commit message).
  2. Real bug: PASS.
  3. Important: borderline PASS (a valid documented request fails; also
     hardening).
  4. Small and contained: PASS.
  5. No new features or APIs: PASS (it removes a wrong limit).
  6. Applies here: PASS with a trivial context adaptation.
- **9.3** Record: none of the exception categories apply.
- **9.4** Record: YES.

## Verification

- [Phase 1] Parsed the tags: there is no Fixes, Cc: stable or Reported-
  by; Jarkko gave Reviewed-by and committed it.
- [Phase 2] Read the mainline diff (`git show 9dbaf2346de97`): +24/−18
  in one file.
- [Phase 3] `git describe HEAD` = v7.3.6. Blame: the parsing comes from
  f2219745250f (in v5.13) and the E2BIG lines go back to 2e19e10131a08
  and 3d9e043dab0a0.
- [Phase 3] `git merge-base --is-ancestor d909d83901496 HEAD` shows it
  is not in this tree, and it is a refactor only.
- [Phase 3] `git log 9dbaf2346de97..origin/master` on the file shows no
  follow-up fixes. The commit is in v7.4-rc1 through rc5.
- [Phase 4] `b4 dig -a` found v1/v2/v3. Fetched all three threads with
  `lei`: Jarkko's review is as described above, with no NAK and no
  stable request. The v1 base had no `private->`, which confirms the
  context dependency is cosmetic.
- [Phase 4] A stable-list search for the subject found nothing.
- [Phase 5] Confirmed in the local file:
  - `tpm2_key_encode()` has a single caller.
  - The response buffer is `kzalloc(TPM_BUFSIZE)`.
  - The load path keeps `priv_len + pub_len > MAX_BLOB_SIZE`.
  - Documentation gives the 32–128 byte range, and trusted_core.c
    enforces MAX_KEY_SIZE.
- [Phase 6] `git apply --check` of the raw patch fails on context. The
  adapted patch (`private->` changed to `options->`) passes `git apply
  --recount --check` on all 5 hunks.
- UNVERIFIED:
  - Whether hardware TPMs hit the same 113-byte threshold.
  - The exact threshold reduction with policy digests, blobauth or
    larger hash algorithms. I had no swtpm or tpm2-tools to measure it.

**YES**

 security/keys/trusted-keys/trusted_tpm2.c | 42 +++++++++++++----------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index a9b8a31a637ce..2b5d26a0a38d1 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -24,24 +24,36 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 			   u8 *src, u32 len)
 {
 	const int SCRATCH_SIZE = PAGE_SIZE;
-	u8 *scratch = kmalloc(SCRATCH_SIZE, GFP_KERNEL);
-	u8 *work = scratch, *work1;
-	u8 *end_work = scratch + SCRATCH_SIZE;
+	u8 *scratch __free(kfree) = NULL;
+	u8 *work, *work1;
+	u8 *end_work;
 	u8 *priv, *pub;
-	u16 priv_len, pub_len;
+	u32 priv_len, pub_len;
 	int ret;
 
+	if (len < 4)
+		return -EINVAL;
+
 	priv_len = get_unaligned_be16(src) + 2;
-	priv = src;
+	if (priv_len + 2 > len)
+		return -EIO;
 
+	priv = src;
 	src += priv_len;
 
 	pub_len = get_unaligned_be16(src) + 2;
+	if (pub_len + priv_len > len)
+		return -EIO;
+
 	pub = src;
 
+	scratch = kmalloc(SCRATCH_SIZE, GFP_KERNEL);
 	if (!scratch)
 		return -ENOMEM;
 
+	work = scratch;
+	end_work = scratch + SCRATCH_SIZE;
+
 	work = asn1_encode_oid(work, end_work, tpm2key_oid,
 			       asn1_oid_len(tpm2key_oid));
 
@@ -49,10 +61,9 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 		unsigned char bool[3], *w = bool;
 		/* tag 0 is emptyAuth */
 		w = asn1_encode_boolean(w, w + sizeof(bool), true);
-		if (WARN(IS_ERR(w), "BUG: Boolean failed to encode")) {
-			ret = PTR_ERR(w);
-			goto err;
-		}
+		if (WARN(IS_ERR(w), "BUG: Boolean failed to encode"))
+			return PTR_ERR(w);
+
 		work = asn1_encode_tag(work, end_work, 0, bool, w - bool);
 	}
 
@@ -64,8 +75,7 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 	 */
 	if (WARN(work - scratch + pub_len + priv_len + 14 > SCRATCH_SIZE,
 		 "BUG: scratch buffer is too small")) {
-		ret = -EINVAL;
-		goto err;
+		return -EINVAL;
 	}
 
 	work = asn1_encode_integer(work, end_work, options->keyhandle);
@@ -78,15 +88,10 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 	if (IS_ERR(work1)) {
 		ret = PTR_ERR(work1);
 		pr_err("BUG: ASN.1 encoder failed with %d\n", ret);
-		goto err;
+		return ret;
 	}
 
-	kfree(scratch);
 	return work1 - payload->blob;
-
-err:
-	kfree(scratch);
-	return ret;
 }
 
 struct tpm2_key_context {
@@ -336,10 +341,11 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 		goto out;
 
 	blob_len = tpm_buf_read_u32(buf, &offset);
-	if (blob_len > MAX_BLOB_SIZE || buf->flags & TPM_BUF_INVALID) {
+	if (buf->flags & TPM_BUF_INVALID) {
 		rc = -E2BIG;
 		goto out;
 	}
+
 	if (buf->length - offset < blob_len) {
 		rc = -EFAULT;
 		goto out;
-- 
2.53.0

