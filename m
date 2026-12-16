Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444340;
	b=dbGUvmyhgrRJYU+0lUfmoO6JTSNnTngZh5cbUYOvK6sxChWsh3aCntCIgcbZWgT9XbHQ
	 3LmtQ+EkMiUtJ/8MrDt0bSryliIUp80PW0hlHL+k/mhAzjLgFpyMLq9Jbu6YRCAX/NwGo
	 zPCy7b5MUtOiFC09MAX4grLeX3Z1d3JktUEN6NV9MOC1rowhZfAccvBIg5ny54MTngSgl
	 Hib3NRIinu6QlkpTXLbOGInJCIUB2iDr6uSQtUlXwNSBcBntGnPr2ngbL1/FH+a2T+I/8
	 nxzr+NZDQP2O4dtztJjVp90tjG9s/jgBFcGzNYomVWWm4NbSSzZZRUvNki2U4v204xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+2W+wsWRes1iiM5+N7ReB/Fw1edV1XD+BX9GYkGljNo=;
	b=tSBox3s9/hm1KIrMgWyqMsutLmPeBTj63ptAI9KC6qUQr87Xdjgy55miD9cmWEZ2zH6k
	 5ysQTfvKRRZM01gQil9vGjlfZwMfZGbD+ldm5w3hMNmhujwriBuZft36e6B8DA/FJaqta
	 9ro3MUmF2Z9JWOVIbn8QE9S10HvI+wllgsbo8MtWEqMYn0Z+i+K1c0s1hsBjCzlytb3lW
	 ceoszAjVg2Ey8nGBVZkGH7uBmXCTfuB0XfE9ORWGfbD/nYBhoZtAAMu96j0Q/PAGQxl1r
	 OPw8yMbgAzClfWrgqJEIYssjBP+a3u/uh+jIAfzK4djRBCnAGvZI1Yys72aP612AKIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TdJwiSg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FA8606A690;
	Wed, 16 Dec 2026 18:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TdJwiSg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99CA1F00936;
	Wed, 16 Dec 2026 18:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444340;
	bh=+2W+wsWRes1iiM5+N7ReB/Fw1edV1XD+BX9GYkGljNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TdJwiSg/7CysWlzXhLMruL+BlcUcut9AHZKg52NmkUO+g0vxtXjGTQLfljkdKgiQS
	 OkLzRXarcXQ90kw4Ee+7i7F8jD7wMLMPQwtZm7RmioQGcTdg15mw33BFZBeGoWt3/x
	 o+gGaGwc7szFqWr7XIq9I3oZwRqNaxYBo4XjHIQw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chao Yu <chao@kernel.org>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 076/540] f2fs: fix to avoid NULL pointer dereference in f2fs_issue_flush()
Date: Wed, 16 Dec 2026 15:45:33 +0100
Message-ID: <20261216145248.208558522@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Chao Yu <chao@kernel.org>

[ Upstream commit b3d83066cbebc76dbac8a5fca931f64b4c6fff34 ]

With below two cases, it will cause NULL pointer dereference when
accessing SM_I(sbi)->fcc_info in f2fs_issue_flush().

a) If kthread_run() fails in f2fs_create_flush_cmd_control(), it will
release SM_I(sbi)->fcc_info,

- mount -o noflush_merge /dev/vda /mnt/f2fs
- mount -o remount,flush_merge /dev/vda /mnt/f2fs  -- kthread_run() fails
- dd if=/dev/zero of=/mnt/f2fs/file bs=4k count=1 conv=fsync

b) we will never allocate memory for SM_I(sbi)->fcc_info w/ below
testcase,

- mount -o ro /dev/vda /mnt/f2fs
- mount -o rw,remount /dev/vda /mnt/f2fs
- dd if=/dev/zero of=/mnt/f2fs/file bs=4k count=1 conv=fsync

In order to fix this issue, let change as below:
- fix error path handling in f2fs_create_flush_cmd_control().
- allocate SM_I(sbi)->fcc_info even if readonly is on.

Signed-off-by: Chao Yu <chao@kernel.org>
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
[ sashal: Adjusted context in f2fs_create_flush_cmd_control(), which declares err at function scope here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/f2fs/segment.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index ef1b80827fb0a..92e54a2ae5ab6 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -672,8 +672,7 @@ int f2fs_create_flush_cmd_control(struct f2fs_sb_info *sbi)
 				"f2fs_flush-%u:%u", MAJOR(dev), MINOR(dev));
 	if (IS_ERR(fcc->f2fs_issue_flush)) {
 		err = PTR_ERR(fcc->f2fs_issue_flush);
-		kfree(fcc);
-		SM_I(sbi)->fcc_info = NULL;
+		fcc->f2fs_issue_flush = NULL;
 		return err;
 	}
 
@@ -5067,11 +5066,9 @@ int f2fs_build_segment_manager(struct f2fs_sb_info *sbi)
 
 	init_f2fs_rwsem(&sm_info->curseg_lock);
 
-	if (!f2fs_readonly(sbi->sb)) {
-		err = f2fs_create_flush_cmd_control(sbi);
-		if (err)
-			return err;
-	}
+	err = f2fs_create_flush_cmd_control(sbi);
+	if (err)
+		return err;
 
 	err = create_discard_cmd_control(sbi);
 	if (err)
-- 
2.53.0



