Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917504;
	b=AwUMN09p/hZW7YLdBXFiz3uUOVmwD2XaVYz0lR2Xbf5vBdKzUJz1cBTUjXtrVsTcMtrE
	 K16UEvX/qCngRNxD4o5centuXWULw5z8WpMiCpgNcKL871+nhZp/y7VrsI+IIHy7WA8Hc
	 MeLH4FchQjMiV0lE8Kvpt1FtrIL3xoUwCCsXfYtemtdbUQ4Xq5dGiZZTpsvutFjsc4n+p
	 3r6V+M6NSVN9WCWKq/+rvODwnHwEgHLsg7M+ce6XX4kzENeVUxaE+YSPm884btyPaC5tK
	 L4i+hADMREnpXA9zXKguzPd4/gSyncve+tDnui0AiEBKTHJj0FmQ7zh2MBDaD5Z7j9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RiJqTTQJ/a2jPmpvib+De4XgzhoZxbh2AdWbQHgfaQY=;
	b=NbzBEjTFcUJ2l4JqXYwq49HcUMGTw2R2USrIc1Ht63mHpwvTuhMZ6eE18h/0UzE9emAb
	 GyHwg+tjTdG+1VlkKKz/WMM4RLvpG449EksLHG7YadEN7/w8EzM1MW6WiNVw2oK0wy6p4
	 8JVWIwTwPip8G2HDKNLGN9oq0WB5XjCMofNEeYsYdp+7C1jeM4sMYwJ2ATfRyf3wNFir6
	 1ziN2kV7QtI5c3OsCKANo5pkRybhHsWCYOtoKIX2sduAQu56Xyj3XAHCuz6VANdYWnl0d
	 RweAA20YKJbYXf+1MTc0XAQ8MPGpzIeoBsQ7HXj/8l3hWHUAvj5tWSzefDpqvgmzGNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kUARpOf9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056D8606A325;
	Thu, 10 Dec 2026 15:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kUARpOf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD931F00936;
	Thu, 10 Dec 2026 15:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917503;
	bh=RiJqTTQJ/a2jPmpvib+De4XgzhoZxbh2AdWbQHgfaQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kUARpOf9E/4NE6dJv88wyI5RRhth+TmfeXoSk0KQDzyIpPM1OpdkK6PdvL4Zh9+Z6
	 YQEiH/EnevXxEWxOLdrJz/1b0Tm2kz/8o+7SOo0/TLj+iYhDPYh3crI8LCA1YLPvmE
	 Gdl66X3Dq250V3EQP7hSHqekz+CvrTWCT0RY7c5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 253/443] btrfs: zstd: prevent leak of workspace below maximum level
Date: Thu, 10 Dec 2026 14:37:36 +0100
Message-ID: <20261210134026.846592176@linuxfoundation.org>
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
[ sashal: Adapted the context to the older global wsm zstd workspace code, and compared against ZSTD_BTRFS_MAX_LEVEL rather than ZSTD_BTRFS_MAX_LEVEL - 1 because levels are 1-based here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index 35a0224d4eb7f..dacbd8dbf73d9 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -314,7 +314,8 @@ void zstd_put_workspace(struct list_head *ws)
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



