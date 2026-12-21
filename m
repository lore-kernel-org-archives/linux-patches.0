Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874209;
	b=SpLu5O5NJGV8s/hJ/NBB+ymdAmE9XjEeFtpK/fExda8Yw2sb1NfIbaVjdaHp6bm/HkSw
	 Efs1c0zSvafwLtq3MBaEMheK66M/gbQX6TaWx7ruTKBhc6ANrVCY9JhAl1E/P73ocDPSq
	 tTlpR9QCpj8j+yXztKbakoOAoRnh5FgUb2PEmAxNO6pcyj3R5Wf6li6lLZiN2ssjBhPDm
	 prAfke62VPdsVotpRZlSTn+Ev/6MS+QR4i9W5KX0bQ89jiPaJzBnlLrGssttdlrZsEIdU
	 WppT8vUqL4Q8JlIs36l5r+EpCXHWMTjBK+zq25nFEr8tFfslYxesdFH63+FL5PB7FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=S3t67pTvf7PnVo3RW6561PoIKgVx7MEHGNBTaQ/J4h8=;
	b=kPERWxG/mEm64oKjYIHGUxtLWqhCIi5WnrDM5446Lgwu2adKVGcM5AKbj5jqEjEtmRVR
	 ksCmdGyG8rk6ZAxQmm4GpQvGdug7JeWR8hjQLDqH6jSa4jQIm5D6/i0AW4X4ys7lhy+iT
	 aY9rz6xUvSxfPuF+mDAh4GbWN69gKMftscBJe36gQuv6ZCGD30KA2B/8VclV6RlVoX4lK
	 ZwiI55wB/Anrb+w4LvyBnTt+KhVBEg5pRc4Hvpqz6gmzabk2lPrMFBlVW4fUSMKtGpghS
	 CZ/oJ6pZqJsNDmwQ9wDL3WxRXkc5VWmPx3yxBjrbQzPJC7NmDpkMAP5oQGt6Gg6XC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FW5Fc/5o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4336096479;
	Mon, 21 Dec 2026 17:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW5Fc/5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2C61F000E7;
	Mon, 21 Dec 2026 17:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874209;
	bh=S3t67pTvf7PnVo3RW6561PoIKgVx7MEHGNBTaQ/J4h8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FW5Fc/5oCnsXQE0amcEIy8JuU6Fy8vYWXjdh2pfNlW5fwCXWpGipzvn84XpEZaGdk
	 gtyLXnP14rJIv10SzB36pV5mzTHa7O9ELWXyfw+LOVj71+WK7CIACWOYHT27oIG5qU
	 7ZUH8JB37K1X6O1PRjYiMMFcLzMe4acImbXkXIXLrq/VsqgVV5vg+fpNFIm4db4X3M
	 GST5IA63hBYeIvdyhWqOMT/iZeEJuWWsYV5/l2koO0qT9yUHMO0+HYyVaPRKhPtzY9
	 nxMV/MicNWeX3DGH3YdMUcZ9cqHqO3LtKPAvBJ7WIOYmt/qIPhJoaKHu6hTE1alCiB
	 k5A+PP7Pvvwcw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs: kernel-parameters: don't mix cmdline options & build options
Date: Mon, 21 Dec 2026 11:57:34 -0500
Message-ID: <20261221171316.1184659-539-sashal@kernel.org>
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

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit b4f053ce51ee4b9490923dfffc80e9d5d124a01d ]

Some kernel command line descriptions mix, mingle, or conflate an
optional part of the command line with the build options that are
applicable to those command line options.

Specifically, a few command line options that use "KMG" to specify
a memory size mix that string with build options like "X86,EARLY".
These should be separate fields although they are both enclosed in
square brackets, so separate the conflated fields.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20261003213508.96424-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES, with low priority. This is a 4-line fix that corrects
wrong documentation in v7.3.6, applies cleanly, and carries no runtime
risk.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `docs: kernel-parameters:`. The verb is
  "don't mix", meaning correct a formatting/semantic mistake. Record:
  docs, correct, separate the size-suffix field from the build-option
  field for three boot parameters.
