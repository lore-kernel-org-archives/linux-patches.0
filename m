Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910731;
	b=sLhNklSjjZi2Y+8yAf4Sye7SUSQ7VK7cFzb7vtHN37bDGp+1muzXCZpLe3gdCAIttrc2
	 Ho7ii6OPxdFG7Tde8eCByiIvZj7zaYUNkkxVWKLOBbbJIvnF/MJf4JseTzngyVoZ3+GJG
	 HnDlf54ym0gDTXnFf7uj5qYCQX+GClUCxgxRdR6ksPgYvKCYMmIjj7dUjLGv1UukvslAi
	 gPae+m2h0sHSF49CapFuvkSdGai36AzAS24cXVHieRPvVuxRoOh18ilCiISBN+Ktwv2CC
	 V0WWZGwyByHc7+GIq7ciQTyhfDUEhbaLYOB63aV1NjVFzee1btHl3BqbxWGGCdpC4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUyJ9eQVA1X17tZNcwIky1qsSuYj5jx2hzJorug4mYs=;
	b=dV1OL0v7Aj3oE4DZi6AQ12KPGxHh6EKcQ2DVI5GFj9jI0NjE76nxI674OD9+n9pWuE9V
	 v5I1Dd0fw+NPhlYRYCJtp6jweXl7NbNcYDobu2VwLK4nm1utOJ/5XXAEm5f9YVyCzBtb3
	 rcG1UaW7QvhZAdc3ccco9yOKM3cvfc3HJuiOoBZPGDK6RPQ7mJy38s6xJgLsfGy6E3+2y
	 SQXLptDhhE8MW+FqZPGDqSnmmpj7MmIooDFurLTQsZqdddavLq+3qQ7/NlD8Bjx7o+2f2
	 0SJtayfzBcvN+KXkEIvZ+VkaqqcKj8n4yzKNb4N4HMC8TMNmN7XZB9Co1Ub82gJBCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yazE0BvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC00606A31D;
	Thu, 10 Dec 2026 13:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yazE0BvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3DDB1F0092B;
	Thu, 10 Dec 2026 13:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910731;
	bh=NUyJ9eQVA1X17tZNcwIky1qsSuYj5jx2hzJorug4mYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yazE0BvJjwqKMZXJWmERzEaIFOGpRiqlFJfWM4jGH0al8F9FxggEkd+cQvejNmmGu
	 3e39X1p5ihhwUNFY7awfYuX8OVncOt3TI/0xAzRTJlS97VWeTOXQGD0VReVg4IzYEA
	 PAzspnBmTdpwYccVXIS601WO8S4ovuBDUa2DpW9E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 217/509] btrfs: fix missing device freeze allow on btrfs_rm_device() failure
Date: Thu, 10 Dec 2026 14:36:04 +0100
Message-ID: <20261210134029.122622817@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 1ecbe67842a0070147ecc647ecb5d34388b363d9 ]

If we fail to remove the device stat item we return without allowing back
the device to be frozen, as we previously called bdev_deny_freeze().
Fix this by adding the missing dev_allow_freeze() call before returning
after an error from btrfs_remove_dev_stat_item().

Fixes: ae5067f1533e ("btrfs: deny freezing a device while it is being removed")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/volumes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 868016975738d..f2c3ebbe5cab7 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2444,6 +2444,8 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 	if (unlikely(ret)) {
 		btrfs_abort_transaction(trans, ret);
 		btrfs_end_transaction(trans);
+		if (device->bdev)
+			bdev_allow_freeze(device->bdev);
 		return ret;
 	}
 	clear_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &device->dev_state);
-- 
2.53.0



