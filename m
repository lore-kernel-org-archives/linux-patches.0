Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874675;
	b=CWezFSCBruzDhFUtQkXcRelCqTbmINTILIX86jIwhS2TH64BSE0PuNlDx90dEpz7iGhm
	 H+WAG5YSzxw2OhrYZ5J9qEQES5OkJhTdYPx5VYDaJD2oSsM7UA2HDAKF2+oSn1VCsXNfu
	 OSXeuqLlmMf0jMoV86pjErb17iiM5DXmWV47jZr4YqM16bHn2SEeChNlVQqFkZ/yPPcA3
	 t54v313MnBQOA//1s2hH3Qjl3ROsiONNebCGTthumzxLNmANCrL0BtHuIw93cjH1WJaUE
	 SakUCIprLOIpwPj5K/vSgVury1MJOAyfEsba8D7TE/RRazDvwModxkzawUVbBmcDsIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=e5liJaojXf01K+GFMdOu6WI8tmIWKsw4VKWWu9PAON8=;
	b=DgEFs4ueaXRHeWDmM9bWjIeJZRwas96wOfy8I/xVLBIfe9vARqGBJyOq4cOZmVRDVSjb
	 AiHUd/Rj3YKHUOnAupn+SFjEtDEMRTylaHqVFbMd5QJ6YLb/fzrwDYVcBiq6wo0WwEDp6
	 gZAchDIldLAQovGUcDFvOXEJZlDF8zIoPg3SXoas6xavHFFirCbcv794tKHYSahLszhCq
	 ZecLRm3J5GhhwacsWibMNAbUY0uxK6EmZSsPD2S+nJwQAAfNyj4zAXHuE4FAqD1/xrUDQ
	 nt6nDhjHf+KYyC0A2kjkuln9n9yXBG8xXrLBwWJq7qZYrrN77h/U7Caj9ZhY9Oeojog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk970qYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37209606F671;
	Mon, 21 Dec 2026 17:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk970qYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F9F1F000DB;
	Mon, 21 Dec 2026 17:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874675;
	bh=e5liJaojXf01K+GFMdOu6WI8tmIWKsw4VKWWu9PAON8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tk970qYX3t+Hnhoa/opsrDibclDPNVjo5oMbKgchOpwxQKvZzPtvR7CTvcPdfqpCQ
	 BefGsESF4taII/lrteGNsLAde+i72+UXldX5Se6DZT2FKWwqt5tDTmaONzPkFGIUjD
	 SSTXTZffkTzwonBL5NWiffPoWk7J+SH8jRZEZIHJvo1qLUijVdqubtvtXmwP74TvsU
	 cwAWD+6emGxgUtfPp8EKgepWuPUrn2Gk401e9aL8KXwGAdWj4c8MTDkVZ3rZB8hX+8
	 ahuguoNNG/OwpujttAUxjXwZMLi6LFUw8P8e6rxOWUeIi8WXaSogBCfPTSG/N8HccA
	 pemL86KbHjlPg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] smb/server: align partial normalized name responses to UTF-16
Date: Mon, 21 Dec 2026 12:01:55 -0500
Message-ID: <20261221171316.1184659-800-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

[ Upstream commit dc0d85aa54175421581d5120c295aff1c92f6743 ]

See MS-FSA 2.1.5.12.30.

Set AvailableNameLength to
BlockAlignTruncate((OutputBufferSize -
                    FieldOffset(FILE_NAME_INFORMATION.FileName)), 2).

Link: https://lore.kernel.org/linux-cifs/ebb45fdd-76f0-4d92-9899-13ecdaea555c@chenxiaosong.com/
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The commit only matters to clients that send an odd output-buffer length
for FileNormalizedNameInformation. It is a five-line, zero-risk spec fix
that completes a partial-response fix already in 7.3.y, and it applies
cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Record: [smb/server (ksmbd)] [verb "align"] Round
  partial FileNormalizedNameInformation responses down to a whole number
  of UTF-16 code units.
- **1.2 Tags.** Record: one `Link:` to the linux-cifs review of
  f4fafaf02174c ("ksmbd: fix partial normalized name responses"), SoBs
  from ChenXiaoSong (author) and Namjae Jeon (ksmbd maintainer). There
  is no Reported-by, Tested-by or Reviewed-by tag, no Fixes and no Cc:
  stable.
- **1.3 Body.** Record: it cites MS-FSA 2.1.5.12.30, which says
  AvailableNameLength = BlockAlignTruncate(OutputBufferSize -
  FieldOffset(FileName), 2). It names no symptom and no reproducer. The
  defect is a protocol violation: the server returns half a UTF-16
  character.
- **1.4 Hidden fix?** Record: yes, a small correctness fix. With an odd
  client buffer length, ksmbd sends an odd-length truncated name.

## Phase 2: Diff

- **2.1 Inventory.** Record: one file, `fs/smb/server/smb2pdu.c`, +5/-4.
  It changes `smb2_get_info_file()` and adds `#include <linux/math.h>`.
  It is a single-function surgical change.