- **1.2 Tags.** Signed-off-by Randy Dunlap (author) and Jonathan Corbet
  (docs maintainer); Message-ID
  `20261003213508.96424-1-rdunlap@infradead.org`. There are no Reported-
  by, Tested-by, Reviewed-by, Fixes or Cc: stable tags.
- **1.3 Body.** The problem: for three options, the build/arch tag list
  (`X86,EARLY`) was placed inside the optional `[KMG]` size-suffix
  bracket. Record: the docs give the wrong format for three options. A
  reader can take `EARLY`/`X86` to be valid size suffixes. For
  `memmap=nn[KMG]!ss`, the real flag field shows `[KNL,X86]` and is
  missing `EARLY`. No version is mentioned.
- **1.4 Hidden bug fix?** No hidden code fix. It is an honest correction
  of wrong documentation.

## Phase 2: Diff

- **2.1** One file, `Documentation/admin-guide/kernel-parameters.txt`,
  +4/−4. It touches the entries `memmap=nn[KMG]!ss`, `mtrr_chunk_size=`
  and `mtrr_gran_size=`. Scope: single file, documentation only.
- **2.2**
  - `memmap=nn[KMG]!ss[KMG,EARLY]` plus `[KNL,X86]` becomes
    `memmap=nn[KMG]!ss[KMG]` plus `[KNL,X86,EARLY]`.
  - `mtrr_chunk_size=nn[KMG,X86,EARLY]` becomes `mtrr_chunk_size=nn[KMG]
    [X86,EARLY]`.
  - `mtrr_gran_size` gets the same change.
- **2.3** Category: incorrect documentation, so a docs fix. The
  corrected flags are accurate. All three are real early params in this
  tree: `early_param("memmap")` at `arch/x86/kernel/e820.c:1012`, and
  `mtrr_chunk_size` / `mtrr_gran_size` at
  `arch/x86/kernel/cpu/mtrr/cleanup.c:421,433`.
- **2.4** Obviously correct, with zero runtime regression risk. Nothing
  parses these bracket fields: `scripts/checkpatch.pl` only uses the
  file to check that a parameter name is documented.

## Phase 3: Git history

