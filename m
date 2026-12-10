Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917595;
	b=DRPKeMPQcQve2YgA5m9J5tXZYtFZgOKV8EIOPcJDnGuFfhzqOOseS3LFhRl/KYnOhZfd
	 QfhW09xfk5X7S6x0fGYIzXbE/5Kx0TstFWmbGFrHyfcPyDEQk4MShsXrjBQs5oF9xm3v/
	 RJmhFZQFz6UXxDFDdV+ZNeiFMCJwtAi3KG8CT+2loPMKlx3I85r+5rq+UI47YRYuaXaCC
	 2dl0qMvpBMLdTdU4RHPVywa5QeXFW5WI9eXm90hml4Beqnhu7BcmMgxthQm8RKn+7ggI1
	 Ugmkzl4UulZo32ItLztgsty70TDAh8xzs324J1SnLLVioS/e5FRpBMmfBWQpMB21XjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mY/PYA3TX9tMcIp4DIp9OIhXGb0YCnHQF1jEizP3W04=;
	b=i81lt1m8yTF8NlzmyxEl6D2nsyOkAcSB62k/luhC1WYcKKPjLuUQO2p1ODf8mbhelUoE
	 ge8G30iEWf4Xn0c8i4VBrnWET2iFaXDvk8TcEdJNqtRpmqV0sEl+6YVfkv7x0//qgI7nH
	 kXdWxxZprcpaKzyyHMTC2cg2Jc7cR61XFFJiDU5crdaAmYZgVuvs0DWNK1YSuB1hNXvG1
	 lhL+Kn+EUqjCQow3dArdo6laegkxNR+Yo4EC8C1TSXHunpLTGM3nG2MfAxPvJ5vVi65dB
	 AZhd2PUxGgw/vIrlgYGyE64xPp5hUf1jPyOEpCZcgmgiFSKArxu2gwT8CgOr7YPyM7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGfnrz8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B2A606A31A;
	Thu, 10 Dec 2026 15:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGfnrz8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034971F0092B;
	Thu, 10 Dec 2026 15:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917594;
	bh=mY/PYA3TX9tMcIp4DIp9OIhXGb0YCnHQF1jEizP3W04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGfnrz8l05DYur01GWBK1rKSgk/2ArnJKret3QlUVoWlgnzz70zg9GSe3liSU4Clk
	 XTKuUDdTliokomYgumS3O/kYYhgoIoCkHr6BGK06m7hUX5c7ajdlab8e90YpuNDSQU
	 X1shadSn/f4jShYwwjkoGVrN0a+uNJ5PnuFPpAao=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	NeilBrown <neilb@suse.de>,
	Trond Myklebust <trond.myklebust@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 286/443] NFS: avoid spurious warning of lost lock that is being unlocked.
Date: Thu, 10 Dec 2026 14:38:09 +0100
Message-ID: <20261210134027.717707457@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: NeilBrown <neilb@suse.de>

[ Upstream commit ef8d98f20dfc79777d2b66a30926533225dc6efa ]

When the NFSv4 state manager recovers state after a server restart, it
reports that locks have been lost if it finds any lock state for which
recovery hasn't been successful.  i.e. any for which
NFS_LOCK_INITIALIZED is not set.

However it only tries to recover locks that are still linked to
inode->i_flctx.  So if a lock has been removed from inode->i_flctx, but
the state for that lock has not yet been destroyed, then a spurious
warning results.

nfs4_proc_unlck() calls locks_lock_inode_wait() - which removes the lock
from ->i_flctx - before sending the unlock request to the server and
before the final nfs4_put_lock_state() is called.  This allows a window
in which a spurious warning can be produced.

So add a new flag NFS_LOCK_UNLOCKING which is set once the decision has
been made to unlock the lock.  This will prevent it from triggering any
warning.

Signed-off-by: NeilBrown <neilb@suse.de>
Signed-off-by: Trond Myklebust <trond.myklebust@hammerspace.com>
Stable-dep-of: e8433473eca2 ("NFSv4: wake blocking lock waiters when a delegated lock is released")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/nfs4_fs.h   | 1 +
 fs/nfs/nfs4proc.c  | 3 ++-
 fs/nfs/nfs4state.c | 3 ++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
index 5a52401a60b4a..70f58a07572dc 100644
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -149,6 +149,7 @@ struct nfs4_lock_state {
 	struct nfs4_state *	ls_state;	/* Pointer to open state */
 #define NFS_LOCK_INITIALIZED 0
 #define NFS_LOCK_LOST        1
+#define NFS_LOCK_UNLOCKING   2
 	unsigned long		ls_flags;
 	struct nfs_seqid_counter	ls_seqid;
 	nfs4_stateid		ls_stateid;
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 1856667561249..3aac136c403e4 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -7103,12 +7103,13 @@ static int nfs4_proc_unlck(struct nfs4_state *state, int cmd, struct file_lock *
 		mutex_unlock(&sp->so_delegreturn_mutex);
 		goto out;
 	}
+	lsp = request->fl_u.nfs4_fl.owner;
+	set_bit(NFS_LOCK_UNLOCKING, &lsp->ls_flags);
 	up_read(&nfsi->rwsem);
 	mutex_unlock(&sp->so_delegreturn_mutex);
 	if (status != 0)
 		goto out;
 	/* Is this a delegated lock? */
-	lsp = request->fl_u.nfs4_fl.owner;
 	if (test_bit(NFS_LOCK_INITIALIZED, &lsp->ls_flags) == 0)
 		goto out;
 	alloc_seqid = NFS_SERVER(inode)->nfs_client->cl_mvops->alloc_seqid;
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 52903757beacc..dfd61b389d2d5 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -1662,7 +1662,8 @@ static int __nfs4_reclaim_open_state(struct nfs4_state_owner *sp, struct nfs4_st
 		spin_lock(&state->state_lock);
 		list_for_each_entry(lock, &state->lock_states, ls_locks) {
 			trace_nfs4_state_lock_reclaim(state, lock);
-			if (!test_bit(NFS_LOCK_INITIALIZED, &lock->ls_flags))
+			if (!test_bit(NFS_LOCK_INITIALIZED, &lock->ls_flags) &&
+			    !test_bit(NFS_LOCK_UNLOCKING, &lock->ls_flags))
 				*lost_locks += 1;
 		}
 		spin_unlock(&state->state_lock);
-- 
2.53.0



