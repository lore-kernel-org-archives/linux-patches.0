Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379704;
	b=iq17R7wdOJh/me5doOUHhKIRpdKOG2kRTyh965fYQk39/jpcyU3OmvWqlJ9AmxLbmBjX
	 lJ1tTaxsCYOk0rq/pCN2uZKToweLUzqyrKA7HHlHwIM6HR6kOUns3v8iHCZvE1aOonEzS
	 mN1lTxESMkm+nvwSzg0Xx5gh6G2rA72J7AKsU5wrzCl83PYNu6+l1HITvEh1W3NWrkOap
	 fD7aTK1On0N6PJF/vy1QvY5Rd6db24v6qKINeKBn0yxqdH8BgVOIb4fX6L6gOn7XOmKCo
	 kecF2aUi3HoqocMDrFTw3hXa0pKQ+LuZCoTke1MzLbkd/gsih+WyWx/NI7hzApX2oSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mAabikypmdsGcDbe5704nAF94VmHYuHLifmwkx68w6A=;
	b=zbR/RnwSA4C8QvISw9dT3P0vbiFfkIynYX2Uxg1IMr5CpD18TUnnFYdoQEz+loGYerpy
	 Khcnx2DKU+VLScgGj7WwpwMFOp/zKeQt//MP3A1NBzUMrefKHgKKpRs4p3tdy0CuIjbDk
	 cP4VxBRVBK4VqARubbHqPQyxf5oMfxwkIc1r6rWDJpDHyUS0LbcMsTc5yygEizyuJmzXK
	 DQ5eWhsskHjFBpWylMRu2lqJ6QuwbnRrrwi9+8ZplcuVauY9tOlNKediST1PVp48hMCYh
	 4WWscgBvaHoA8btR8C2Pg5gWZM26L0KcCIVaI4dMqrygGyaM1399+kbb+onJ1T9V2SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E56jtPBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4DB606A322;
	Fri,  4 Dec 2026 10:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E56jtPBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71A51F000C2;
	Fri,  4 Dec 2026 10:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379704;
	bh=mAabikypmdsGcDbe5704nAF94VmHYuHLifmwkx68w6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E56jtPBipknxASJm2ta8IkKYKdYRMhqYKXfYmtaZ54yJ65cRUQ/txxkhziUKpQ9Gh
	 sQFUwa9CaMJ+9fRpvyOEbKEWRq/ZWARijFwV7UFmgO+7lk9BHVfF8nDoDE8srVCq4c
	 9NcVI5gswULNyrG/Wm+zwOaXdThvYdoCh1//annA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0052/1167] btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
Date: Fri,  4 Dec 2026 18:51:19 +0900
Message-ID: <20261204100703.423312996@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

[ Upstream commit bda65e5115fe66ee0d8cf4ade11807f9fca4f0e1 ]

When scrub finishes, it does a wakeup on the fs_info->scrub_pause_wait
wait queue and then sets dev->scrub_sctx to NULL. On the other hand the
scrub cancel code (btrfs_scrub_cancel_dev()) waits on that wait queue
for dev->scrub_sctx to be NULL. So this means if btrfs_scrub_cancel_dev()
is called right when scrub is finishing and sees the wakeup before the
NULL is assigned to dev->scrub_sctx by btrfs_scrub_dev(), it hangs.

Fix this by doing the wakeup in btrfs_scrub_dev() after setting
dev->scrub_sctx to NULL.

Fixes: a2de733c78fa ("btrfs: scrub")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/scrub.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 0da80e65d798e..a841e57e78de8 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2982,7 +2982,6 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
 	memalloc_nofs_restore(nofs_flag);
 
 	atomic_dec(&fs_info->scrubs_running);
-	wake_up(&fs_info->scrub_pause_wait);
 
 	if (progress)
 		memcpy(progress, &sctx->stat, sizeof(*progress));
@@ -2995,6 +2994,13 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
 	dev->scrub_ctx = NULL;
 	mutex_unlock(&fs_info->scrub_lock);
 
+	/*
+	 * We have set dev->scrub_ctx to NULL, now do the wakeup as a concurrent
+	 * scrub cancel (btrfs_scrub_cancel_dev()) waits for dev->scrub_ctx to
+	 * be set to NULL.
+	 */
+	wake_up(&fs_info->scrub_pause_wait);
+
 	scrub_workers_put(fs_info);
 	scrub_put_ctx(sctx);
 
-- 
2.53.0



