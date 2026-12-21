Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874751;
	b=Hz4wOBNVOhCbnabUQ01w2WXwUi6WBD2soL4pgW3HQkmFBX5a4bdGi0ahFGYcZNle681z
	 iybkV6L1N28edkT9AvgySqdVAPIqaFtVHa5lqn+m8KrXDqZMr5cfcvhB7HO2OKl/AiyQ0
	 7idrWh7wtgXDdE3QzSttOc/BZAHAvDmlGDunngxuikPbDIzHVoweAWbyWbBYI9lLsnM+J
	 KLBvbsUVyjJBw19LYGsSMKcIdChSWyT+KaVmKurCNvqUXyISoqIVl4o8hMAL+ZQESftzD
	 EIln4B+AsR3AIc5I6rRoBL2ew+/vzQLLHQPSxO0RnJzXc5JUdLvAUpuO02EkZCsYIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BLLhNZrdU23ZBCZdgoWVOIElrv5wl4IOk3ZRrseUZwo=;
	b=D5Poc0negHM1GqXsoc9PJLJvUvplt+LVw5d3Y0Cdj6tR9sk71eXRVmwrqEryquO5zOPC
	 nDyDZmI5JYfOx1iBajVTd7z7iFj7fcF/BW+C6MrZUt5Q/Zr2eRV6g+ARx6HX1RQBFGeRO
	 CstCNvRbz+R5Bjc81+3mil2Q9Lnw4kneoo2Ftv8wxjmW7vUrcElkzbI0+KVnyJ6lb1OfB
	 50Y9/7cpIog6CqHJG+6OITDrMi8ODUW5JFVrWMg2bQE1lq0FvRlPm3H/xV/bPKmbA3zFR
	 +EiDKxhAxLVxcmS4vuhgDaGYSUA9hE/aNyQOTk/facchMPx5YqTDwMIDUlG1/gXjCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWUBiXAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16528614492E;
	Mon, 21 Dec 2026 17:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWUBiXAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36DB1F008B3;
	Mon, 21 Dec 2026 17:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874750;
	bh=BLLhNZrdU23ZBCZdgoWVOIElrv5wl4IOk3ZRrseUZwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FWUBiXAc8N80Zzio687btARGtIWyMM1Ybps2QnbaGD13v6APUKv+JGKA4ptrv6/hr
	 RXaPtftt0VAqjhUzJ1Hr6Y1y42PL3IFzZnIzC7lG/50DkpsYFjSS58pJo4Sh6ljXQd
	 QzkJmqtWALwHh/mcpWpKYTPGF4KK8LsRlqeQguQVZreConxH7Oqd/rL2QQTEdUyy1w
	 YfTcrHfMOLwTcPlLACGhCNYPUlSvZ7ercoG0MZJGUgWLHbRb20VjOGZ7VvOoRdyOh+
	 YazVKbugmE/sEAD9vFz0Bodsw6tkWqQsf0k9e+Eizrw1ewG1t2tRJQ+AIeeO+LKKIU
	 SZ02mDOiQxJ9Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ksmbd: use requested mode in POSIX creates
Date: Mon, 21 Dec 2026 12:02:35 -0500
Message-ID: <20261221171316.1184659-840-sashal@kernel.org>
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

[ Upstream commit 2cddef9fab171a76ab14dce7a05e95a9735213d6 ]

The share mode helpers treat a requested POSIX mode of zero as an
unspecified mode, replacing it with the share's default permissions.

Use the requested mode, including zero, before applying the share masks
and forced modes. Pass an explicit default-mode sentinel for non-POSIX
creates to keep their existing mode selection.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ksmbd: use requested mode in POSIX creates — backport analysis for
v7.3.6

Upstream commit is 2cddef9fab171, merged in the v7.4 cycle. The local
tree is v7.3.6. My recommendation is YES, with low confidence: the fix
is small and correct, but the bug is mild, the trigger is uncommon, and
I couldn't read the lore thread.

## Phase 1: Commit message

- **1.1** Subsystem is `ksmbd` (fs/smb/server). The verb is "use",
  meaning "use the requested mode". Intent: stop treating a requested
  POSIX mode of 0 as "unspecified".
- **1.2** The only tag is the author's Signed-off-by: (Namjae Jeon, the
  ksmbd maintainer). There is no Fixes:, Reported-by:, Link:, Reviewed-
  by: or Tested-by:.
- **1.3** The bug: when an SMB3.1.1 POSIX client asks to create a file
  or directory with mode 0, ksmbd uses the share's default
  `create_mask`/`directory_mask` instead. The new object ends up with
  wider permissions than the client asked for. Non-POSIX creates are
  meant to keep their current behavior.
