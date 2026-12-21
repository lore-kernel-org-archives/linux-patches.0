Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874718;
	b=0I+igyPcL7PR9w8VvLkMdotmMaOUPZczfIsWtv68GXpSB7t2CQHxK8oSxHzEyU93xrOZ
	 lJ/UQFpfemiV3OBHUdqG1TZhIBGPkR27VilwBRVxKU80EGP5Wb8GxsM6qi8bdT39yqhY6
	 zz4MIg1BKeiBmNO/cKoXhZl2cGxzCOufepddaOlPJndmoFeY/Cc7cSoRPc2t+cKwUWfb3
	 Q8p+rN7lk+GyASnhWvIvqdz8ziFZBcVNPpgyh6qSAsJhm+p/q7YgREShmi0lJvIOpnpZu
	 lQbZlL7/gNipBzkHzTtpWFIabjjaHubpmSpyfe6709HQ8dZs4YB7o+ggdwL/2sX3h+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xJ4t+A6Mj52+nmSjKegCUIxjskZ7N9lz0xOmt4AR4jM=;
	b=FtJy/isuVjnfaIHT1VOI6tSG3erwjfZRHsVRRaFt3oKTZWEW4HWvVC770oqAq/NOzMRl
	 Y0U1OacbspRYvm4kQx39TFhptOyt63GF9t+bI5y4eUCCSWj7HLz8z4p5TzxOR07xqhuUj
	 hTmBv1Am1tuuzlZEToBL8YCJLijxIJZ4n/ED2avCjoZGI5ekFbWT2usSsaNJPwdlLD4vD
	 CEMAE19sb1p/xQTBDrymstvqAE8vV8G92ZJXwCuYHF/Ho4U5yXSFK1DfUVeHYY0+5AW2C
	 +8OGuICiQEpb2R14xDEWx8s9rpqP7ad375W2N6AoTKbB7wWYoB56hYj34iu/5iW4V8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be13H8xT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C8B6081BA1;
	Mon, 21 Dec 2026 17:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be13H8xT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFD81F000D9;
	Mon, 21 Dec 2026 17:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874718;
	bh=xJ4t+A6Mj52+nmSjKegCUIxjskZ7N9lz0xOmt4AR4jM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Be13H8xTBIIVRiXfP4QWSgCQXRBTLkLtBj0gQ/pR3LAL1Jq2wqG0nzFdheg9IywJL
	 XZwaWmRhuU5j2kr/s3k+/T4lJDGILuhTxr4oIlk73pQk/DZ5nRucRTZEOp7Ckc7M23
	 j6W95Q3rfGVrilIXmwaMFDabfk9mzwK1+S3jaou9vP4SzK1HTHJ5FmPsmDXwXuQkJN
	 lza629UgGcXHuEF1ClzYbfaeeni6BJciIoYdQ/uKB4hlzQ15xZRAygvKi671YJoj0l
	 n75cHMjzpvBl/Ac967Gqi0f/k/BZgYkbilYLDVG54DMFNtMGlkoW8S3jCnPU/gjWga
	 U2wNBDXOZd66Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: qgroup: abort transaction on failure to add qgroup relation
Date: Mon, 21 Dec 2026 12:02:17 -0500
Message-ID: <20261221171316.1184659-822-sashal@kernel.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit ba35b470084d97d729da87e6d2a1e55571a9aada ]

When adding a qgroup relation, if we fail to add the relation item from
"dst" to "src", we attempt to delete the relation item from "src" to "dst"
that we added just before, however we ignore the deletion result and if we
failed to delete we leave an inconsistency in the quota root. So check the
result of the deletion and if it fails, abort the transaction to avoid
persisting an inconsistent state.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# btrfs: qgroup: abort transaction on failure to add qgroup relation
(upstream ba35b470084d9, in v7.4-rc1)

**Local tree:** v7.3.6 (`git describe HEAD`; Makefile shows 7.3.6).

**Short answer:** this should go into 7.3.y. It is a 5-line, reviewed
change to a rarely reached error path. Without it, a half-written qgroup
relation can be committed to disk, and after the next mount the quota
numbers are silently wrong. It applies cleanly and has no prerequisites.

## Phase 1: Commit message

**1.1 Subject.**
- Record: [btrfs: qgroup] [abort] [stop an inconsistent quota tree from
  being committed when the rollback inside `btrfs_add_qgroup_relation()`
  fails]

**1.2 Tags.**
- Record: Reviewed-by Qu Wenruo and Reviewed-by David Sterba (btrfs
  maintainer). Signed-off-by Filipe Manana (author) and David Sterba.
- Record: no Reported-by, Link, Fixes or Cc: stable tags.

**1.3 Body.**
- Record: the function adds the relation item "src→dst", then "dst→src".
  If the second insert fails it tries to delete the first one, but it
  ignores what that delete returns. If the delete also fails, the quota
  root is left with only one of the two relation items.
