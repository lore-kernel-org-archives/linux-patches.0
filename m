Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444220;
	b=RueAsaguGJl15FPZUk7TmxIASd0csiIy2wn+S2B+vykTSqzWWkC7fa8U2lHcB4C3dvuD
	 366zYo/tyLpXYs0lwFiUOYfO0G8SYWDwtTFJbGcnn2XpHEYDWkZY/IxR1XdZKnqZTLolm
	 J/fVU9Q8aT6ukddRMJlQser8QmgLJYlgOKmYZ9e/sRt9FbseU5jEPTrYR7FBhlVRQ6sYb
	 rWI8pUzTpyw13Pbom5KkdJ+eU4vm2r+/Kl+SQoZYgDEsPbAjIMwcr1QCwlm6BnvJLQEVb
	 7SmQFTYFszWOIuYNq6Hho6sDTPHdCnBwCLtNeIxJ9KibFX1NnWRv2v/p27BPcAAzQzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h76yYjPF2dcTWzwGlXFGouuvpbOh5Z1uQQw7jmJximU=;
	b=2xDARMA+LfqXSADJ8UfpGowmEBOf3uH+DG6yuHJVJxDcxT7GMcfWPp/9KKO59nPWiheJ
	 Xe8zatamk5Rx9DBGD9lhhx3gctBEEWrY7b/TyrUnhCltGNMg4Yf676PRWmSMOI0hn7Aeu
	 oWfT1jDle7Jns83aJUuE7zUUmutYC3vssVsWMoEcLsgQrI2p/IWbTaq0cbtvt57OAGgoQ
	 Mwt/Kzvjpkyw4ZL0vTA4MyIECaEGEHw79leHUDDsBJdpUNtf0Owdb90xoCKMHrqJhnVKV
	 q+2uNvv2J50CwNAJEQGiy4rClpozHRpOuZe4tj/QTNrtw9mD9Rtw2MHGCW57UKYWOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mPwyIBti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC11960A2615;
	Wed, 16 Dec 2026 18:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mPwyIBti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD60D1F0156E;
	Wed, 16 Dec 2026 18:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444220;
	bh=h76yYjPF2dcTWzwGlXFGouuvpbOh5Z1uQQw7jmJximU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mPwyIBtiL06hqSrdeTbjX8hFvuVC1ctpl+6HrPFLWvFXEByMUNZABDuX3Fuv5n6gE
	 IjLjMvq8ZVvKilHhleh0YYWyEqzRKZzuuHavHGU6aQsZI6vT2j1l4HOaSrqd+Dqpxs
	 Ft3hV1Zh3kx93rFEBkovtuRsN/u6i6URQdsg2bIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chao Yu <chao@kernel.org>,
	Yongpeng Yang <yangyongpeng@xiaomi.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 034/540] f2fs: fix incorrect FI_NO_EXTENT handling in __destroy_extent_node()
Date: Wed, 16 Dec 2026 15:44:51 +0100
Message-ID: <20261216145247.152718222@linuxfoundation.org>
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

From: Yongpeng Yang <yangyongpeng@xiaomi.com>

commit 1f70ddb28a3c71df124da5fa4040c808116d6bb9 upstream.

When __destroy_extent_node() sets the inode flag FI_NO_EXTENT, it does
not reset the length of the largest extent to 0 and update the inode
folio. Since modifications to the extent tree are disallowed afterward,
the cached largest extent may become stale. This can trigger the
following error in xfstests generic/388:

F2FS-fs (dm-0): sanity_check_extent_cache: inode (ino=1761) extent info [220057, 57, 6] is incorrect, run fsck to fix

In the f2fs_drop_inode path, __destroy_extent_node() does not need to
guarantee that et->node_cnt is 0, because concurrency with writeback
is expected in this path, and writeback may update the extent cache.

This patch reverts commit ed78aeebef05 ("f2fs: fix node_cnt race between
extent node destroy and writeback"), and remove the unnecessary zero
check of et->node_cnt.

Fixes: ed78aeebef05 ("f2fs: fix node_cnt race between extent node destroy and writeback")
Cc: stable@vger.kernel.org
Reported-by: Chao Yu <chao@kernel.org>
Suggested-by: Chao Yu <chao@kernel.org>
Signed-off-by: Yongpeng Yang <yangyongpeng@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/f2fs/extent_cache.c | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index b4c14efc83cd8..c55d7d3305fc5 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -76,10 +76,9 @@ static bool __may_extent_tree(struct inode *inode, enum extent_type type)
 	if (!__init_may_extent_tree(inode, type))
 		return false;
 
-	if (is_inode_flag_set(inode, FI_NO_EXTENT))
-		return false;
-
 	if (type == EX_READ) {
+		if (is_inode_flag_set(inode, FI_NO_EXTENT))
+			return false;
 		if (is_inode_flag_set(inode, FI_COMPRESSED_FILE) &&
 				 !f2fs_sb_has_readonly(F2FS_I_SB(inode)))
 			return false;
@@ -624,14 +623,10 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 
 	while (atomic_read(&et->node_cnt)) {
 		write_lock(&et->lock);
-		if (!is_inode_flag_set(inode, FI_NO_EXTENT))
-			set_inode_flag(inode, FI_NO_EXTENT);
 		node_cnt += __free_extent_tree(sbi, et, nr_shrink);
 		write_unlock(&et->lock);
 	}
 
-	f2fs_bug_on(sbi, atomic_read(&et->node_cnt));
-
 	return node_cnt;
 }
 
@@ -657,12 +652,12 @@ static void __update_extent_tree_range(struct inode *inode,
 						tei->blk, 0);
 	write_lock(&et->lock);
 
-	if (is_inode_flag_set(inode, FI_NO_EXTENT)) {
-		write_unlock(&et->lock);
-		return;
-	}
-
 	if (type == EX_READ) {
+		if (is_inode_flag_set(inode, FI_NO_EXTENT)) {
+			write_unlock(&et->lock);
+			return;
+		}
+
 		prev = et->largest;
 		dei.len = 0;
 
-- 
2.53.0