- **1.4** This is a semantic fix for a permission-widening bug, though
  the message doesn't say "fix".

## Phase 2: Diff

- **2.1** 3 lines added and 3 removed across 2 files.
  `share_config_create_mode()` and `share_config_directory_mode()` drop
  `posix_mode ?: (umode_t)-1`. In `smb2_open()`, the `smb2_creat()` call
  now passes `posix_ctxt ? posix_mode : (umode_t)-1`. It is a surgical
  change.
- **2.2** Before, mode 0 from either path became -1, so the share mask
  decided the mode. After:
  - POSIX creates use the requested mode, including 0, then the mask and
    forced bits are applied.
  - Non-POSIX creates pass -1. Since -1 & mask = mask, they behave
    exactly as before.
  - POSIX creates with a non-zero mode are unchanged.
- **2.3** This is a logic fix: a "0 means unset" sentinel collides with
  a valid POSIX mode value. The only behavior that changes is a POSIX
  create context with Mode == 0.
- **2.4** The fix is obviously correct. One narrow regression path,
  covered in 5.4, comes from the Linux client sending Mode 0 when it
  means "don't care".

## Phase 3: Git history

- **3.1** The `?: -1` form came from 65656f5242e50 ("fix force create
  mode", v6.6, in this tree). The older code also treated `!posix_mode`
  as unspecified, back to the original cifsd import (e2f34481b24db). So
  the bug has existed since ksmbd was merged. The `posix_mode` parsing
  in smb2_open was last touched by dc3e0f17f7455 (2025).
- **3.2** There is no Fixes: tag. The relevant origin, 65656f5242e50, is
  in the tree.
- **3.3** Namjae sent this alongside other POSIX-extension fixes:
  47fadce958a6f "validate POSIX create contexts" and 1b77c97c74beb
  "enforce POSIX append-only writes". Neither is in this tree, and
  neither is a prerequisite. In the local tree `posix_ctxt` is set under
  the same `tcon->posix_extensions` condition the fix relies on.
- **3.4** The author is the ksmbd maintainer.
- **3.5** No dependencies. `git apply --check` of the upstream patch
  succeeds on v7.3.6 (hunk at offset +162). The missing O_APPEND lines
  from 1b77c97c74beb sit outside the hunk's context.

## Phase 4: Mailing list

- `b4 dig -c` failed because lore returned server errors. A direct lore
  query returned 403, and a `lei q` attempt timed out with a bogus
  result.
- **UNVERIFIED:** review discussion, other revisions, and any stable
  nomination.

## Phase 5: Code semantics

- **5.1/5.2** The helpers have one caller, `smb2_creat()`, which is
  called only from `smb2_open()` (smb2pdu.c:4915). That runs on every
  SMB2 CREATE that creates a new object.
- **5.3** `ksmbd_vfs_create()` and `ksmbd_vfs_mkdir()` OR in S_IFREG or
  S_IFDIR and call `vfs_create()` or `vfs_mkdir()`.
- **5.4** Reachability and interop with the Linux client (fs/smb/client,
  same tree):
  - Creates through `cifs_do_create`, mkdir and symlink send the real
    mode or ACL_NO_MODE (0xFFFF), so they are unaffected.
  - `cifs_nt_open()` (file.c:603) leaves `.mode` at 0 but may use
    FILE_OPEN_IF, FILE_CREATE or FILE_OVERWRITE_IF. Under POSIX
    extensions it therefore sends Mode 0 for an O_CREAT open on a
    positive dentry.
  - That only creates a file if the file was deleted on the server
    between client revalidation and the open, which is a narrow race.
    After the fix, that file would get mode 0 plus any forced bits
    instead of create_mask. That is a narrow new risk.
- **5.5** No sibling instances. Only these two helpers have the
  sentinel.

## Phase 6: Local tree

- **6.1** The buggy code is present (share_config.h:48 and :57,
  smb2pdu.c:4916). The tree is v7.3.6.
- **6.2** Applies cleanly.
- **6.3** No equivalent fix is in the tree (`git log --grep` on
  fs/smb/server is empty). No upstream commit cites 2cddef9fab17 as a
  Fixes: target.

## Phase 7: Subsystem

- **7.1** fs/smb/server (ksmbd), an in-kernel SMB server. Importance:
  IMPORTANT.
- **7.2** Very active, with a stream of hardening fixes going to stable.

## Phase 8: Impact and risk

- **8.1** Affects ksmbd servers whose shares have POSIX extensions
  enabled, accessed by SMB3.1.1 POSIX clients.
- **8.2** Trigger: a client creates a file or directory with mode 0, for
  example `open(O_CREAT, 0)`-style lock files or `mkdir(p, 0)`. An
  authenticated client can trigger it; it is uncommon but legitimate.
- **8.3** The created object gets the share default mask instead of 000.
  A file the creator meant to be inaccessible can end up readable by
  group or others on the server. I recall ksmbd-tools' default create
  mask is 0744, but I didn't verify it. Severity: LOW to MEDIUM. This is
  permission correctness with a mild information-exposure angle, not a
  crash or corruption.
- **8.4** Benefit is low to moderate. Risk is very low: 3 lines, non-
  POSIX behavior provably identical, and only the client race above
  changes outcome.

## Phase 9: Synthesis

**For:**
- Real permission-semantics bug present since ksmbd was merged.
- Written by the maintainer.
- Tiny and obviously correct; non-POSIX behavior is preserved exactly.
- Applies cleanly with no dependencies.

**Against:**
- No report, no Fixes: tag, uncommon trigger, modest severity.
- The narrow Linux-client race described in 5.4.
- The lore review couldn't be checked.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug: PASS (requested mode not honored).
3. Important: borderline PASS. Wider permissions than requested on a
   network file server have security relevance.
4. Small: PASS (3 lines).
5. No new features: PASS.
6. Applies: PASS (verified).

No exception category applies. On balance it is a net-positive
correctness and permission fix at very low regression risk.

## Verification
- [Phase 1] `git show 2cddef9fab171`: only the author's Signed-off-by:,
  dated 2026-09-26, merged in the v7.4 cycle (`git describe
  --contains`).
- [Phase 2] Read the diff and the local `smb2_creat()`
  (smb2pdu.c:3735-3771) and `smb2_open()` POSIX context parsing
  (4440-4447). Confirmed -1 & mask == mask for the non-POSIX path.
- [Phase 3] `git log -L` on share_config.h: the sentinel came from
  65656f5242e50 (in tree, v6.6), with zero treated as unset back to
  cifsd. `git blame` on smb2pdu.c lines 4915-4918 and 4445-4446 done.
- [Phase 3] `git merge-base --is-ancestor`: 47fadce958a6f and
  1b77c97c74beb are not in the tree and not required.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6:
  success, offset 162.
- [Phase 4] `b4 dig`: lore server errors. lore HTTP query: 403.
  Discussion UNVERIFIED.
- [Phase 5] `git grep`: the helpers' only caller is `smb2_creat()`,
  whose only caller is `smb2_open()`.
- [Phase 5] Read the client code (smb2pdu.c:3247-3270, file.c:553-612
  and 1290-1375). `cifs_nt_open` sends Mode 0 with O_CREAT dispositions,
  and `cifs_reopen_file` uses FILE_OPEN.
- [Phase 6] `git describe HEAD` gives v7.3.6. The buggy lines are
  present. `git log --grep="requested mode in POSIX"` on fs/smb/server
  is empty. No upstream follow-up cites the commit as a Fixes: target
  (an/linus-next).
- UNVERIFIED: ksmbd-tools' default create_mask value, Samba's handling
  of a mode-0 POSIX context, and any real-world report of the bug.

**YES**

 fs/smb/server/mgmt/share_config.h | 4 ++--
 fs/smb/server/smb2pdu.c           | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/share_config.h b/fs/smb/server/mgmt/share_config.h
index 91691b525907d..390c966726f4e 100644
--- a/fs/smb/server/mgmt/share_config.h
+++ b/fs/smb/server/mgmt/share_config.h
@@ -45,7 +45,7 @@ static inline umode_t
 share_config_create_mode(struct ksmbd_share_config *share,
 			 umode_t posix_mode)
 {
-	umode_t mode = (posix_mode ?: (umode_t)-1) & share->create_mask;
+	umode_t mode = posix_mode & share->create_mask;
 
 	return mode | share->force_create_mode;
 }
@@ -54,7 +54,7 @@ static inline umode_t
 share_config_directory_mode(struct ksmbd_share_config *share,
 			    umode_t posix_mode)
 {
-	umode_t mode = (posix_mode ?: (umode_t)-1) & share->directory_mask;
+	umode_t mode = posix_mode & share->directory_mask;
 
 	return mode | share->force_directory_mode;
 }
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index d8ad2b3514795..5c71093971fda 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4927,7 +4927,7 @@ int smb2_open(struct ksmbd_work *work)
 	/*create file if not present */
 	if (!file_present) {
 		rc = smb2_creat(work, &path, name, open_flags,
-				posix_mode,
+				posix_ctxt ? posix_mode : (umode_t)-1,
 				req->CreateOptions & FILE_DIRECTORY_FILE_LE);
 		if (rc) {
 			if (rc == -ENOENT) {
-- 
2.53.0

