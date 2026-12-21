Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873964;
	b=OIoGO2HxAy1FLrUzc4tegupL8RH0lgjZFLkYAr4Q6E2VzksbTSHMJYt19PhkJwUmA8bj
	 YTeI7B3pqpD0AKHAs5z0VuQXv1FmNTXcCgLNA6Jq5AjPnYptCHyI8dwqfypEmtQTJ+coK
	 +YXal4IC/9LzCRJDWx3sFdlwt5ht18FBQZWig8/QBmBf0F4fAdyVx1n6JqBW+A4v7c+qg
	 ov+Lh11Ivw8guLvLQANZ3tP/Y1HS0UGPrzTB9Q0P8MdWAGM2H04Mu5dD5G9gyL2oQqiMS
	 kKhAJH8vajjtJUwMgcRPyKetxd6F7mGAFnE5+G6ReRQwgZGLw//fuSsbgGsS9ALqE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mCF92Nz9T/2gcFxI2mmur3w76eBaMP1pzSpdIsvt5Eg=;
	b=X7SOA4nxafxbw2TlvVJ/uFwsfLn5XL/Ik+97gHpipF+pu7c0/qa6EwvjQVZNkVL19XsK
	 N1NeTAAprB0g90vh93aKA2Mq+PrGJRP2FBaXhsIJQYw4i9Xyxot0mG738CDE+z4GDAvcz
	 a/o4RHziRUwHH85S1m6ERUCYJklREpn+yjc0AdvY6HVOv5rfMJ2S3I06617U+XXeuxW30
	 MDe4FpLF3dRAfmUTpk469FetirPdAa2cMtU80b2LcgvPYHgQBkbepVInPP+lPr5TrK2cH
	 XkUh/2Z79kr+6zrhacrB8rbojAKUe/ejJZhBMF5CCMC9sjFDN0ahw1YwsK2ML/T3KRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I04JjU+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C483E60D1453;
	Mon, 21 Dec 2026 17:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I04JjU+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A8B1F000DA;
	Mon, 21 Dec 2026 17:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873964;
	bh=mCF92Nz9T/2gcFxI2mmur3w76eBaMP1pzSpdIsvt5Eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I04JjU+juhIrEd9mWYyxyX0o3NXRGFPG6C5SCYorE6hu/N5XwxAafwuz3pDEWhsOg
	 lwQwR11slYPbynTatgX/l6WEFLAAnA8fsCDBpmPhR7Ef5uBL+Z9Fz88MCOTa1rLloI
	 0g535I9INbSxraLUvTWSQ3fpiWJna8xcHGRmkrhKeC06xO4hfgzd8RImyBWklLB/jl
	 kVJhbD6+ud/VsQ7kxfrzEhSEBxWxoE4b9JqejfNiY1KMrndIs0y5gzo2rHPsXHOF4v
	 HU8opPXNjEfb6QF3bkEU+Rg9+BB3UQ5ggdtesl00SmHWqHDB393TUUuhFXR+z7nPqg
	 e0sQXTGTN22/A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yuqi Xu <xuyuqiabc@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	peterhuewe@gmx.de,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] tpm: reject duplicate PCR banks in tpm2_get_pcr_allocation
Date: Mon, 21 Dec 2026 11:55:25 -0500
Message-ID: <20261221171316.1184659-410-sashal@kernel.org>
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

From: Yuqi Xu <xuyuqiabc@gmail.com>

[ Upstream commit 071aa806f00cf2948ce8082102d5f64515f53215 ]

The TPM2_CAP_PCRS response is external input. tpm2_get_pcr_allocation()
adds every active selection to allocated_banks, while
tpm_sysfs_add_device() has one group slot per distinct hash algorithm.
Eight duplicate selections can therefore write past chip->groups[].

The TPM protocol does not allow a hash algorithm to appear twice in
this capability response. Treat a duplicate as a broken TPM and return
-EIO so the chip is not enabled, instead of silently dropping the
extra selection.

Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/9d27c4513a3c6fc32f9574ba192cd3bfcb2bac98.1790568982.git.xuyuqiabc@gmail.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: backport (YES).** This closes a real memory-corruption
bug that a malicious or broken TPM can trigger. Be aware that the
maintainer, Jarkko Sakkinen, asked for the stable tags to be removed
before merging, so expect pushback in AUTOSEL review.

