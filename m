Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873739;
	b=xTIg5ONtpcTuztzFyT/8bnNWJGvXjNxJrmdRmX6/G6mCaT/hGl8rD9SNlIgocP/leQNN
	 dudUGV7NiKiu2vIACt1GwuQCglGuOCgmLw577FdwwWHOxO9d5B0eSvhYSIgcr1A5Y2e5N
	 WPWLT5IyQ5EGkSA/5C756vFr2tcNQR3Jj46EI0+2NMKqgCjU2hjuomKiJPYswyU4Tap3R
	 cE8T/7GIb6yuqZ60mjt93PF+Q74FgMJ73ZdEsQQifbPswa3lOwBtZH/Iq7Umh1nc4Cc51
	 8BnD+0i2ndtmfoH14Bw4ajWS8c/zoOto5GIyoWRbvwsWiGGUP1omPka+gQU4wfayTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wI1BTWZ0sdK5bhFHjqlE/1bm9SRTXuQOjQCKvAHSL8g=;
	b=0SaoM7OAyowD+b5gutzzm9s+Obk/lRWgPILvW1iUbqrKrfuj6E5kWgoJyeNfh0LJVrMK
	 rGC7VUNAteb3rQYyFs42K4vY5kD7Wqco1E0jdaKy80bQVZbh3yzm21IrdpOdpC3akfD70
	 cttk/izswL5sO8tJU+FhT4SjsiP+zuD23hGBbfSk1GccgA5mJr2VURyWM3enlwbZIp7j6
	 huUZHHZHGVNfSSGvWGzo3C/KxBLmJpizkE8Q1FAWjOvv6aumqgisMwACLcDJgHsuLv881
	 E5LU5WmZH5QB3Q7F2Tp6OYB57lfYmpDSui4W4BKB1JAh5sGj5Uztu2omUIpCCY3E0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuRQswzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488E5607FD6B;
	Mon, 21 Dec 2026 17:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuRQswzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213FD1F000DB;
	Mon, 21 Dec 2026 17:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873739;
	bh=wI1BTWZ0sdK5bhFHjqlE/1bm9SRTXuQOjQCKvAHSL8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TuRQswzhkRZykopqw0hO8SFjLUTH48UEse67ukkxRwKp2nyve9c8YtGgbHCHek1XA
	 erbte+WSovVnBEuGKNMaFZLTc372FJfdhuwkab0yVn3at1UIIAWudv+7djbz8y8I5P
	 2VdweLOHOrtmttCuqwkKQQm3CEXbF/ajrmY8uALeZlGcjWF+tYabOlj+vkrK5GTtFB
	 ZvhZTZa03oiMyljUHKM5y0qRKsTRC51hqPlFhSpsOQ+7mVs7+qjz6a3NdH2lsVkZoO
	 hG0elmSKljGqdeoLm3j+RA4qyRzg2dQ+ip5PRgafjlXTU5CMwWSXRe/93LwXgp1aQf
	 CnT7kyPqjm+Og==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Omkar Chandorkar <gotenksIN@aospa.co>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] smb: compress: relax trailing flags in chained decompression
Date: Mon, 21 Dec 2026 11:53:31 -0500
Message-ID: <20261221171316.1184659-296-sashal@kernel.org>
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

From: Omkar Chandorkar <gotenksIN@aospa.co>

[ Upstream commit ee495de59cd738892acfd13b4898c205465068e5 ]

In SMB 3.1.1, clients such as Windows 11 send chained compressed
write requests containing multiple payload segments (for example,
None + Pattern_V1) when transferring zero-heavy or compressible
files.

According to MS-SMB2 section 2.2.42.2.1, the first payload header in
a chained compression transform MUST have SMB2_COMPRESSION_FLAG_CHAINED
(0x0001) set. Trailing payload headers in the chain correspond to
subsequent payloads, where the specification defines
SMB2_COMPRESSION_FLAG_NONE (0x0000).

However, Windows clients do not always explicitly zero the 16-bit
Flags field on subsequent payload headers during chunk construction
(as described in MS-SMB2 section 3.1.4.4 step 2), leaving residual
bits in the Flags field.

