Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911286;
	b=M64NWKv+DdH70eWh6QSK3hUANdGmnVSn5YFqAh9abQcI+48tqR9Ls3JIsFIeYPHhViuH
	 AFTGI6a+rLYy9F/tnqubPhMbgf9NM0LFmpyFmwY6tOHDS1/tfBpYPyhl0X2PHl14qLleb
	 zfG33YDhjO4Jq8m9ftRc/Al0tgOddXM65TA3bbxUWkhsphbkEqYMhytJWci/kRF9/5Go9
	 cDYTYR364a9sapDtDW7hW+Ik9ioAc1ow1G1FCiaHod9N9o9sAjavqN+cgIbpv+R5Wd6C+
	 usupR/72JJcpNHSycRBdmT9dGUkl1lXLfy5cZCWgx/gKr9Yw5c+fyBj/IBxPbBMEBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VE/X9OnxL1io5m7TWIUwqL9EP3xVQWX5ELT8y6VXwQY=;
	b=sZ3yIkSjlSOaWHzA7M1XbjO9cNPNA4EpeevO7wjzDJ31I1TKTjqOaGNXWqvtJY84Bl6y
	 D7ONqiRj2SQCf8qM1AakXHN6KYuzpQetjyRTnUrBry75fd336oloPNPpNMUJStgowPFYs
	 uXm7Qh2JFOVMLi6rC06WjYEQRMmkvylr4swk2G5KCNgNFJX6HmRbsUq7UKFsmYZtH7Yta
	 3pJ79QNvjNo/jP2KZ5DGazP/3CsLZhtkXuXb26svhF13VAZo3VzZ7Vo6j0o7ackklzEg0
	 djwMoLbeYYVYPee9rJptQ2zBxQP27Lwv+xPvRUGC8yAHQ4CMqGBWWraGFORjmw418ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k8YktoWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905F7606A31A;
	Thu, 10 Dec 2026 14:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k8YktoWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4821F00936;
	Thu, 10 Dec 2026 14:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911286;
	bh=VE/X9OnxL1io5m7TWIUwqL9EP3xVQWX5ELT8y6VXwQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k8YktoWuRf2nar5UiMUDsd7LSVVG+v+SSrKe3Q/tKXCa1VGXAgdhkBnkUnSparmhf
	 UYBOxk+/D1jzCfzKH4yIEwOVW4J8YxZhI7qIxT703samhqxKqhPhwUrikTOrj3otYp
	 ZjlyC0it1MisoF8L8202vgtWwH0J4+ws1QCU8rkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 373/509] ntfs: fix rollback after MFT bitmap run coalescing
Date: Thu, 10 Dec 2026 14:38:40 +0100
Message-ID: <20261210134033.245036501@linuxfoundation.org>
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

From: Xuewen Wang <wangxuewen@kylinos.cn>

[ Upstream commit 4d179eeb91a0ffd1e9c86484e2febf4dcca1137f ]

After the direct allocation attempt drops lcnbmp_lock, a concurrent free
can let ntfs_cluster_alloc() return the adjacent cluster. The merged
runlist then extends the existing last run, but rollback assumes a new
run was added. A later metadata failure removes the old mapping and
frees its first cluster.

Record whether the allocated cluster is adjacent before merging the
runlists. On rollback, shorten a coalesced run by one cluster and free
only that cluster; remove the new run for a non-adjacent allocation.

Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs/mft.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index fb82ffa0b60da..89288b794348b 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1440,6 +1440,8 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 					"Failed to allocate a cluster for the mft bitmap.");
 			return PTR_ERR(rl2);
 		}
+		/* The adjacent cluster may have become available while unlocked. */
+		status.added_cluster = rl2->lcn == lcn;
 		rl = ntfs_runlists_merge(&mftbmp_ni->runlist, rl2, 0, &new_rl_count);
 		if (IS_ERR(rl)) {
 			up_write(&mftbmp_ni->runlist.lock);
@@ -1454,8 +1456,8 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 		}
 		mftbmp_ni->runlist.rl = rl;
 		mftbmp_ni->runlist.count = new_rl_count;
-		status.added_run = 1;
-		ntfs_debug("Adding one run to mft bitmap.");
+		status.added_run = !status.added_cluster;
+		ntfs_debug("Allocated one cluster for mft bitmap.");
 		/* Find the last run in the new runlist. */
 		for (; rl[1].length; rl++)
 			;
-- 
2.53.0



