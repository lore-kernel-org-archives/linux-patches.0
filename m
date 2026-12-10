Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915018;
	b=J0BeY9+dCRp0hIPI76dQQraZFbkxsFwg18dj1d3yaCapvVwssMtV1NqsGctJZHj/DZEL
	 V34/hWgRjWAbq6zYJ4t29aO4RP2xs2+ilrjmpdbueC1MvclUx0/bfvtF142MSLs/BkFz9
	 8LI7Gw/g2lTRIObIOHEyXlEynwIiFFLpuQHcC/fqOSxCzv/wTuyheVUB/izUEiin09PSk
	 l6NuaO7MjPIwUpGVKeFBFItIFU2I7SsOXP8QhrQY1kv8EKHvi3wICuxbw7ISatdILflLH
	 lSg0E/Esck4pXZhWrRnt+6oTXKL7zy+yTu1/YkEHG5TdjTQjIwGFt03EnadzVQRZjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N0ZpOPBU1K7uoGzRcofZIeYDXPqUyib88nF1ZnKRktI=;
	b=Vw7/a8FpVTAnKt+zrPPAyQRiJHSUEgjAz+5G7JB1L3I3fZLwwRfAshaW6NVVchrws46f
	 8bATx/PmaAETqQYE/+0flqoECjOVd2fbvXwsDlx7ElSgx+//yu0zS83DUOhHDSim8KX9I
	 ZStuX6fB9wsW7tsoq3VlxrvNUyBEiIKYLcvQ+1HlNSdrfRTfT8q68cINmtozjs7RKVxwi
	 V38J1wrqScdDHK3fpqWL8IQ8EyKvTV3d6grUIywkFZn/nBL6c/eZX9UQ0z+mrzmZbgZrE
	 HMtT7I9UoY+k7n59QbUYmjVg58iIrEBQDMmhYofJdDMAs0FfkLouekwKh+vLn+vpr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8g1YRJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D0E606A31A;
	Thu, 10 Dec 2026 15:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8g1YRJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66161F0092B;
	Thu, 10 Dec 2026 15:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915018;
	bh=N0ZpOPBU1K7uoGzRcofZIeYDXPqUyib88nF1ZnKRktI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r8g1YRJU2DTHtn/a9TVfaqwtWuJ85s539HvZ8LnFRW41uVmphoUsNLwMOCPjgi1jU
	 N0MOVchCfb7zYTl2OLFRs5I6PpXjEZyEiG2SP7cfWC/mKkqvK1TgmreaSbGG8L++qA
	 mNLRAfHO7WykMiYIkn7OpL/hJZ4dlx2iV3DM5AiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 436/592] btrfs: zstd: fix UAF due to race between putting workspace and reclaim
Date: Thu, 10 Dec 2026 14:38:27 +0100
Message-ID: <20261210134043.313602478@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced the per-filesystem manager’s clip_level() check with the global wsm manager’s direct comparison of workspace->level to ZSTD_BTRFS_MAX_LEVEL. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index 9b3e60663f464..f6a0b38315e99 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -322,6 +322,7 @@ struct list_head *zstd_get_workspace(unsigned int level)
 void zstd_put_workspace(struct list_head *ws)
 {
 	struct workspace *workspace = list_to_workspace(ws);
+	bool wakeup;
 
 	spin_lock_bh(&wsm.lock);
 
@@ -344,9 +345,14 @@ void zstd_put_workspace(struct list_head *ws)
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