smb_decompress_chained() currently enforces:
    (!first && flags != cpu_to_le16(SMB2_COMPRESSION_FLAG_NONE))
returning -EINVAL if any trailing payload has non-zero flags. When
this occurs during large file writes (such as copying VHDX files),
ksmbd breaks the connection receive loop and abruptly terminates
the TCP connection with ECONNRESET (-104), causing Windows clients to
fail with error 0x8007003B (ERROR_UNEXP_NET_ERR).

Fix this by relaxing the flags requirement on trailing payloads in
smb_decompress_chained(). Conforming chains still strictly require
SMB2_COMPRESSION_FLAG_CHAINED on the first payload header, but for
subsequent payloads, only reject headers that attempt to initiate an
invalid nested chain (SMB2_COMPRESSION_FLAG_CHAINED). All payload
lengths, decompression algorithms, and total uncompressed output sizes
continue to be strictly validated against the transform's
OriginalCompressedSegmentSize.

Assisted-by: OpenCode:gpt-6-astra
Signed-off-by: Omkar Chandorkar <gotenksIN@aospa.co>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "smb: compress: relax trailing flags in chained decompression"
go into v7.3.6? Yes.

**Tree:** v7.3.6 (`git describe HEAD` = `v7.3.6`; Makefile 7.3.6). The
mainline commit is `ee495de59cd73`, which went in during the v7.4 merge
window.

## Phase 1: Commit message

- **1.1** The subsystem is `smb: compress:` (common SMB2 compression,
  used by ksmbd). The verb is "relax". The commit stops rejecting
  chained compressed requests whose later payload headers have nonzero
  Flags.
  Record: [smb/compress] [relax] [accept stray Flags bits on trailing
  chained payloads].
- **1.2** Tags:
  - Assisted-by: OpenCode:gpt-6-astra
  - SoB: Omkar Chandorkar (author)
  - SoB: Namjae Jeon (ksmbd maintainer, who applied it)
  - No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable.
  Record: author plus maintainer SoB only.
- **1.3** The bug report and symptom:
  - Windows 11 sends chained compressed WRITEs (for example None +
    Pattern_V1) when copying zero-heavy or compressible files such as
    VHDX.
  - It leaves stray bits in the Flags field of the second and later
    payload headers.
  - `smb_decompress_chained()` requires Flags == NONE on those headers
    and returns -EINVAL.
  - ksmbd then drops the TCP connection (ECONNRESET), and the Windows
    copy fails with 0x8007003B.
  Record: interop failure that aborts file copies; reproduced on live
Windows 11 clients, according to the cover letter.
- **1.4** Record: this is a bug fix (a too-strict check rejects real
  client traffic and kills the connection), not a feature.

## Phase 2: Diff

- **2.1** One file, `fs/smb/common/compress/compress.c`, +11/-5, all
  inside `smb_decompress_chained()`. Record: single-function surgical
  change.
- **2.2** Before and after:
  - Before: the first payload had to be exactly CHAINED, and every later
    payload exactly NONE.
  - After: the first payload must still be exactly CHAINED; later
    payloads are rejected only if Flags == CHAINED.
  - Record: only the check on trailing payloads changes.
- **2.3** Record: logic/correctness bug. The validation is stricter than
  the main client's real behaviour.
- **2.4** Fix quality:
  - The trailing payload's Flags value is not used anywhere after the
    check.
  - Algorithm selection, the length and bounds checks in
    `smb_decompress_none/pattern/lz77_payload`, and the final
    `out_remaining` and `orig_size == dlen` checks are unchanged.
  - So loosening the check cannot widen any memory-safety surface.
  - Record: obviously safe, minimal regression risk.

## Phase 3: Git history

- **3.1** Record: `smb_decompress_chained()` came from `6234f50105fbb`
  ("smb: add common SMB2 compression transform helpers"), first in
  v7.2-rc1. Ksmbd decompression has had this strict check since it was
  introduced.
- **3.2** Record: no Fixes: tag. In effect the bug comes from
  `6234f50105fbb`, which is in this tree.