- Record: the symptom is an inconsistent on-disk quota tree. No kernel
  versions are mentioned.

**1.4 Hidden fix?**
- Record: this is an outright fix for an error path that does not check
  a return value.

## Phase 2: Diff

**2.1 Inventory.**
- Record: `fs/btrfs/qgroup.c`, +5/−1 lines, one function
  (`btrfs_add_qgroup_relation`). Single-file, surgical.

**2.2 Code flow.**
- Record: before, the result of `del_qgroup_relation_item(trans, src,
  dst)` was thrown away.
- Record: after, if that delete returns < 0,
  `btrfs_abort_transaction(trans, ret)` runs. Both before and after, the
  function then returns the original error.

**2.3 Bug mechanism.**
- Record: category (a)/(g), a missing check on an error path.
- Record: the caller `btrfs_ioctl_qgroup_assign()`
  (`fs/btrfs/ioctl.c:3706-3720`) always ends with
  `btrfs_end_transaction()`, even when an error comes back. So the
  leftover src→dst item gets committed.
- Record: at the next mount, `btrfs_read_qgroup_config()`
  (`qgroup.c:581-593`) builds relations only from items whose objectid
  is lower than their offset. That is exactly the leftover member→parent
  item, so it is loaded as a real relation.
- Record: `quick_update_accounting()` never ran for that relation, and
  nothing marks quotas inconsistent. The parent qgroup's usage and
  limits are therefore silently wrong until a rescan.

**2.4 Fix quality.**
- Record: obviously correct, and it follows the usual btrfs rule of
  aborting when a metadata update fails halfway.
- Record: the only new behaviour is an abort (filesystem goes read-only)
  in a path that requires two failures in a row. Regression risk is
  essentially zero.

## Phase 3: Git history

**3.1 Blame.**
- Record: the rollback call that ignores its result comes from
  99d7f09ac01cbe (Lu Fengqi, 2018, about v4.19). The underlying
  structure dates back to bed92eae26ccf2 (2012).
- Record: the bug has been in every tree since then, including this one.

**3.2 Fixes: tag.**
- Record: none present, so there was nothing to follow.

**3.3 File history.**
- Record: this is patch 2/6 of Filipe's v2 series "btrfs: some qgroup
  fixes and cleanups". Of that series, only 1/6 (the swapped-blocks fix)
  is in this tree, as fbf5826ca9ccd.
- Record: 2/6 does not depend on any of the other patches.

**3.4 Author.**
- Record: Filipe Manana is a long-time core btrfs developer. Several of
  his qgroup fixes landed in the same window.

**3.5 Dependencies.**
- Record: none. `git apply --check` of the upstream patch succeeds on
  v7.3.6 with only a −11 line offset.

## Phase 4: Mailing list

**4.1 Original thread.**
- Record: `b4 dig` found v1 (2026-10-02) and v2 (2026-10-03). v2 only
  changed a comment in 1/6 and added review tags. The applied version is
  v2.
- Record: Qu Wenruo replied with a plain Reviewed-by and no concerns.
  There were no NAKs.

**4.2 Reviewers.**
- Record: Qu Wenruo reviewed the patch, and David Sterba (maintainer)
  reviewed and applied it.

**4.3 Bug report.**
- Record: none. The bug was found by code inspection.

**4.4 Series.**
- Record: the other patches are independent fixes or cleanups. This one
  stands alone.

**4.5 Stable list.**
- Record: the patch thread contains no stable nomination. A lore phrase
  search returned only unrelated matches.
- Record: there is precedent. A similar Filipe patch, "btrfs: abort
  transaction on failure to update inode for hole punching and
  reflinking", shipped in 7.2.8.

## Phase 5: Code semantics

**5.1 Functions modified.**
- Record: `btrfs_add_qgroup_relation()`.

**5.2 Callers.**
- Record: its only caller is `btrfs_ioctl_qgroup_assign()`
  (BTRFS_IOC_QGROUP_ASSIGN). That ioctl requires CAP_SYS_ADMIN.

**5.3 Callees.**
- Record: `add_qgroup_relation_item()` and `del_qgroup_relation_item()`.
  Both can fail with -ENOMEM (path allocation) or with errors from
  `btrfs_search_slot()`, `btrfs_insert_empty_item()` or
  `btrfs_del_item()`, such as I/O errors.

**5.4 Reachability.**
- Record: path is ioctl → add relation → second insert fails → rollback
  delete fails. A privileged user can reach it, but only under error
  conditions.

**5.5 Similar patterns.**
- Record: `__del_qgroup_relation()` also returns early after a partial
  deletion without aborting. This patch does not touch it.

## Phase 6: Local tree

**6.1 Is the bug here?**
- Record: yes. The ignoring call is at `fs/btrfs/qgroup.c:1608`.