## Phase 1: Commit message

- **1.1 Subject:** `tpm:`, verb "reject". It adds a check that refuses
  duplicate PCR banks reported by the TPM at probe time.
- **1.2 Tags (as merged):** Assisted-by: LLM; SoB from Yuqi Xu;
  Reviewed-by from Ren Wei and from Jarkko Sakkinen (the TPM
  maintainer); Link to lore; SoB from Jarkko.
  - The v2 submission also carried `Fixes: aab73d952402`, `Cc:
    stable@vger.kernel.org` and `Reported-by: Vega <vega@nebusec.ai>`.
  - Jarkko removed all three on purpose (Phase 4).
- **1.3 Body:** The TPM2_CAP_PCRS response is untrusted input, and every
  active selection lands in `allocated_banks`. `tpm_sysfs_add_device()`
  has only one `groups[]` slot per distinct algorithm, so 8 duplicate
  selections write past `chip->groups[]`.
- **1.4 Hidden fix?** No need to dig: the bug (an out-of-bounds write)
  is stated plainly.

## Phase 2: Diff

- **2.1 Scope:** One file, `drivers/char/tpm/tpm2-cmd.c`, +18 lines in
  `tpm2_get_pcr_allocation()`. A surgical fix.
- **2.2 Before:** every bank with a non-zero select mask was added,
  whatever its `alg_id`. **After:** the function scans the banks already
  accepted; if the algorithm repeats it logs an error and returns
  `-EIO`, so the chip is not registered.
- **2.3 Mechanism:** a missing input check that leads to an out-of-
  bounds write.
  - `struct tpm_chip` has `groups[3 + TPM_MAX_HASHES]`, which is 8 slots
    (`include/linux/tpm.h:145`).
  - `tpm_sysfs_add_device()` uses one slot for the device group, then
    one per allocated bank with a known algorithm (`tpm-
    sysfs.c:514-531`). `tpm_add_ppi()` can add one more
    (`tpm_ppi.c:429`).
  - With up to 8 duplicate SHA1 banks (allowed by the 8-bank cap), the
    writes reach `groups[8]`. That overwrites `groups_cnt` and
    `nr_allocated_banks`, which sit right after the array, and leads to
    further wild writes.
  - With 7 duplicates, the array loses its NULL terminator, which
    `dev.groups` needs.
  - The `WARN_ON` at `tpm-sysfs.c:550` only fires after the damage is
    done.
- **2.4 Quality:** Obviously correct. The loop is bounded by
  `nr_alloc_banks` (at most 8), and the error path reuses the existing
  `rc`/`break` handling.
  - Regression risk is essentially nil. Today a TPM reporting the same
    known algorithm twice already fails to register: `device_add()` hits
    `-EEXIST` on the duplicate `pcr-<alg>` sysfs directory
    (`fs/sysfs/group.c:179-180`).
  - The only behaviour change for a currently working TPM is one that
    duplicates an algorithm the kernel doesn't know. That violates the
    spec and is hypothetical.

## Phase 3: Git history

- **3.1 Blame:** The loop dates from 1db15344f874 (2017), bcfff8384f6c
  and 879b589210a9 (2019). `groups[3 + TPM_MAX_HASHES]` and the per-bank
  sysfs groups come from aab73d952402 (2021, v5.12). This tree has all
  of them.
- **3.2 Fixes: target:** The original v2 tag pointed at aab73d952402,
  which is in this tree.