- **2.2 Flow.** Record:
  - Before: `buffer_check_err(le32_to_cpu(req->OutputBufferLength),
    fixed_len, rsp)`. If the request is shorter than the full response,
    it sets STATUS_BUFFER_OVERFLOW and OutputBufferLength = the raw
    request length, which can be odd.
  - After: for FILE_NORMALIZED_NAME_INFORMATION only, the request length
    is rounded down to a multiple of 2 before that call.
- **2.3 Mechanism.** Record: logic/protocol-conformance bug. Example:
  the client asks for 9 bytes and the name is "a.txt". The full output
  is 4 + 10 = 14 bytes, and the client gets 9 bytes: FileNameLength plus
  2.5 UTF-16 units. After the fix it gets 8 bytes.
- **2.4 Quality.** Record: obviously correct with no regression path.
  - The full output is always 4 + 2n bytes, which is even. When the
    request length is at least the full size, rounding down cannot drop
    it below that size, so complete responses are unchanged.
  - The fixed size (8) is even, so rounding cannot turn an accepted
    length into STATUS_INFO_LENGTH_MISMATCH.
  - Only odd partial lengths change.

## Phase 3: Git history

- **3.1 Blame.** Record: the `fixed_len` switch came from 6b8b79226bc3e
  ("ksmbd: fix partial file information responses", v7.3 merge window).
  The normalized-name case came from f4fafaf02174c (v7.3-rc4).
  - Before f4fafaf, a short buffer for this class got
    STATUS_INFO_LENGTH_MISMATCH and no data, so the odd-truncation case
    could not happen.
  - The bug therefore exists only from v7.3 on, and v7.3.6 has it.
- **3.2 Fixes tag.** Record: none. The commit's `Link:` points at the
  review of f4fafaf, where ChenXiaoSong proposed exactly this hunk.
  f4fafaf itself fixed a report from a Windows user (Mobin Aydinfar) and
  is in this tree.
- **3.3 File history.** Record: it is patch 2/3 of the series
  "smb/server: fix some bugs in file name information handling".
  - Patch 1/3 (e8486c5cfbdd0, trailing period in short names) is already
    in 7.3.y as 243a1dbe3fffa.
  - Patch 3/3 is a struct rename and is not needed.
  - 7.3.y also carries the analogous stream-info alignment fix
    ad21c227c49fd (upstream 206fc30f71b0).
- **3.4 Author.** Record: ChenXiaoSong is a regular ksmbd and cifs
  contributor. Namjae Jeon, the maintainer, applied the patch.
- **3.5 Dependencies.** Record: none. `round_down` exists at
  `include/linux/math.h:35`. The new local `req_output_len` does not
  clash with the same-named local in `get_file_stream_info()`, because
  that one is in a different function.

## Phase 4: Mailing list

- **4.1 Thread.** Record: b4 found the submission as
  20260915064657.110687-3-chenxiaosong@chenxiaosong.com, v1 only,
  applied unchanged.
  - Namjae asked whether FILE_ALTERNATE_NAME_INFORMATION needs the same
    alignment. ChenXiaoSong answered that MS-FSA 2.1.5.12.4 sets no
    alignment requirement for it.
  - Namjae applied all three patches to ksmbd-for-next. There was no
    NAK.
- **4.2 Reviewers.** Record: the ksmbd maintainer took part in the
  thread and applied the patch.
- **4.3 Bug report.** Record: none for this specific issue. It came out
  of spec review during the review of f4fafaf.
- **4.4 Series.** Record: covered in 3.3; this patch stands alone.
- **4.5 Stable discussion.** Record: UNVERIFIED. The lei search on lore
  timed out.

## Phase 5: Code semantics

- **5.1 Functions.** Record: `smb2_get_info_file()`.
- **5.2 Callers.** Record: `smb2_query_info()` calls it for an SMB2
  QUERY_INFO request of type FILE.
- **5.3 Callees.** Record: `get_file_normalized_name_info()` (SMB 3.1.1
  only) builds the full UTF-16 name; `buffer_check_err()` sets the
  truncation length and status.
- **5.4 Reachability.** Record: any authenticated SMB 3.1.1 client
  controls OutputBufferLength.
- **5.5 Similar patterns.** Record: only this class is aligned, by
  design. The alternate-name class was deliberately left unaligned per
  the thread.

## Phase 6: Local tree (v7.3.6)

- **6.1 Buggy code present?** Record: yes,
  `fs/smb/server/smb2pdu.c:7638-7656`.
- **6.2 Backport difficulty.** Record: applies cleanly. `git apply
  --check` passed with only a 312-line offset.
- **6.3 Related fixes already here?** Record: none for this issue.
  Sibling fixes 243a1dbe3fffa and ad21c227c49fd are present.

## Phase 7: Subsystem

- **7.1** Record: ksmbd, the in-kernel SMB server. Criticality IMPORTANT
  for users who run it.
