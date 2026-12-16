Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438502;
	b=u+/zK+qxKRZndvnn5BlasrPRdexppyWgXpA/meR2L5SjB4hBTySdAjNdlimykO54sCTS
	 9E2CLGdKUFBtFU01lOeC/UfLZRxa9mkWQ8jLhuCUMjSJejcRr5Re8XW+w3/NTwstzCg+k
	 hBybQude/BEg+yq7aXU+spoJW5WeQPjzh0rb/Gnj1iy4zKgtYiHQ6VwPdKmENa6gvirWT
	 g5xmMUhlTzfWHSlBZuij7Vqctwb3NMFzVByEbF+/o5HAlQl/N1xPpdNVJRK/b7Bbh/kkT
	 zgjp4/FAG3gwdIX+LtfERNsXaIFEEpPBq6VSLkQfGWHLivEvJEB8rWNxKv5XJ9MGksQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HcnrrtI7tlxDXV3xn57QjWymmP5kjlOot9xIJ4wlMk8=;
	b=t959sdW/uS2cKAGvUhakDvrpUcsS8MliQvWdCizzenHcNqSkq4KESSdoebw7mI3OpoFe
	 tQu5dSXuy1q+jcSvot8enR9LyIwgedNVtp4tNA6oirgnrZOOmi8YMb0umaLL6fuRZ2oH4
	 +0lVkY2NuMMq/7f1zItNkV7buLEfpGfEMacpJw8xdPhlDhjtcfn+eNcfosTUHGU1YlaG3
	 +30Hd6mgXVPrpekDptehOCg3PjYZr8IEQQ9Ut3xp3h7ycHzA+KA+ocOlgMOwuWDNL/6r/
	 mmtD26fBhv6XIug/T1iu2JfSIFhpzNNfjGIPjUSwcdWEeqL+xr+mk7ZK52t8BUQTAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GcE3ZNEQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F89606A31D;
	Wed, 16 Dec 2026 16:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GcE3ZNEQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12EC81F00936;
	Wed, 16 Dec 2026 16:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438502;
	bh=HcnrrtI7tlxDXV3xn57QjWymmP5kjlOot9xIJ4wlMk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GcE3ZNEQ7gMgoyHXTfzYWuVGckvcj1KVzxy9Tfj3+vMcd+lPuCyMGOQSylmpDepdR
	 3iXTYtw+sTyRkaMtsGNoqSRQdZVruucHYfqG7ks1hvnaX8eleLjtuRN3Pu6c4gTzLC
	 F2p5SYGiiL4ZhlZ7pbg8Vz/dTLr37YBPsP/9//+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Song Li <songl@zju.edu.cn>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 367/986] ext4: fix discard work use-after-free on failed mount
Date: Wed, 16 Dec 2026 15:43:46 +0100
Message-ID: <20261216145338.033589488@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -3894,6 +3894,8 @@ void ext4_mb_release(struct super_block
 	 * wait the discard work to drain all of ext4_free_data
 	 */
 	flush_work(&sbi->s_discard_work);
+	/* Prevent the later journal teardown from requeueing discard work. */
+	disable_work_sync(&sbi->s_discard_work);
 	WARN_ON_ONCE(!list_empty(&sbi->s_discard_list));
 
 	group_info = rcu_access_pointer(sbi->s_group_info);
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5685,6 +5685,12 @@ failed_mount8: __maybe_unused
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