- **3.1 Blame.** The broken lines come from 600716592a3a6 ("doc: Add
  EARLY flag to early-parsed kernel boot parameters", Paul McKenney).
  That commit is absent from v6.8 and present in v6.9. Its diff turned
  `memmap=nn[KMG]!ss[KMG]` into `...[KMG,EARLY]`, and
  `mtrr_chunk_size=nn[KMG] [X86]` into `nn[KMG,X86,EARLY]`. The mistake
  has been in every tree since v6.9, including this one.
- **3.2** There is no Fixes: tag. In effect it fixes 600716592a3a6,
  which is in this tree.
- **3.3** Recent churn in the file is unrelated (memblock, amd-pstate,
  nvme-tcp doc updates). The commit is standalone, not part of a series.
- **3.4** Randy Dunlap is a long-time kernel-parameters/docs contributor
  (a41ac48a164a2, b4047e53adef9, eb38cc80b988a, …). The commit went in
  through the docs maintainer, Corbet.
- **3.5** No prerequisites.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds a single v1,
  https://patch.msgid.link/20261003213508.96424-1-rdunlap@infradead.org.
  The only reply is Jonathan Corbet's "Applied, thanks." (2026-10-14).
  No objections.
- **4.2** Cc list: Corbet, Shuah Khan, linux-doc, linux-mm, x86. The
  right people saw it.
- **4.3** There is no bug report.
- **4.4** It is a standalone single patch.
- **4.5** I did not find any stable-specific discussion, and nobody
  nominated it for stable.

## Phase 5: Semantic analysis

- **5.1–5.4** Not applicable, since no code changes. The documented
  parameters are reachable on the x86 boot command line:
  `parse_memmap_opt`, `parse_mtrr_chunk_size_opt` and
  `parse_mtrr_gran_size_opt` exist here.
- **5.5** The same mistake may exist in other entries, but this commit
  only fixes these three.

## Phase 6: This tree

- **6.1** The tree is v7.3.6. The three wrong lines are present at 3965,
  4277 and 4281, and the upstream commit b4f053ce51ee is not an ancestor
  of HEAD.
- **6.2** `git apply --check` passes cleanly, with only line offsets
  (+17 and +38).
- **6.3** No other fix for this is already here.

## Phase 7: Subsystem

Documentation for the admin guide, which every admin who sets x86 boot
parameters reads. Code criticality is not applicable. The file changes
often.

## Phase 8: Impact and risk

- **8.1** Users who read the docs for `memmap=...!`, `mtrr_chunk_size`
  or `mtrr_gran_size`.
- **8.2** No runtime trigger. The impact is someone misreading the
  documented parameter format.
- **8.3** Severity LOW: the docs are wrong, but no system misbehaves.
- **8.4** Small benefit (correct docs), essentially zero risk.

## Phase 9: Synthesis

- **For:** it fixes documentation that has been wrong in this tree since
  v6.9; the change is trivial and obviously correct; it applies cleanly;
  the docs maintainer applied it; it matches the "documentation fixes"
  exception with zero runtime risk.
- **Against:** the value is low and purely cosmetic for the reader. It
  fixes no runtime bug.
- **Stable rules checklist:**
  1. Correct: PASS.
  2. Real bug: PASS, but only as a documentation correctness bug.
  3. Important: FAIL on its own merits. It is admitted under the
     documentation exception.
  4. Small: PASS (4 lines).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **Exception category:** documentation fix (correcting wrong
  documentation).

The commit fixes a real documentation error that exists in this v7.3.6
tree, the change is trivial, and it falls under the documentation-fix
exception.

## Verification

- [Phase 1] Read the commit message: only the two SoBs and a Message-ID;
  no Fixes, Reported-by or Cc: stable.
- [Phase 2] `git show b4f053ce51ee`: 1 file, +4/−4, doc-only.
- [Phase 2] `git grep early_param`: memmap (`e820.c:1012`),
  mtrr_chunk_size (`cleanup.c:421`) and mtrr_gran_size (`cleanup.c:433`)
  are all early params here, so the EARLY flag is correct.
- [Phase 2] `git grep kernel-parameters` in scripts/tools: checkpatch
  only checks parameter names, so the bracket format has no tooling
  effect.
- [Phase 3] `git blame`: the broken lines come from 600716592a3a6. Its
  diff shows it introduced the mix-up. It is absent from v6.8 and
  present in v6.9.
- [Phase 3] `git log --author="Randy Dunlap"`: regular contributor to
  kernel-parameters.txt.
- [Phase 4] `b4 dig -a`: single v1 submission. `lei q` on the thread:
  Corbet's "Applied, thanks.", no other replies or objections.
- [Phase 6] `git describe HEAD`: v7.3.6. `git merge-base --is-ancestor`
  shows the upstream commit is not in the tree. The wrong lines are
  present. `git apply --check` succeeds with offsets.
- Not verified: I did not search the stable list for earlier discussion
  of this specific patch.

**YES**

 Documentation/admin-guide/kernel-parameters.txt | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 1205d617acd74..cae4e678bcff1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3960,8 +3960,8 @@ Kernel parameters
 			like Grub2, otherwise '$' and the following number
 			will be eaten.
 
-	memmap=nn[KMG]!ss[KMG,EARLY]
-			[KNL,X86] Mark specific memory as protected.
+	memmap=nn[KMG]!ss[KMG]
+			[KNL,X86,EARLY] Mark specific memory as protected.
 			Region of memory to be used, from ss to ss+nn.
 			The memory region may be marked as e820 type 12 (0xc)
 			and is NVDIMM or ADR memory.
@@ -4272,11 +4272,11 @@ Kernel parameters
 			Enable printing debug information related to MTRR
 			registers at boot time.
 
-	mtrr_chunk_size=nn[KMG,X86,EARLY]
+	mtrr_chunk_size=nn[KMG]		[X86,EARLY]
 			used for mtrr cleanup. It is largest continuous chunk
 			that could hold holes aka. UC entries.
 
-	mtrr_gran_size=nn[KMG,X86,EARLY]
+	mtrr_gran_size=nn[KMG]		[X86,EARLY]
 			Used for mtrr cleanup. It is granularity of mtrr block.
 			Default is 1.
 			Large value could prevent small alignment from
-- 
2.53.0