**6.2 Backport difficulty.**
- Record: clean apply.

**6.3 Related fixes already here?**
- Record: none.

## Phase 7: Subsystem

**7.1 Subsystem and criticality.**
- Record: btrfs qgroups (fs/), IMPORTANT. Quotas are used by snapper-
  style setups and container hosts.

**7.2 Activity.**
- Record: the subsystem is very active, with many qgroup fixes in
  7.4-rc1. The specific bug is old.

## Phase 8: Impact and risk

**8.1 Who is affected.**
- Record: btrfs users with quotas enabled.

**8.2 Trigger.**
- Record: a relation-insert failure followed by a failed rollback
  delete, for example from ENOMEM or I/O errors. This is rare and needs
  a privileged caller.

**8.3 Failure mode.**
- Record: an inconsistent quota tree is persisted, leaving a phantom
  relation with wrong accounting and limits that the kernel does not
  flag. Severity is MEDIUM: metadata inconsistency, but no data loss.

**8.4 Risk and benefit.**
- Record: benefit is low to medium. Risk is very low: five lines, active
  only in a double-failure path.
- Record: the ratio is favourable.

## Phase 9: Synthesis

**Evidence for:**
- It prevents committing inconsistent filesystem metadata.
- It is tiny, reviewed by Qu and by the maintainer, and applies cleanly.
- The buggy code is in this tree.
- Btrfs abort-on-failure fixes of the same kind have shipped in stable
  before (7.2.8).

**Evidence against:**
- The trigger is rare and needs root.
- The consequence is wrong quota accounting rather than a crash or data
  loss.

**Unresolved:**
- Whether `btrfs check` reports the orphaned half-relation. I did not
  test this.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. It is trivially verifiable and
   was reviewed by two btrfs developers.
2. Fixes a real bug: PASS. The ignored rollback failure leaves a
   committed half-relation.
3. Important issue: PASS, at the margin. It is metadata inconsistency,
   the class btrfs routinely backports aborts for.
4. Small and contained: PASS. +5/−1 lines in one function.
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS. Clean apply.

**Exception category:** none.

**Decision:** the benefit is modest, but the risk is close to zero and
it matches btrfs fixes that stable has taken before.

## Verification
- [Phase 1] Read the upstream commit ba35b470084d9 (`git show`). Its
  tags are only Reviewed-by Qu Wenruo and David Sterba plus sign-offs.
  `git describe --contains` places it in the 7.4-rc1 merge window.
- [Phase 2] Read the diff and confirmed it only adds the return-value
  check and the abort.
- [Phase 2] Confirmed `btrfs_ioctl_qgroup_assign()` calls
  `btrfs_end_transaction()` on error (`ioctl.c:3712-3723`).
- [Phase 2] Confirmed `btrfs_read_qgroup_config()` loads objectid<offset
  relation items as real relations (`qgroup.c:581-593`).
- [Phase 3] `git blame` shows line 1608 comes from 99d7f09ac01cbe (2018)
  and the surrounding code from bed92eae26ccf2 (2012).
- [Phase 3] Checked the series siblings by subject. Only the swapped-
  blocks fix is in HEAD (fbf5826ca9ccd).
- [Phase 3] `git apply --check` succeeds with a −11 line offset.
- [Phase 4] `b4 dig -a` showed v1 and v2. `b4 dig -m` saved the thread;
  I read the cover letter, the v2 2/6 patch and Qu's Reviewed-by reply.
  There were no objections and no stable nomination.
- [Phase 4] The lei phrase search returned no relevant stable
  discussion.
- [Phase 4] Found the precedent `btrfs-abort-transaction-on-failure-to-
  update-inode-f.patch` in `stable-queue/releases/7.2.8`.
- [Phase 5] `git grep` shows `btrfs_add_qgroup_relation` has one caller,
  which is gated by CAP_SYS_ADMIN.
- [Phase 5] Read `add_qgroup_relation_item()` and
  `del_qgroup_relation_item()` to establish their failure modes.
- [Phase 6] Confirmed the buggy call is at `qgroup.c:1608` in v7.3.6.
- UNVERIFIED: whether `btrfs check` flags the orphan half-relation, and
  how often the double-failure happens in practice.

**YES**

 fs/btrfs/qgroup.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 5fd0292765082..8fe2b2c93f7a4 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1605,7 +1605,11 @@ int btrfs_add_qgroup_relation(struct btrfs_trans_handle *trans, u64 src, u64 dst
 
 	ret = add_qgroup_relation_item(trans, dst, src);
 	if (ret) {
-		del_qgroup_relation_item(trans, src, dst);
+		int ret2;
+
+		ret2 = del_qgroup_relation_item(trans, src, dst);
+		if (ret2 < 0)
+			btrfs_abort_transaction(trans, ret);
 		goto out;
 	}
 
-- 
2.53.0

