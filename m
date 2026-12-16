Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434698;
	b=yMoaqiZa37Yo9UPVV5JChy/N10HmtzsiCbBv0lCpna9D0dVosHuIxg8idETvjfnWLzEk
	 7tyB13NxEqptLRU8pXv537Zg9HzH9MP4WnzkccXbvR3c5yF5BGMpA5+yOYj6Uy0RFkQjR
	 NoXuXxPBGOgmAD/v4va19UkujAEOgMj+49pspj8Chj9+g35sbF96anCcneC3MtH7FKVd0
	 ZSfb7it17nF0S9M7WvLdxzZUNpCf7/1XKouvT+wghrwnFBM1inSYsHDmlzllH+oHkRe3H
	 nvQdjHJnVvtBjm4fY7QugGw7d92Uz2IVYG4wjhw0VjkSTOU8v8YangsRBgNy95zxgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fuEiHFrHa9bfzHLyEUm/g2jJ30XSszWPLlzNWuPePsg=;
	b=GqUzbpIomOP+rq7kZlWK+EoOFBt0EsvEhHRblMlsGClXnFd4lbCo8okhGdeWuJBPCM6Q
	 0bBMmXrMTVuZ2g1MkbJsuNv2gTbGfTJQluCLZ8xbkzWjNxylVyoeGaiCnSZc57bShd6DL
	 QMSM0+WksCVMIYdwOaEXIvnce48MAr3OXKzEad1K00esf9YeuBRGOMSpr09IX4QYhHOTb
	 Ew0fw0MrgMuGH3x5FYB1xyVYb1i5JMl6N4ZiMqRizWmv3DTLmWwVlTIOqLWVU56VGYM+E
	 LKNaF32nye2u7e93jvi4ilHhy3aAJ9sm+sAUwLRwq6sPp1pN8SUZnx19Hnqyesk5GsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysahK7zt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1399606A31D;
	Wed, 16 Dec 2026 15:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysahK7zt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113781F00936;
	Wed, 16 Dec 2026 15:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434698;
	bh=fuEiHFrHa9bfzHLyEUm/g2jJ30XSszWPLlzNWuPePsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ysahK7zt1MkF+Nn8AbjEFElnDQKWF7jdvTMNXbTKwEfjyvZvRzxYXJDBmIA2hDX66
	 4k26INgvXOZDZ0cy6AVqCN4DFQbAwgZEW8HXtrP5qQcdLdmoFVr4Hs6SInMaDtumvY
	 vLwkV6Ahg4QfVU3RC4AuEzUwXbs5QKDeo/a8WGyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Song Li <songl@zju.edu.cn>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0410/1124] ext4: fix discard work use-after-free on failed mount
Date: Wed, 16 Dec 2026 15:42:31 +0100
Message-ID: <20261216145352.655945921@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -3898,6 +3898,8 @@ void ext4_mb_release(struct super_block
 	 * wait the discard work to drain all of ext4_free_data
 	 */
 	flush_work(&sbi->s_discard_work);
+	/* Prevent the later journal teardown from requeueing discard work. */
+	disable_work_sync(&sbi->s_discard_work);
 	WARN_ON_ONCE(!list_empty(&sbi->s_discard_list));
 
 	group_info = rcu_access_pointer(sbi->s_group_info);
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5793,6 +5793,12 @@ failed_mount8: __maybe_unused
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


