Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441337;
	b=eBVeVmlxFiXL/HAgm/IElVaIi2T3O1UHzvVuTVJySWI66DM1R5HjUBukrUyN7+77+elS
	 fM+0aCwybLPtnT0evBG/4EQcFaU1PVyM8RxOLRD/p4HAdO2oHLR7Ea/9Kn7FsuTuQ3Mmp
	 rqxBH+3Y2ZAMjFDrM+OlJ5DkH10M9rFjC/Yi2+6iUMtqOl+/ZYzUBNAcwfC807bdcOds8
	 Dy9xKes40oBPUX1+REUI8izP8Hd7wJXhX9zW1BM+SNKXXGj9IE4msbg5Z3VRAxG+r9Vl8
	 9HjbYDwYTaE3VZPQ3EwgQnlytghZ9ihABagk7Cc/mVAU+6LzkiqeVlPnYpRTDX6135w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5mb666fltEmSEBnwDiuzEvR6N2uPO0jEas3Heuu8aLI=;
	b=hYJe3ATntykMwBWRII8/Y5Mdt8oPzkw/ZmV0QFVSmEsbOgJ49/wTRmhTY3W7HBsPXyuT
	 YCwXBPxu+30RLpAAndNzVjgC95zuYfOHibdR+KCGKTruM/3kXVxjnVsHS7OXLmiQy4tyJ
	 1NstcoOnAHiQ8ROCqrUm26IQlbcISnSuijEBRx1sxfWN6KC5X5gutI9dhc9wPdMTjUgw8
	 21kNCDZPqOleDgy+9GDXZcWXZOMXyGDQlArtTevKgLJ2L5uHrpCG0WNjczg1faqHeCYHh
	 Mpj6SJUeW5HdlOM4h6GhzoNor1vv9Fr+N4/YXB22LIzdrxldV9ScG/+utbtOjiTrV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXKjrpsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA605606A33B;
	Wed, 16 Dec 2026 17:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXKjrpsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38A8D1F00936;
	Wed, 16 Dec 2026 17:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441337;
	bh=5mb666fltEmSEBnwDiuzEvR6N2uPO0jEas3Heuu8aLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uXKjrpsHycGVXWjJ8Ui5RygckmNpsII80tfLtoVrWvp+SJwfcYEXXY4FjspVVS26F
	 RhXKUY7sQRXG2GACapcpWsrWm+F3YnI1SRd8EmGySETAZERZEUsfWqX/7BpXthh9za
	 lj+LrWvr0yq0MRy7pJ5WPajYmkQmRPXWgA/ZrJNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 350/747] ext4: propagate errors from fast commit bitmap rebuild
Date: Wed, 16 Dec 2026 15:47:00 +0100
Message-ID: <20261216145315.444043470@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: lty <781735889@qq.com>

commit 2c1c8c412bb801c12cd6931ff626e64c45ec9c15 upstream.

ext4_fc_set_bitmaps_and_counters() rebuilds block bitmaps for modified
inodes during fast-commit replay. When ext4_map_blocks() fails, the helper
stops scanning but previously returned success. Errors from
ext4_find_extent() were also discarded, so replay continued after an
incomplete bitmap rebuild.

Return errors from the helper and propagate them through both replay call
sites so journal recovery aborts when bitmap reconstruction fails.

Testing: With CONFIG_EXT4_DEBUG, QEMU fast-commit replay was run using a
temporary fault injection that forced -EIO in the bitmap rebuild mapping
call. The unmodified kernel reported recovery complete and mounted the
filesystem; the patched kernel reported journal recovery failure and mount
returned EIO. Built fs/ext4/fast_commit.o and a complete x86 bzImage.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: lty <781735889@qq.com>
Link: https://patch.msgid.link/tencent_B320F7091730E06C02BAB57D87B0CE363107@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/fast_commit.c |   26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1937,13 +1937,13 @@ out:
 	return ret;
 }
 
-static void ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
+static int ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 {
 	struct ext4_fc_replay_state *state;
 	struct inode *inode;
 	struct ext4_ext_path *path = NULL;
 	struct ext4_map_blocks map;
-	int i, ret, j;
+	int i, ret = 0, j;
 	ext4_lblk_t cur, end;
 
 	state = &EXT4_SB(sb)->s_fc_replay_state;
@@ -1971,13 +1971,14 @@ static void ext4_fc_set_bitmaps_and_coun
 
 			if (ret > 0) {
 				path = ext4_find_extent(inode, map.m_lblk, path, 0);
-				if (!IS_ERR(path)) {
-					for (j = 0; j < path->p_depth; j++)
-						ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, true);
-				} else {
+				if (IS_ERR(path)) {
+					ret = PTR_ERR(path);
 					path = NULL;
+					break;
 				}
+				for (j = 0; j < path->p_depth; j++)
+					ext4_mb_mark_bb(inode->i_sb,
+							path[j].p_block, 1, true);
 				cur += ret;
 				ext4_mb_mark_bb(inode->i_sb, map.m_pblk,
 							map.m_len, true);
@@ -1986,9 +1987,14 @@ static void ext4_fc_set_bitmaps_and_coun
 			}
 		}
 		iput(inode);
+		if (ret < 0)
+			goto out;
 	}
 
+	ret = 0;
+out:
 	ext4_free_ext_path(path);
+	return ret;
 }
 
 /*
@@ -2221,8 +2227,7 @@ static int ext4_fc_replay(journal_t *jou
 	}
 	if (!sbi->s_fc_replay_state.fc_replay_num_tags) {
 		ext4_debug("Replay stops\n");
-		ext4_fc_set_bitmaps_and_counters(sb);
-		return 0;
+		return ext4_fc_set_bitmaps_and_counters(sb);
 	}
 
 #ifdef CONFIG_EXT4_DEBUG
@@ -2241,8 +2246,7 @@ static int ext4_fc_replay(journal_t *jou
 		val = cur + EXT4_FC_TAG_BASE_LEN;
 
 		if (state->fc_replay_num_tags == 0) {
-			ret = JBD2_FC_REPLAY_STOP;
-			ext4_fc_set_bitmaps_and_counters(sb);
+			ret = ext4_fc_set_bitmaps_and_counters(sb);
 			break;
 		}
 


