Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916387;
	b=qJrQ5xPsmGpvZrUeP4KO6K2NV/EleT8EZAxyNhg4M94unSx0Ou8sOwzh8vOp0gwzFcMB
	 hhbxBA87+/O0rwyoOWAa8Lno+oGFOncMQOjJBNlt8JElgHNfsL9YdrDsKCWhPDYTS1kjH
	 Z5oEQSA0tBTrFw/EmzYBA/BXbdyP+6zFG53M0bN5IY4AS14eQujqxsF4Fnc7D5IAxtBRH
	 DHvKH5MW6Rg8f8XiUhYept1GJj6jJwqYyLz+t8kB9EclHIi1HMBZHDGiiyLFuUvZrxb7k
	 06SsrcmyMfIzDYODDtFpi4+5rfsm7jl1baRVAZz2BZ+dGSe1DJeVNPdBni68yfOX5Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q4Z5Hao7lwlGBZSskGu8wjVx7zARj2TJenn5eJrP8+0=;
	b=Ww4s8990H2kuz2bfhnsS5/6tzM77f00GxAU32dRFAFuaOpLvmvjCu7cq1aRi3Llf50eF
	 G6JGslI/M25SJ914/d53/iqz8ZKda/xeUJiGRWXmhCzGkPa71KK/UdqM1iulbhdu+ctiO
	 iwkRBWugAKwa+j8zSQK9EDrLI+dgpGu4aR/MYcPEUQtCRUQwcpifu2Y5eqv/h95FhhLcJ
	 4tg8E1NicfeCiSXZ5oc6bNm7P54JpxWK7gQ5FmCCTgtLOBalBDQHRRXEA1AporNntqyHV
	 kesX2klTzJOA+XRm3IQGAQCS6XR1VKNGfiZUyccaG8sU4HoAGb0LQfhiQcvQqOqdKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HhLu6pfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC505606A31A;
	Thu, 10 Dec 2026 15:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HhLu6pfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18A2F1F0092B;
	Thu, 10 Dec 2026 15:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916387;
	bh=Q4Z5Hao7lwlGBZSskGu8wjVx7zARj2TJenn5eJrP8+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HhLu6pfBiTuNpC3H5XbVpEQ7Pyor5ljqdieiQmHQuLfWWVbiyZrdZVbVZkkmqQrq/
	 ga8HE+8bmEPWa4uZQaeqRp6tkA62PBpbo+Si9k2Ha9ib4F+LFJxsAE2EYh7Ijl7pYq
	 KKtdmgeXoyV8t49firp2REZN5TzjIHPKjx+XjqQg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 359/502] btrfs: zstd: fix UAF due to race between putting workspace and reclaim
Date: Thu, 10 Dec 2026 14:38:27 +0100
Message-ID: <20261210134032.687264133@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 2d8b3d9b210a388129e41757372d70c66ae20a5b ]

When we put a workspace with a level matching the requested level, we add
it back to the lru list of the workspace manager and set the timer to
run the reclaim function (zstd_reclaim_timer_fn()). If that workspace than
gets used by some other task, obtained with zstd_find_workspace(), for
some compression level lower than the workspace's level, we set the
workspace's req_level field to the requested level (done in
zstd_find_workspace()) and leave it in the lru list without updating the
last_used field of the workspace. Once the last_used field ages past the
ZSTD_BTRFS_RECLAIM_JIFFIES value, when zstd_put_workspace() is called it
skips the lru update branch because the workspace's req_level does not
match its level, and then it sets its req_level to 0 before releasing
the workspace manager's lock - and after that and before
zstd_put_workspace() does:

  if (workspace->level == clip_level(ZSTD_BTRFS_MAX_LEVEL))
       cond_wake_up(&zwsm->wait);

the reclaim function, zstd_reclaim_timer_fn(), can run, see the workspace
in the lru list and see that it has a req_level of 0 and an expired
last_used time, and therefore call zstd_free_workspace() to free the
workspace, right before the task that is putting the workspace executes
the code above to read its level.

Fix this by reading the workspace's level before unlocking the workspace
manager in zstd_put_workspace().

Link: https://sashiko.dev/#/bug/linux-92b08485-a86c-4bb5-9138-fa80c84389f0
Fixes: 3f93aef535c8 ("btrfs: add zstd compression level support")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Adapted the maximum-level check to compare the one-based workspace level directly with ZSTD_BTRFS_MAX_LEVEL under the global wsm.lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index b6de1ff96dc91..bc50da8e8a57a 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -317,6 +317,7 @@ struct list_head *zstd_get_workspace(unsigned int level)
 void zstd_put_workspace(struct list_head *ws)
 {
 	struct workspace *workspace = list_to_workspace(ws);
+	bool wakeup;
 
 	spin_lock_bh(&wsm.lock);
 
@@ -339,9 +340,14 @@ void zstd_put_workspace(struct list_head *ws)
 	list_add(&workspace->list, &wsm.idle_ws[workspace->level - 1]);
 	workspace->req_level = 0;
 
+	/*
+	 * Check if we should wakeup before releasing the lock because after
+	 * that the reclaim function can run and free the workspace.
+	 */
+	wakeup = (workspace->level == ZSTD_BTRFS_MAX_LEVEL);
 	spin_unlock_bh(&wsm.lock);
 
-	if (workspace->level == ZSTD_BTRFS_MAX_LEVEL)
+	if (wakeup)
 		cond_wake_up(&wsm.wait);
 }
 
-- 
2.53.0



