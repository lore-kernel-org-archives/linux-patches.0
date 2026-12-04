Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379681;
	b=gYJCHaGrIqmZnWKJqgm453yM1NphK9Ep0I2QwffYEAor6/jPxmGM+1if1p6nkRGPfZX5
	 FkACb7vfebxVlwziIeaJj6eer3CQRjefpahs/QES/sFEsZVQK9k3eSzAdWDBor1CGCvkZ
	 wkt2gVNLZ6vE0G6HcZwjwq1Knu3+VrNhN70YjEEG/2ngWxIzAr3VSLlhXXI1MHTcQiofp
	 Fu5PcEfnFsGP+pptTy3BOFPU9la7zmu3Q9rLv47oCwk2/zFPw0i5iBIBG+b9V2PBepCqE
	 zkt7b5bnvFfAaN1Xbz1fg8XIWDLM5NwTMXS+pE+X54IaYNI1VdOjl1McVoQ8fyLSVHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7FtDAg/tHgcMxQs5/5unwJXktqqCz/wMseNK5+QFXNA=;
	b=Nw/h1Kysh06zsM/hv99IUJ67NdymKII7+fAlv0lnSFsZhy1gpVyphn52lmfQdE5UxjNF
	 1Ebc4xJxnZ0PTDt68ndXz7xIPxmEeUIoDUkKydDDVkaoEDoLABvn9PIpBN/7kwFLbJj4u
	 ZJMs+8hkSk7yBbw7pSVYPzxidoPoIt79s8zRaSKVeUV/Ob8DEJbBpUSBEM3vasWDw2xVn
	 phP5hZIZlK4nXyvowjf4evkrwyZ+HizBWuW4qsIJbMT6MjHvBh92vBi0PXo5MQ0G1s6C6
	 TpoF6OijqmoVPBFe1EOMgMkP0l7z5WmrXTvbzaKBsSakIbhxZ4MMfWFvk4IsOZHZcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cAnbaR/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2C7606A32C;
	Fri,  4 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cAnbaR/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEF971F000C2;
	Fri,  4 Dec 2026 10:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379681;
	bh=7FtDAg/tHgcMxQs5/5unwJXktqqCz/wMseNK5+QFXNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAnbaR/SbXJjBn5CF99MqF4QPHG1wK2UbWVlrwn/ZK/fmebH+UWpVT2CNmX1p7baZ
	 /+nmkUs5RWRZ9ydgL+zF/c3CYiUsomn+4fwvfLp8EyVzzcPu1gqHQmmAtsul9Nl24T
	 SRYr045tp9eE8msptSNfPvWdJpIr3In2knBDizWA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0036/1059] btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
Date: Fri,  4 Dec 2026 18:52:47 +0900
Message-ID: <20261204100644.979745336@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index d06b26e1dbea7..77569b363a3e7 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -4424,7 +4424,6 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
 
 	wait_event(sctx->list_wait, atomic_read(&sctx->bios_in_flight) == 0);
 	atomic_dec(&fs_info->scrubs_running);
-	wake_up(&fs_info->scrub_pause_wait);
 
 	wait_event(sctx->list_wait, atomic_read(&sctx->workers_pending) == 0);
 
@@ -4439,6 +4438,13 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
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



