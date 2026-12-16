Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443256;
	b=Cc25s0tFXyb1OwpyYATDkQUUeBS88RRutSsa070TcesqCdW7E/S0QnzTK6oWW8TtiJVg
	 +Skn1rtX7O2P0IupCXeky2lFb7owi/HV6x9JKCrzDf6VUeexGXYable8KQRg/xzNxMG/F
	 dzrXnwjzxJSsg6PwRiJD6izutyAr19+/p5/7KLVWPM32iWjbrDBK8xgqQS+c22wYa2tRP
	 eERMG7j4txb9j01b9JqVQV7WraATP8TOKUFnQmqJlVcpoHEYC84RrgyodDeJ48dlQZF1w
	 gO1oSg22QdhZ65TJdMu39KIRQtPie7ALRP7hiJKPUGLgYxpKEay8cEt7rClqQjcT2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8yrJ+Qvkm9CyasaUXHOG6PsI5yXILmX1gcFtaUtqCeI=;
	b=JNiy6OOihSJqzJ/OVZG0dhI86oiBRJciLtQykQUCnM7D7c0ToyM8YnApErBj9Jdqx97x
	 gra/SRJnUUmuTFXwb17pq4QepT93qFTZbx8t8hFIcbNNCbbI+QTFwQiDMP59HbpLqTYto
	 n6yWHR3E004H2GLto/HEvbrIEz52aw5sKvK4HBHtIgybmW0fH/qRlQp55OSY9aQGe5HB4
	 Ke9TKXlCpHKqeLuFSuQTSWoAdPqyBqRcgJw/BaZ88WjlNrAL/q+RnxCvdCxeKwuoof03g
	 5B5ZXBf5WP6NfhiQAdJKfu+dr/05P9m5wV+k1ELAmE9goL88AtnscImSenvRhuhbj1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+1sIuhw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2445606A31D;
	Wed, 16 Dec 2026 17:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+1sIuhw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04B81F00936;
	Wed, 16 Dec 2026 17:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443256;
	bh=8yrJ+Qvkm9CyasaUXHOG6PsI5yXILmX1gcFtaUtqCeI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z+1sIuhw6Fv6m1wrmyff99KjnQNr50khE9iuXwDqgvz9WbUk3pOAyzNQXLJ4Ew5ON
	 AYkIw3ligykwjwdvIX6rRtvovIG4wBTDsD9QZKp7uZVJIz4Exe6RC4BTJX4fp9ZNq1
	 woSXvlAGY9TPtrgCHvszukSC5+nALbTIySXRl/HE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 283/631] ext4: propagate errors from fast commit bitmap rebuild
Date: Wed, 16 Dec 2026 15:47:39 +0100
Message-ID: <20261216145301.617349441@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
 


