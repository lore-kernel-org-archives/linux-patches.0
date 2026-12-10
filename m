Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914739;
	b=3omBaY/R/4SqocchsJJzqfzx899MUCBolsjkr47yC1bsXFbjgQA3T4NwxAF+0nWk/3Uy
	 XEG6dUr9pnNbX/zFbYHwpk8w+4mXrRiXrOSbQeebvJhmx7UcVZcrUv7fAIrznrXLSOhrt
	 h45+EZQOTcZVwY6mBK2ZXDBhFbfLWWcjmSWMZ6mURq56TrQ4NZht9U5A/d0RJq2Kk0PrB
	 zIwwvhsflxc2pqr2mLaZcHEawZd4sWnyIjjTKcxAxsXN5fM2OrU/0dLzMtByB0V+DWOt9
	 LysAc4LBaINJRkGPKWZXjvv346IZauFpa9h/yHVwG/aMyK78A9AsmgVy8vij9y4h1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3S9TQAzSuByaRqWjq9q0WJMwmOCt3GPsdUYIzw27Lc=;
	b=4KmhDO6HYeXVwL4y6+zzrL5fVTX2p4Aqjpi0MGmcxParYsB74xKMw052ScpkKDQnwsmZ
	 fx1R8GRY6Qkps5jU1uaQf0tIeNoLwG4jWXy3waVzk0m3/nNDJlpaReaJ/FMerOz9auMGZ
	 U4u+Us+i4J095xAA4PdzvspycD5X7/zhcTUI9QcbYnB+LjWXHM4KgoPFt/SdXO64c8E5Y
	 pviOr+/9jdqo46CAtKlyPnoBZvjVXyjNgyTVyKG24m7Jh20Q3mVMuf/slWUFyZsDJnnYz
	 o41RWxn31Z8FhH2ViC5pfjnlXha37VWHVnIgYcnpiMPgCGxjoGhkeFvI4+HHPJuQM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mGi2E9op;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036DC606A33F;
	Thu, 10 Dec 2026 14:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mGi2E9op
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BDC1F00A04;
	Thu, 10 Dec 2026 14:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914738;
	bh=H3S9TQAzSuByaRqWjq9q0WJMwmOCt3GPsdUYIzw27Lc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mGi2E9opXcjKtXVgUdzmYa0T/llIY7c8VPNSHCnNTTj7D4Fa4fZuqytjuPBb+oyDr
	 dTQ+iUTwLRP2Bn0qsnk4IEq6qZy7OFIWt0ErcIKwVWP7eka0qK2uEGBKj5rFXnqyt9
	 hHb+4UiVTzY1SBXaIn3Q1gQOrZ9b7rEBKz+Mquyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 375/592] btrfs: zstd: prevent leak of workspace below maximum level
Date: Thu, 10 Dec 2026 14:37:26 +0100
Message-ID: <20261210134041.847686407@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit bb66a38f5812f2c04abd4eb6e586a12b5a95172a ]

When putting a workspace we always protect the workspace for the maximum
level from reclaim, since it can be used not just for that level but as
well for any level below it. However the logic is flawed because if we do
the put for a workspace at level 10 for example (maximum is level 15) and
there is currently no idle workspace for the maximum level because all
are currently being used, we don't add the workspace to the LRU list and
that can result in leaking it if we don't get more compression or
decompression requests for level 10 or any level below 10.

Fix this by skipping the addition to the LRU list only if the level of
the workspace matches the maximum level too (besides the list of idle
workspaces for the maximum level being empty).

Fixes: 3f93aef535c8 ("btrfs: add zstd compression level support")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Changed the maximum-level check to compare workspace->level with compression level 15 instead of its zero-based index 14. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index 732a84c0f6b1e..9b3e60663f464 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -328,7 +328,8 @@ void zstd_put_workspace(struct list_head *ws)
 	/* A node is only taken off the lru if we are the corresponding level */
 	if (workspace->req_level == workspace->level) {
 		/* Hide a max level workspace from reclaim */
-		if (list_empty(&wsm.idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1])) {
+		if (workspace->level == ZSTD_BTRFS_MAX_LEVEL &&
+		    list_empty(&wsm.idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1])) {
 			INIT_LIST_HEAD(&workspace->lru_list);
 		} else {
 			workspace->last_used = jiffies;
-- 
2.53.0