- **3.3** Mainline history after the helpers:
  - `0710dd08824a6`, `ba3afa8ccd154`, `ab88cb66cb002` and
    `6639b6928ba22` are all ancestors of v7.3.6.
  - `bc0e0f5ac1d7b` is not, and it is unrelated (WRITE stale data).
  - `git diff ee495de59cd73^ HEAD -- fs/smb/common/compress/` is empty,
    so the file here is identical to the patch's parent.
  - Record: no prerequisites; the patch is standalone.
- **3.4** Record: the author is an outside contributor (only these two
  ksmbd commits). The maintainer applied the patch.
- **3.5** Record: `git apply --check` succeeds on v7.3.6, so it applies
  cleanly.

## Phase 4: Mailing list

- **4.1** `b4 dig` traces the patch to v1 [PATCH v1 1/3] on 2026-09-19
  and v2 [PATCH v2 1/2] on 2026-09-20
  (`20260920053126.28654-2-gotenksIN@aospa.co`).
  - The committed version is v2.
  - The cover letter says the change was "verified against live Windows
    11 clients".
  - Namjae Jeon replied "Applied them to #ksmbd-for-next."
  - Record: no NAKs, concerns or stable discussion.
- **4.2** Record: Cc list was Namjae Jeon, Steve French, Sergey
  Senozhatsky, Tom Talpey, linux-cifs and linux-fsdevel; the right
  maintainers saw it.
- **4.3** Record: no separate bug report; the cover letter describes the
  reproduction (copying `.vhdx` files from Windows 11).
- **4.4** Record: patch 2/2 (FSCTL_PIPE_TRANSCEIVE, mainline
  `00aee99cf53b0`) touches only `smb2pdu.c` and is independent.
- **4.5** Record: the lei subject search returned only unrelated release
  and shortlog mails; I found no stable discussion of this patch.

## Phase 5: Code reach

- **5.1** Record: `smb_decompress_chained()` is the only function
  modified.
- **5.2** Call chain:
  - `smb_compression_decompress()` → `__ksmbd_decompress_request()`
    (`fs/smb/server/compress.c:69`).
  - That is reached from `ksmbd_decompress_request()` in the connection
    receive loop (`connection.c:799`) and from
    `ksmbd_decompress_work_request()`.
  - Record: the only caller is ksmbd's receive path.
- **5.3** Record: the callees are the per-payload decoders, which do all
  the bounds checking.
- **5.4** Failure path and trigger:
  - In `connection.c:799`, `if (ksmbd_decompress_request(conn)) break;`,
    so the connection is torn down.
  - Compression is negotiated whenever the client offers LZ77
    (`decode_compress_ctxt`, `smb2pdu.c:1710`), with no server-side opt-
    in.
  - Chained mode and Pattern_V1 are enabled when the client offers them.
  - Record: any Windows 11 client that negotiates chained compression
    and sends compressed writes reaches this path.
- **5.5** Record: no other copies of this check.

## Phase 6: This tree

- **6.1** Record: the buggy check is present verbatim in v7.3.6 at
  `compress.c` lines 133–139; the code dates from v7.2.
- **6.2** Record: applies cleanly.
- **6.3** Record: no other fix for this is in the tree, and mainline has
  no follow-up carrying `Fixes: ee495de59cd7`.

## Phase 7: Subsystem

- **7.1** Record: fs/smb ksmbd (in-kernel SMB server); IMPORTANT for
  users serving Windows clients.
- **7.2** Record: very active; SMB2 compression support is new (v7.2)
  and still settling.

## Phase 8: Impact and risk

- **8.1** Record: ksmbd servers with Windows 11 clients that negotiate
  compression.
- **8.2** Record: triggered by ordinary large or compressible file
  copies from Windows 11; a normal client is enough.
- **8.3** Record: the connection is reset and the copy fails. That is a
  MEDIUM-HIGH functional failure; there is no crash or memory-safety
  problem.
- **8.4** Record: benefit is real for an interop feature v7.3 already
  ships; risk is very low (5 lines changed, the value is otherwise
  unused, all length checks are kept).

## Phase 9: Synthesis

**For backporting:**
- The bug is in v7.3.6, and Windows 11 clients hit it in ordinary file
  copies, which break the connection.
- The fix is tiny and applies cleanly.
- The maintainer applied it, and the author says it was tested against
  live Windows 11 clients.

