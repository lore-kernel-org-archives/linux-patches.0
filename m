Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438525;
	b=dBVAgEk3+OPcamC1x2F0lENnI54Xo9V9HHOV89ioU/r87NO/mTcCeMqTuVyxie8Ytr6W
	 lhiCR3jGWpeYlVdphc4Z4cLC7imHM7gfSSQoKMCva7/Ioy/5l2nUGaCr2gQ1CdQ11FtGq
	 aXC9YoL10A5VuIzIKqOl5HmBxNDxWrD+s+fLge3ktr8woBC064cr//gNmzCi9eplk8mJk
	 henbYfNWmhOTGLR4MMwbEuiLaGAAYiySz5CZAgc7aIdrkC975EkzViKpwIuqe9DAY5GG6
	 EfN1h2IU87xGBThTPLo5MznGglQhUAeD493sd0i5uiCXcwWmZDupVH4icYToAf6XYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvlD6UcnJ0KAvuMu9VSz1i/OBp9AQkYnCnMupYgWsKo=;
	b=fUydO6Z0rwQPgDctUK7pnpaolC+WoqMdKrBSJRTPO132e6apoRmd3z89MvwiEMgmdvj5
	 s1e2xdB0Ol/ZX4YE5IlPt+hra6f3lmCMOcScnBz4FQ9ZvlLYzy+6x8s9tt/21ki/CkSNq
	 AIUs8ziF/Pa3s+th//xdhK1C9OXfcPEKqPSgqJkCheKEfTGGM2/F9jZR7TM4SLVsgqbIt
	 HQbpALaXnUJ/2wvh/9f1Lsu8I4NtfLeBLKbucPOgrBmbEbzyMWRyDArGHRrYrnr6wDwI0
	 GSB8YFFmyeKa3jIvtozoQUOk4YprquubFjGnxRqYkeITGOWGEI5/3xIM5VOjGrlR7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OyQYuwCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14034606A31D;
	Wed, 16 Dec 2026 16:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OyQYuwCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653CA1F00936;
	Wed, 16 Dec 2026 16:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438524;
	bh=kvlD6UcnJ0KAvuMu9VSz1i/OBp9AQkYnCnMupYgWsKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OyQYuwCKnRVz3CDdtd1cWjzEOsyOC6ZgkKrxokYlS31JG8n56hGr9XrnHTAgA8GUG
	 vFIpj1GX4V5pN9Kf6ZL4+De8ztNoCPsPbofD4on3+2MDNAFxzkD+UZerpsTlqYA5El
	 M1iN0GY1XGFInbeMrjYZs6oFrVNTvyQOjVDTpvaY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 374/986] ext4: propagate errors from fast commit bitmap rebuild
Date: Wed, 16 Dec 2026 15:43:53 +0100
Message-ID: <20261216145338.182453514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1935,13 +1935,13 @@ out:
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
@@ -1969,13 +1969,14 @@ static void ext4_fc_set_bitmaps_and_coun
 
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
@@ -1984,9 +1985,14 @@ static void ext4_fc_set_bitmaps_and_coun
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
@@ -2219,8 +2225,7 @@ static int ext4_fc_replay(journal_t *jou
 	}
 	if (!sbi->s_fc_replay_state.fc_replay_num_tags) {
 		ext4_debug("Replay stops\n");
-		ext4_fc_set_bitmaps_and_counters(sb);
-		return 0;
+		return ext4_fc_set_bitmaps_and_counters(sb);
 	}
 
 #ifdef CONFIG_EXT4_DEBUG
@@ -2239,8 +2244,7 @@ static int ext4_fc_replay(journal_t *jou
 		val = cur + EXT4_FC_TAG_BASE_LEN;
 
 		if (state->fc_replay_num_tags == 0) {
-			ret = JBD2_FC_REPLAY_STOP;
-			ext4_fc_set_bitmaps_and_counters(sb);
+			ret = ext4_fc_set_bitmaps_and_counters(sb);
 			break;
 		}
 


