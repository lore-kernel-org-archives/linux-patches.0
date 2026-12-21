Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873202;
	b=LKRyoj5KmfLRGlTdRMW0Od1n1BWTg6+CynwLKIK6TplafXKkWFTD4krxLtCffRnYrsVf
	 6DPiHkzNJ0lYVsVmBYHVLJCdnYaK9g8/O9RKJFidh6rPbJPrA8fsLqUmEW3F9dRpzED3b
	 caqMnBNGa323UXlFvCXeF4K3jxE0sa/SuERs6Go4sETHjdYI0GOaWsplGVZoNrpr7sME4
	 mE7FBkF4XH8eON0OGnqKKkUgKtbHiWDBnuiGROfO5eer8Nx/jkPWAW6lvFMCzfRMX+EhJ
	 vNujlsMIvKJB+8NQRZV+sWTRBc+1awt28rDacZ5qqft+tc9KCVQNg6GFGkeeGRYspZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xwpEngxidCjxbHmJfqRhvUjf3lr30rYrWerozBdkEKA=;
	b=DATEX0OyxFqRbii6Y60p0mThzA2R/MPkfKXZ7dePkHUdjOh+dCf9NEYsLyZHZffwXbE/
	 CUxHeBDdiBL8xcR3cD7vbDPt5BlRr/PryLyLJzv6rZxEEN6iEdroZ5UsKqiFjLv/c/EW1
	 Mi8jvu3MSOsHlDWl4Ftfk6OXlpjD3aKYSJ26kNf/bXl1SpBX7YkG0bJzs00MnUTIIW1AE
	 dA7ofprfYFhAa1mUjpVpfLE4o4kEc5nDv/38E9o5TA5GgIITSV5hToJfqABJfubpvOSNm
	 2MgvmOznzD8728g/3+MJeLqogGBMQEv0BlioQpiPXKutp31BApjS/gLuEJbxrsMkcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZaEhXqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B90606A688;
	Mon, 21 Dec 2026 17:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZaEhXqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3521F000DA;
	Mon, 21 Dec 2026 17:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873201;
	bh=xwpEngxidCjxbHmJfqRhvUjf3lr30rYrWerozBdkEKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OZaEhXqfmeDIxq5bT4ghNGMfjrYIAkWHIkXyo8eFoEMFycTMp5rGZWLAGr6xJjZnZ
	 PxTlYJJqBJB5Io79NRsN8TJEBeN5KrGicVKow8qD0l1SaBYvWW9v1om5I6QJJDDz/J
	 g3XabqR3kqF3b3U/OLAglVKcg88Nlk23dPBMwIHt1Xa9XX0wR8U6rv3SrU4GVq1iP3
	 hZxzEfBFlD2bnEJY+RTPueR4OgGPY9HEBBCi7YVDGnBGoIWruKIknC3c4z/+GlA+g0
	 gAo9q0ryyWa9RAcL0AA60Qp3EgboUb5rKNtG8Dt1j7t6+YpLMRW009FNrQNSMKxb/o
	 Veml9e/8uCGvg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ksmbd: doc: update RDMA feature support status
Date: Mon, 21 Dec 2026 11:48:38 -0500
Message-ID: <20261221171316.1184659-3-sashal@kernel.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 9d390dca544f0d40066b7dd8f859198ea3cd1299 ]

ksmbd supports SMB3 encryption over RDMA, while signing over RDMA is
still under development. Update the feature status table accordingly.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting it (**YES**). It's a two-line doc change, and in
v7.3.6 the current table line is wrong. RDMA encryption support landed
in v7.3 itself, but the doc still says "Signing/Encryption over RDMA:
Planned for future". The patch corrects that, and it applies cleanly to
this tree.

## Phase 1: Commit message
- **1.1** Record: subsystem `ksmbd: doc:`; verb "update"; it makes the
  RDMA feature-status table match what the code does.
- **1.2** Record: the only tag is `Signed-off-by: Namjae Jeon` (ksmbd
  maintainer). There is no Fixes:, Reported-by:, Reviewed-by:, Tested-
  by:, Link: or Cc: stable.
- **1.3** Record: the message says ksmbd supports SMB3 encryption over
  RDMA, while signing over RDMA is still under development. The table
  currently says both are "Planned for future", so the doc understates
  what the code does. There is no runtime bug.
- **1.4** Record: this is not a hidden code fix. It only corrects
  documentation.

## Phase 2: Diff
- **2.1** Record: `Documentation/filesystems/smb/ksmbd.rst`, +2/−1, one
  table row in the feature-status table. No code is touched.
- **2.2** Record: the row "Signing/Encryption over RDMA — Planned for
  future" becomes "Signing over RDMA — Under development" plus
  "Encryption over RDMA — Supported".
- **2.3** Record: documentation correction (exception category 5).
- **2.4** Record: there is no runtime regression risk. The RST table
  column widths are kept: the new labels are padded to the same
  30-character column as the old one.

## Phase 3: Git history
- **3.1** Record: the stale row came in with earlier feature-status doc
  commits (fdfd6dde43286, 23aa1873ce0a3). Encryption over RDMA was added
  by 05c978948ea55 "ksmbd: add SMB Direct RDMA encryption transform",
  and `git merge-base --is-ancestor 05c978948ea55 v7.3` confirms that
  commit is in v7.3. So the doc has been wrong from v7.3 on.
- **3.2** Record: no Fixes: tag. The matching code commit is
  05c978948ea55, and it is in this tree.