**Against:**
- No crash or security impact.
- The claim about Windows leaving stray bits cannot be checked
  independently.

**Unresolved:** whether Windows 11 compresses writes by default or only
with compression enabled. This does not change the outcome.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (reads correctly; author tested
on Windows 11) |
| 2. Fixes a real bug | PASS |
| 3. Important issue | PASS, as a real-world data-transfer failure in a
shipped feature (borderline on severity) |
| 4. Small and contained | PASS (+11/-5, one function) |
| 5. No new features | PASS |
| 6. Applies to this tree | PASS |

**Exception category:** none formally; this is effectively an interop
workaround for a Windows client quirk.

## Verification

- [Phase 1] Read the full commit message of `ee495de59cd73` on
  origin/master: no Fixes:/Reported-by:/Cc: stable; it has Assisted-by
  and the maintainer's SoB.
- [Phase 2] Read `smb_decompress_chained()` in v7.3.6: the old check is
  present, and Flags is not used after the check.
- [Phase 3] `git describe --contains 6234f50105fbb` gives
  v7.2-rc1~111^2~13, so the code predates v7.3.
- [Phase 3] `git merge-base --is-ancestor` shows `ba3afa8ccd154`,
  `ab88cb66cb002`, `6639b6928ba22` and `0710dd08824a6` are all in the
  tree; the compress diff against the patch's parent is empty.
- [Phase 3] `git apply --check` of the format-patch on v7.3.6 succeeds.
- [Phase 4] `b4 dig -a` found v1 and v2; the applied version is v2. `b4
  dig -m` thread: cover letter claims live Windows 11 testing, and the
  maintainer replied "Applied them to #ksmbd-for-next." with no
  objections.
- [Phase 5] `git grep` shows the only caller is
  `fs/smb/server/compress.c:69`; `connection.c:799` breaks the receive
  loop on failure.
- [Phase 5] `decode_compress_ctxt()` turns compression and chaining on
  whenever the client offers them; I saw no server-side config gate.
- [Phase 6] `git log ee495de59cd73..origin/master` shows no follow-up
  Fixes: for this commit.
- UNVERIFIED: that Windows 11 actually sets non-NONE, non-CHAINED Flags
  on trailing payloads. This rests on the author's live testing, which
  the maintainer accepted.
- UNVERIFIED: how often Windows 11 compresses writes by default.

This is a small, safe fix for a real failure in a feature v7.3 already
ships: Windows 11 clients get their connections reset during ordinary
file copies to ksmbd.

**YES**

 fs/smb/common/compress/compress.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/smb/common/compress/compress.c b/fs/smb/common/compress/compress.c
index a4123c8f1c0ab..4e5164b6dc333 100644
--- a/fs/smb/common/compress/compress.c
+++ b/fs/smb/common/compress/compress.c
@@ -130,12 +130,18 @@ static int smb_decompress_chained(__le16 alg, bool allow_chained,
 		len = le32_to_cpu(payload->Length);
 
 		/*
-		 * CHAINED marks only the first payload. Requiring NONE on every
-		 * later payload rejects ambiguous or independently chained data.
+		 * Conforming chains must set CHAINED on the first payload.
+		 * Windows 11 clients leave uninitialized residual bits in
+		 * Flags on subsequent payload headers. Only reject trailing
+		 * payloads that attempt to initiate an invalid nested chain.
 		 */
-		if ((first && flags != cpu_to_le16(SMB2_COMPRESSION_FLAG_CHAINED)) ||
-		    (!first && flags != cpu_to_le16(SMB2_COMPRESSION_FLAG_NONE)))
-			return -EINVAL;
+		if (first) {
+			if (flags != cpu_to_le16(SMB2_COMPRESSION_FLAG_CHAINED))
+				return -EINVAL;
+		} else {
+			if (flags == cpu_to_le16(SMB2_COMPRESSION_FLAG_CHAINED))
+				return -EINVAL;
+		}
 
 		src += SMB2_COMPRESSION_PAYLOAD_BASE_LEN;
 		remaining -= SMB2_COMPRESSION_PAYLOAD_BASE_LEN;
-- 
2.53.0

