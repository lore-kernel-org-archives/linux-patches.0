Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916207;
	b=cY0T7H7nkOoIoxAJzpT2pmCAKw4tvxD+OeSmvshetyUyB14FQsgOl+gMEDwZ1ieOBf7V
	 R/PHteil1eTJveHtJe2NXTQ5bd0RBwkBQhSewNWf9i3Pk/K9pSiM9N2l41T78vx9F1+lG
	 g16xbuAQgRBP4IfpDGxZ54yQ0orY1QwlzQ+NL865tb/XTEDvtsEfH69lrNxC3j5KJZGM9
	 uYYC/ylw9J/XtnPAjR1Y5VNZHamXK9E9ug3dbNKblsxcvwLbgzJtNeg5v3t1Ne0Eo90uu
	 WeKNgiJDiCZVs7zT55/7nq+flpVk1AwVi2IuHKHqtTzvqIA8W59hQ2WJP8k5/ut1hiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LI2h8u5zQeiEOPJfC92tCvN2kZiaLkaPV+oKPyG25M=;
	b=mKcBdV+2V3oWyrBtmHR4APUFS7W42wgocfuBx/nQoc5h6zu3P1wJh64kuFzNkRRmgyN6
	 V3wiQsrUsUTcFdE70wgUKq1AANnkZjG0iaw0tXTejF9DULvQmtXXQC5SYk84QntcYhUDK
	 Pap+4k6S8IYjqp3V57YpQgT3FIaYd7viSEnj2iiipWaM2L6GGVql5sK9xUPrCOtR4Hyvs
	 3tp4XuZCCq+JZHZ/FKMNBY6sK2Y8G0Z4zZPTiPRgoI2mR2ECFHPDa9mlcEjsE0FVrcXbE
	 5Xt9PXq1YyC68X5RTqri6pcLZZKPo2FfxZml9K+axvXJOcnBj8KdBE8/suq9FcotRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AaVQKOFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9069606A325;
	Thu, 10 Dec 2026 15:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AaVQKOFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0675F1F00A06;
	Thu, 10 Dec 2026 15:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916207;
	bh=9LI2h8u5zQeiEOPJfC92tCvN2kZiaLkaPV+oKPyG25M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AaVQKOFGKNjOYHYN5vFTyMpHoEb/zSb1FBMdARXd1ARhw7ES+e4078ejjl+HwMz+f
	 /HtIWl6h7XMI5HhY1td3QkxdBgKXPFoVzJlnBJAVdf2abnszPwzmvFOSaUsrusYAQv
	 XL0Bdp92nQMzMcgyXQKGXMpbbW+3lMdB8rkTmg0k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 296/502] btrfs: zstd: prevent leak of workspace below maximum level
Date: Thu, 10 Dec 2026 14:37:24 +0100
Message-ID: <20261210134031.025490999@linuxfoundation.org>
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
[ sashal: Changed the workspace->level comparison from ZSTD_BTRFS_MAX_LEVEL - 1 to ZSTD_BTRFS_MAX_LEVEL to match the one-based compression level. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index a02eb80ebe2ad..b6de1ff96dc91 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -323,7 +323,8 @@ void zstd_put_workspace(struct list_head *ws)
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



