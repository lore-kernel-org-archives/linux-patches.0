Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441233;
	b=hUrmx3wzcvDJjHWJXUhB7CKhJTBgKpHp120PdVTjH/rgLKRhi0EJKDV3MpFtB8IiMw2l
	 rkXBM+01/TI9Pm8G6n0UmF4KNBGQvKNwl91XS39HBWvc1pWqJzDFsk957HwjDZhcf3ciJ
	 HSCwm/QdUeQiPEjywSeDyejPFu8cicfTrnjLIR9hrtS/OVdgqnSdOpke0FUa6A9e2LXvL
	 0z3V8JaF6pmpuYPfqf2r3KzrcMaYiagAzaaZzOWf7WRJdbGj9yNL5hn9DaIPE2lsx5h9G
	 o31MsgSgqe1D2YskSpMfzNqV71MTQQu466nvMhhfTZLvXzW6KSm4H1vauJ9DYr6A1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QuNqPtNg5iLcfyvITAnc8TIS07tvCBK9utKCcNoYxIc=;
	b=eMLUnd75ZbQ7P0CkhgKDnFHolYHlogaoV7m4YGjBtzvg14twHQO5mwKNxRNePnxid1Zr
	 CHvn8uw0BMpjraRoOMrWzHJv1l+TQKiOJBfWA4CCiZXwg7pP21rzWnwbtFn2GmGQrxcZd
	 jiB17N0gxcpC1FczKATw4dtmbtvSQ0NumhAlFthtVq9iPkXVslgeuh3OMcc5IhsPryFjz
	 fU1kjZ0dVDdyfaFo64n5Sdv5FpElilPgYEli8dScIGrzR/V1E8b+V7Ez+jDDhFPLA6DQj
	 CwAH8cJFP+QfLtD2ue1gy860iomO+iTNxPt2mtfFHPO7aIxn9ZO6e7nywXUJzboAzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uL4Nqj8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C405606A68B;
	Wed, 16 Dec 2026 17:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uL4Nqj8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222AC1F01566;
	Wed, 16 Dec 2026 17:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441232;
	bh=QuNqPtNg5iLcfyvITAnc8TIS07tvCBK9utKCcNoYxIc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uL4Nqj8ADj/CJ3hgEYjlBFV/chRXSn/UKXsVNykPFl+ZGvSjDFU8NBKJB2QafHf2/
	 ndsYc5Y1m1hdNpSn3VolyGIyiaOaByOFxLl7g5ZetQuQw5LN19r1Wl09LSV4SHdcoa
	 3Z2Oaoz+slWHi6jTGUTmXxzPmKRtltBl+BF2uT+A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Song Li <songl@zju.edu.cn>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 344/747] ext4: fix discard work use-after-free on failed mount
Date: Wed, 16 Dec 2026 15:46:54 +0100
Message-ID: <20261216145315.274010773@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fan Wu <fanwu01@zju.edu.cn>

commit 7d7c94601664d19cea230601f377e5fb8a2ec4fe upstream.

ext4_put_super() shuts the journal down before it releases the mballoc
structures, but the failure unwind of __ext4_fill_super() runs the two
steps in the opposite order: failed_mount6 calls ext4_mb_release(),
which flushes sbi->s_discard_work, and the journal is destroyed only
later, just above failed_mount3a.

With -o discard, that journal destroy re-arms the work after the flush:
ext4_journal_destroy() calls ext4_force_commit(), and the commit
callback, registered once mballoc is initialized, queues s_discard_work
whenever the discard option is set, even with an empty freed-data list.
A running transaction can be live at that point: replaying the orphan
list is the easiest way to get one, and the quota paths on
failed_mount8/failed_mount9 can leave one too. The final force commit
is not necessarily a no-op.

Nothing drains s_discard_work after that point: failed_mount3 flushes
only s_sb_upd_work and the s_err_report timer, and ext4_fill_super()
then frees sbi with a plain kfree() through ext4_free_sbi(). If the
system_dfl_wq worker is delayed across the rest of the unwind,
ext4_discard_work() then accesses the freed sbi, first through
sbi->s_sb and then while taking sbi->s_md_lock.

This is the pattern fixed for the s_err_report timer in commit
0ce160c5bdb6 ("ext4: fix timer use-after-free on failed mount"):
async state armed after the unwind's last drain point.

Force the commit at failed_mount6, before ext4_mb_release(), so that
the discard work its commit callback queues is normally already
pending when the flush_work() in ext4_mb_release() runs.
disable_work_sync() there then makes this airtight: it also drains an
instance the flush missed, and no later commit, including the force
commit inside the journal destroy further down the unwind, can
requeue the work. The journal destroy stays at its existing position.

This issue was found by an in-house static analysis tool.

Fixes: 55cdd0af2bc5 ("ext4: get discard out of jbd2 commit kthread contex")
Cc: stable@vger.kernel.org # v6.10+
Reviewed-by: Jan Kara <jack@suse.cz>
Assisted-by: Codex:gpt-5.6
Co-developed-by: Song Li <songl@zju.edu.cn>
Signed-off-by: Song Li <songl@zju.edu.cn>
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://patch.msgid.link/20260909113703.698544-1-fanwu01@zju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/mballoc.c |    2 ++
 fs/ext4/super.c   |    6 ++++++
 2 files changed, 8 insertions(+)

--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -3878,6 +3878,8 @@ void ext4_mb_release(struct super_block
 	 * wait the discard work to drain all of ext4_free_data
 	 */
 	flush_work(&sbi->s_discard_work);
+	/* Prevent the later journal teardown from requeueing discard work. */
+	disable_work_sync(&sbi->s_discard_work);
 	WARN_ON_ONCE(!list_empty(&sbi->s_discard_list));
 
 	group_info = rcu_access_pointer(sbi->s_group_info);
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5644,6 +5644,12 @@ failed_mount8: __maybe_unused
 failed_mount7:
 	ext4_unregister_li_request(sb);
 failed_mount6:
+	/*
+	 * We can have a running transaction from orphan replay or quota
+	 * setup. Commit it so that discard work after commit runs before
+	 * we shutdown mballoc.
+	 */
+	ext4_force_commit(sb);
 	ext4_mb_release(sb);
 	ext4_flex_groups_free(sbi);
 failed_mount5:


