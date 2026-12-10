Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917659;
	b=1Fplns9wc6FdRCKcpLo4ULMpcj3Uqrn4sguc+zAU5tO5XguoENqt7iQZqjjGtDeEPyVe
	 jlrbeUMJawHahJKPIXwUrBcTwBcNdpMGny/WdvwMJ23hroNyjxhS6Gc1X1v4sxPwiuj+q
	 qxmn+hlp2/xwlw+7okEH60DSHxqPu6Q6IM9E7RX1GxDx+quu34uHymZakeBUOmAQRTL1j
	 Vdt2fBXh7k1faGYNhXvUKTL/dz2KX4x8XYUcSiV2J+cJ7fW67RXMvPMbPv4IOkvdVk+ha
	 uPpiJBOyOAB2h+lON+gTxyn68pTlWt4fFKILpqqYK+ijvibPsVOlBW8czg6zuYq2UMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EFh6/MeSyHG4+xeZgj6aGwhAFKsK4OJe06EjkWVZHmI=;
	b=yomA8cuKhQGFs+hREQOiOn/R6xkkZZnvVQhT3VUpUaaiobrHE/G7fKo+gfIR5ANKOHFc
	 cNS1FmU3bCxwu9N6EEFluRqfytXjS+v0eDbJXUIzpr76Ou9ox26IWXOo0QpJGOTHTSDsJ
	 EmbDHSCxCi5GLNSRSYDEyOqe1fLnHGe64bQ5Sr73+MG8iszpekMZcpx1V9ZKJd7mToUit
	 ntv9ftpN2n5je8/mGIWOap36r+9Nj2aHlMtuL0CwFF+v7wa4EoiQ1ho0K0GAEX0jjMAdU
	 kyf78Q80uc5MFloCwDliPTNO6tXpLa9vSkCl/Qx4qZLGHAlkrdwIcFEyx6xhZhnO4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cI+JGA9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7135F606A681;
	Thu, 10 Dec 2026 15:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cI+JGA9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F77C1F0092B;
	Thu, 10 Dec 2026 15:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917659;
	bh=EFh6/MeSyHG4+xeZgj6aGwhAFKsK4OJe06EjkWVZHmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cI+JGA9VYfATtv2UCNAfxU7EDErc9MaX7OZoGPc6V8nyUy5Gqe3HhDgmPbr/C4wHE
	 Zmiq6mtSIqz+9Ke8uSJxMdl6s11YxuFU0ZfN8+0Zdhyk28QKtBmTX94W9DBjKIhw5R
	 kUDHMwch+IEb7dZdcKZvpRHetyEytiA5B1OwGb74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 307/443] btrfs: zstd: fix UAF due to race between putting workspace and reclaim
Date: Thu, 10 Dec 2026 14:38:30 +0100
Message-ID: <20261210134028.270676166@linuxfoundation.org>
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
[ sashal: Moved the level check in zstd_put_workspace() before the unlock, using the older global wsm and plain ZSTD_BTRFS_MAX_LEVEL instead of zwsm and clip_level(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index dacbd8dbf73d9..e1926f91d0f97 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -308,6 +308,7 @@ struct list_head *zstd_get_workspace(unsigned int level)
 void zstd_put_workspace(struct list_head *ws)
 {
 	struct workspace *workspace = list_to_workspace(ws);
+	bool wakeup;
 
 	spin_lock_bh(&wsm.lock);
 
@@ -330,9 +331,14 @@ void zstd_put_workspace(struct list_head *ws)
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