- **3.3 Related commits:** faf07e611dfa4 ("tpm: Cap the number of PCR
  banks") is in this tree. Jarkko himself tagged it `Cc: stable #
  v5.10+` so that "out of bounds values coming from external I/O cause
  only limited harm". That cap still allows 8 duplicate banks against 8
  group slots, and this commit closes that remaining hole.
  - A sibling fix for the same kind of bad TPM response, 9b522400bf5c0
    (off-by-four bounds check in `tpm2_get_random()`), is also tagged
    for stable.
- **3.4 Author:** An outside contributor (nebusec bug tracker). It was
  reviewed and applied by the subsystem maintainer.
- **3.5 Dependencies:** None. Upstream is 071aa806f00cf (in v7.4-rc5).
  It is not in this tree, and `git apply --check` succeeds cleanly on
  v7.3.6.

## Phase 4: Mailing list

- **4.1** `b4 dig`: v2 0/1 + 1/1, posted 2026-09-28. In v1 the patch
  silently skipped duplicates; Jarkko asked for `-EIO` instead.
  - The cover letter includes a proof of concept: an swtpm-protocol
    backend behind QEMU `-device tpm-tis`. It produced a UBSAN out-of-
    bounds report at `tpm-sysfs.c:517` on 7.3.0-rc3.
  - On 2026-10-20 Jarkko wrote: *"this is not a bug fix, unless you can
    show from TCG specifications that this is possible spec allowed
    behaviour… It is essentially hardening and safety measure but not a
    bug fix."*
  - The author agreed to drop Fixes:, Cc: stable and Reported-by:.
    Jarkko added: *"This was just a question of taxonomy. I think it is
    otherwise useful to have this validation in place."*
- **4.2** Jarkko's Reviewed-by is the maintainer's review.
- **4.3** The bug report is on a bug tracker that requires sign-in, so I
  could not read it. The reproducer in the cover letter is detailed.
- **4.4** A standalone single patch.
- **4.5** Beyond Jarkko's reclassification above, my lei search found no
  stable-list discussion; it only returned unrelated noise.

## Phase 5: Code paths

- **Call chain:** `tpm_chip_register()` → `tpm_chip_bootstrap()` →
  `tpm_get_pcr_allocation()` → `tpm2_get_pcr_allocation()`, then
  `tpm_sysfs_add_device()` (`tpm-chip.c:558-595`). This runs at probe
  time for every TPM2 chip.
- **Who controls the response:**
  - a physical TPM, or a bus interposer;
  - a hypervisor-emulated vTPM, which is untrusted in a confidential-
    computing guest;
  - `/dev/vtpmx` (`tpm_vtpm_proxy.c:629`, requires
    `capable(CAP_SYS_ADMIN)`; `vtpm_proxy_work` calls
    `tpm_chip_register`).
- **Not reachable by unprivileged users.**
- **The kernel already treats the TPM bus as hostile:** the
  `TCG_TPM2_HMAC` Kconfig help names "bus snooping and interposer
  attacks".

## Phase 6: This tree

- **6.1** v7.3.6 has exactly the vulnerable code (`tpm2-cmd.c:559-586`,
  `tpm-sysfs.c:514-531`).
- **6.2** The patch applies cleanly.
- **6.3** The fix is not already in this tree.

## Phase 7: Subsystem

TPM (`drivers/char/tpm`) is an important subsystem: TPM2 chips are
present on most modern x86 machines and on many VMs. It is actively
maintained.

## Phase 8: Impact and risk

- **8.1 Affected:** every TPM2 user whose TPM or emulated TPM responses
  can be tampered with.
- **8.2 Trigger:** a malicious or broken TPM, or a malicious host or
  root via vtpm. Not unprivileged.
- **8.3 Failure mode:** an out-of-bounds write inside `struct tpm_chip`
  that corrupts the counter fields and cascades into wild writes.
  Severity HIGH.
- **8.4 Balance:** moderate benefit against very low risk (18 lines; any
  TPM it rejects already fails to register).

## Phase 9: Decision

- **For:** a real out-of-bounds write with a working reproducer and a
  UBSAN report; it finishes what faf07e611dfa4 set out to do, and the
  same maintainer sent that one to stable for the same threat model; the
  fix is tiny, correct, and applies cleanly.
- **Against:** the maintainer explicitly called it hardening and dropped
  `Cc: stable`; a spec-conformant TPM never triggers it.
- **Unresolved:** the content of the nebusec report; whether Jarkko
  would object to an AUTOSEL pick. He framed his objection as taxonomy,
  not as backport risk.

**Stable rules:**
1. Obviously correct and tested: PASS (maintainer review, reproducer).
2. Fixes a real bug: PASS. Out-of-bounds memory write from untrusted
   device input.
3. Important issue: PASS. Memory corruption, though only with a hostile
   or broken device or root.
4. Small and contained: PASS (+18 lines).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

No exception category (device ID, quirk, DT, build or doc fix) applies.

The maintainer's objection is about labelling, and the technical case is
solid. It is the same kind of fix he sent to stable with faf07e611dfa4,
and the risk is close to zero.

## Verification

- [Phase 1] Ran `git show 071aa806f00cf`: the merged tags are as listed
  in 1.2; the v2 posting had Fixes:, Cc: stable and Reported-by:.
- [Phase 2] Read `include/linux/tpm.h:145-149`: `groups[8]`, then
  `groups_cnt` and `nr_allocated_banks`, then `allocated_banks[8]`.
  `TPM_MAX_HASHES` is 5 and `TPM2_MAX_PCR_BANKS` is 8
  (`tpm_command.h:459,503`).
- [Phase 2] Read `tpm-sysfs.c:499-551` and `tpm_ppi.c:429`: one group
  slot per known-algorithm bank; the `WARN_ON` fires after the writes.
- [Phase 2] Read `tpm-chip.c:322,595-604` and `fs/sysfs/group.c:179`: a
  duplicate group already fails `device_add` with `-EEXIST`.
- [Phase 3] Ran git blame on `tpm2-cmd.c:559-586`, `tpm.h:145` and `tpm-
  sysfs.c:514`: commits 1db15344f874, bcfff8384f6c, 879b589210a9 and
  aab73d952402, all in this tree.
- [Phase 3] `git merge-base --is-ancestor`: faf07e611dfa4 is in this
  tree; 071aa806f00cf is not. faf07e611dfa4 and 9b522400bf5c0 both carry
  `Cc: stable`.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6: applies
  cleanly.
- [Phase 4] Ran `b4 dig -a`: single v2 series. `b4 dig -m` fetched the
  10-message thread with Jarkko's reclassification, the author's
  agreement, and the proof of concept and UBSAN details.
- [Phase 4] lei search turned up no other relevant postings.
- [Phase 5] Read `tpm-chip.c:523-600` (register flow) and
  `tpm_vtpm_proxy.c:454,629` (vtpm path, `CAP_SYS_ADMIN`). The
  `TCG_TPM2_HMAC` Kconfig help names interposer attacks.
- [Phase 6] `git describe` gives v7.3.6; the buggy code is present and
  unchanged.
- UNVERIFIED: whether any real TPM firmware reports duplicate banks. The
  author says the TCG reference implementation never does. I did not see
  the content of the nebusec report.

**YES**

 drivers/char/tpm/tpm2-cmd.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 119c73a603e65..4b2bb2ddc321a 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -528,6 +528,7 @@ ssize_t tpm2_get_pcr_allocation(struct tpm_chip *chip)
 	u32 rsp_len;
 	int rc;
 	int i = 0;
+	int j;
 
 	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf)
@@ -570,6 +571,23 @@ ssize_t tpm2_get_pcr_allocation(struct tpm_chip *chip)
 		pcr_select_offset = memchr_inv(pcr_selection.pcr_select, 0,
 					       pcr_selection.size_of_select);
 		if (pcr_select_offset) {
+			for (j = 0; j < nr_alloc_banks; j++) {
+				if (chip->allocated_banks[j].alg_id == hash_alg)
+					break;
+			}
+
+			/*
+			 * The TPM protocol does not allow the same hash
+			 * algorithm twice.  A duplicate means this device
+			 * is not behaving; do not enable it.
+			 */
+			if (j != nr_alloc_banks) {
+				pr_err("tpm: duplicate PCR bank for algorithm 0x%04x\n",
+				       hash_alg);
+				rc = -EIO;
+				break;
+			}
+
 			chip->allocated_banks[nr_alloc_banks].alg_id = hash_alg;
 
 			rc = tpm2_init_bank_info(chip, nr_alloc_banks);
-- 
2.53.0