- **7.2** Record: very active. Dozens of ksmbd fixes have gone into
  7.3.y since v7.3.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: ksmbd users with SMB 3.1.1 clients
  querying FileNormalizedNameInformation.
- **8.2 Trigger.** Record: a client sends an odd buffer length that is
  too small for the full name. That is unusual; whether Windows clients
  ever send one is UNVERIFIED.
- **8.3 Severity.** Record: LOW. The client receives a malformed, spec-
  violating partial name. There is no memory-safety issue: the pinned
  length stays within the response, and compound responses are re-
  aligned elsewhere.
- **8.4 Risk/benefit.** Record: low benefit, near-zero risk. Behaviour
  only changes for odd partial lengths.

## Phase 9: Synthesis

**For:**
- It fixes a protocol violation in behaviour that first appeared in this
  release line (f4fafaf, v7.3-rc4).
- It is the spec-mandated completion of f4fafaf, which was fixed for a
  real Windows user and is in this tree.
- 7.3.y already carries patch 1/3 of the same series and the analogous
  stream-info alignment fix.
- It is five lines, applies cleanly, and the maintainer applied it.

**Against:**
- Low severity, with no user report for the odd-length case.

**Unresolved:**
- Whether any real client sends odd lengths.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug: PASS, but minor (spec violation).
3. Important: borderline, LOW severity.
4. Small: PASS (+5/-4).
5. No new feature: PASS.
6. Applies to the local tree: PASS.

**Exception category:** none.

**Decision:** the low severity is the only real argument against it. It
closes the last spec gap in the partial-response logic that 7.3
introduced, and the patch cannot change any response a client currently
receives correctly.

## Verification

- [Phase 1] Read the upstream commit dc0d85aa54175 (in origin/master,
  v7.4 merge window): the only tags are Link: and two SoBs.
- [Phase 2] Read the local `buffer_check_err()` (`smb2pdu.c:6583`) and
  `get_file_normalized_name_info()` (`smb2pdu.c:7094`). The full output
  is 4 + 2n bytes, and the fixed size is 8 (`smb2pdu.h:215`).
- [Phase 3] git blame: the switch block comes from 6b8b79226bc3e and
  f4fafaf02174c. Both are ancestors of v7.3; f4fafaf is v7.3-rc4. The
  parent of 6b8b792 shows no partial response for this class.
- [Phase 3] Patch 1/3 is in 7.3.y as 243a1dbe3fffa; the upstream
  e8486c5cfbdd0 is not an ancestor of HEAD. No mainline commit
  references dc0d85aa5417.
- [Phase 4] `b4 dig -a` plus `b4 mbox` of the series and of the Link:
  thread: v1 applied as-is, the alternate-name question was answered,
  and Namjae applied the series. No NAK.
- [Phase 4] UNVERIFIED: the lore/stable search via lei timed out.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` succeeded
  (offset 312). `round_down` is present in `include/linux/math.h`.
- [Phase 8] Worked through the 9-byte example by hand against the local
  code: before the fix the client gets 9 bytes (half a code unit); after
  the fix it gets 8.
- UNVERIFIED: real-world clients sending odd OutputBufferLength for this
  class.
- Not compiled. The change only uses an existing macro on unchanged
  context.

**YES**

 fs/smb/server/smb2pdu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 74fc9e610fe55..b0f996f630135 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -16,6 +16,7 @@
 #include <linux/mount.h>
 #include <linux/filelock.h>
 #include <linux/fileattr.h>
+#include <linux/math.h>
 #include <linux/timekeeping.h>
 #include <linux/unaligned.h>
 
@@ -7572,7 +7573,7 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 	struct ksmbd_file *fp;
 	int fileinfoclass = 0;
 	int rc = 0;
-	unsigned int fixed_len;
+	unsigned int fixed_len, req_output_len;
 	unsigned int id = KSMBD_NO_FID, pid = KSMBD_NO_FID;
 
 	if (test_share_config_flag(work->tcon->share_conf,
@@ -7679,6 +7680,7 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 		rc = -EOPNOTSUPP;
 	}
 	if (!rc) {
+		req_output_len = le32_to_cpu(req->OutputBufferLength);
 		fixed_len = le32_to_cpu(rsp->OutputBufferLength);
 		switch (fileinfoclass) {
 		case FILE_ALL_INFORMATION:
@@ -7689,14 +7691,13 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 			break;
 		case FILE_NORMALIZED_NAME_INFORMATION:
 			fixed_len = FILE_NORMALIZED_NAME_INFORMATION_SIZE;
+			req_output_len = round_down(req_output_len, 2);
 			break;
 		case FILE_STREAM_INFORMATION:
 			fixed_len = FILE_STREAM_INFORMATION_SIZE;
 			break;
 		}
-		rc = buffer_check_err(le32_to_cpu(req->OutputBufferLength),
-				      fixed_len,
-				      rsp);
+		rc = buffer_check_err(req_output_len, fixed_len, rsp);
 	}
 	ksmbd_fd_put(work, fp);
 
-- 
2.53.0