- **3.3** Record: the upstream commit is 9d390dca544f0. Patch 1/2 of the
  same series (6d24754c9154a, "update SMB3 multichannel support status")
  is a separate hunk, and this patch does not depend on it. A later doc
  commit, 6376f62089fc2, only builds on top of this one.
- **3.4** Record: the author, Namjae Jeon, is the ksmbd maintainer and
  also wrote the RDMA encryption code.
- **3.5** Record: there are no prerequisites. `git apply --check`
  succeeds on v7.3.6 with a one-line offset, because patch 1/2 is absent
  here.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` found the posting as `[PATCH 2/2] ksmbd: doc:
  update RDMA feature support status` (https://patch.msgid.link/20260824
  114405.8108-2-linkinjeon@kernel.org). The thread contains only the two
  patches and no replies.
- **4.2–4.5** Record: there was no review discussion, no NAK and no
  stable discussion. This is expected for a maintainer's own doc patch.
  I did not search for a separate bug report because none exists.

## Phase 5: Code check
- **5.1–5.4** Record: no functions are changed, so there are no callers
  to trace. I checked that the doc claim holds in this tree:
  - `decode_rdma_ctx()` (`fs/smb/server/smb2pdu.c:1818`) accepts only
    `SMB2_RDMA_TRANSFORM_ENCRYPTION`.
  - `build_rdma_ctx()` advertises encryption or NONE.
  - `SMB2_RDMA_TRANSFORM_SIGNING` is defined in
    `fs/smb/common/smb2pdu.h`, but no `fs/smb/server/*.c` file
    references it.

  So for v7.3.6, "Encryption: Supported, Signing: Under development" is
accurate.
- **5.5** Record: not applicable.

## Phase 6: This tree
- **6.1** Record: `git describe HEAD` gives v7.3.6. Line 116 of the doc
  still reads "Signing/Encryption over RDMA   Planned for future.",
  which is wrong here.
- **6.2** Record: the patch applies cleanly (one-line offset).
- **6.3** Record: there are no ksmbd server RDMA commits between v7.3
  and v7.4-rc5 (`git log -i --grep=rdma v7.3..origin/master --
  fs/smb/server` is empty). Mainline and 7.3.y have the same RDMA
  feature set, so the mainline doc text fits this tree exactly.

## Phase 7: Subsystem
- **7.1** Record: ksmbd documentation (fs/smb). Peripheral, since it is
  doc-only.
- **7.2** Record: ksmbd is under active development, and the doc has
  lagged behind the code.

## Phase 8: Impact and risk
- **8.1–8.3** Record: this affects ksmbd admins deciding whether to rely
  on SMB Direct with encryption. As things stand, the 7.3.y docs wrongly
  say the feature does not exist. Severity is LOW, since nothing breaks
  at runtime.
- **8.4** Record: the benefit is small but real: accurate docs for a
  feature that ships in 7.3.y. The risk is zero, as nothing outside
  Documentation/ changes.

## Phase 9: Synthesis
- **For:** it is a documentation fix (an explicitly allowed category);
  the doc is factually wrong in this tree; the code it describes is in
  v7.3 and unchanged since; it applies cleanly; there is no runtime
  risk.
- **Against:** no functional bug is fixed; it is a status update rather
  than a crash fix.
- **Unresolved:** none that affects the verdict.

Stable rules checklist:
1. Obviously correct and tested: PASS. The claim matches the v7.3.6
   code.
2. Fixes a real issue: PASS. Inaccurate docs in this tree.
3. Important: FAIL in the strict sense, but doc fixes are an allowed
   exception.
4. Small: PASS (+2/−1).
5. No new features or APIs: PASS.
6. Applies here: PASS.

**9.3** Exception category: documentation fix. **9.4** The decision is
YES: it fixes documentation that is wrong in 7.3.y at no risk.

## Verification
- [Phase 1] Read the commit message: only Namjae Jeon's SoB is present.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git merge-base --is-ancestor 05c978948ea55 v7.3` succeeds,
  so the RDMA encryption transform is in the base release.
- [Phase 3] `git log --grep` on origin/master found the upstream commit
  9d390dca544f0 (2026-08-23), plus sibling 6d24754c9154a and follow-up
  6376f62089fc2.
- [Phase 4] `b4 dig -c 9d390dca544f0` found the posting as patch 2/2;
  the downloaded mbox has two messages and no replies.
- [Phase 5] Grepped `smb2pdu.c` and `common/smb2pdu.h`: only the
  ENCRYPTION transform is negotiated; nothing in `fs/smb/server`
  references SIGNING.
- [Phase 6] `sed` of the doc shows line 116 still says "Planned for
  future"; `git apply --check` succeeds with a one-line offset.
- [Phase 6] No ksmbd server RDMA commits exist between v7.3 and
  origin/master (v7.4-rc5).

**YES**

 Documentation/filesystems/smb/ksmbd.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/smb/ksmbd.rst b/Documentation/filesystems/smb/ksmbd.rst
index 050af25d5339b..2425f321f5b7c 100644
--- a/Documentation/filesystems/smb/ksmbd.rst
+++ b/Documentation/filesystems/smb/ksmbd.rst
@@ -112,7 +112,8 @@ ksmbd/nfsd interoperability    Planned for future. The features that ksmbd
                                support are Leases, Notify, ACLs and Share modes.
 SMB3.1.1 Compression           Supported.
 SMB3.1.1 over QUIC             Planned for future.
-Signing/Encryption over RDMA   Planned for future.
+Signing over RDMA              Under development.
+Encryption over RDMA           Supported.
 SMB3.1.1 GMAC signing support  Planned for future.
 ============================== =================================================
 
-- 
2.53.0

