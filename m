Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438542;
	b=Vy6kYbkoLCSPgQPaKiDzeEfEuL2HqnFepVKq6/LswxQqp11uaa2wy/QC0HkTdEEUDz/5
	 mbSBFQGIJX0C/EwMl1qplL4QTwPmGctElWOQimWD5a+sGwsg1iovun3AWv0tbXBLbsdpP
	 ndibgzO006qjQV0HNtoI3PoHG59BOsvOGgQlsaco/57j5lgcEAYQ3Z76REkkjHaf1ptWb
	 ZbcTof63NTWFh2vGn0Cu6Az5eTf41vYp5xj5HiByk6o6P8ft1rRMRNnt6/iVv5ULA3jcH
	 gx8AR0MY+aQkIQ3Rg9OlIxBMeF+gBNyoX/1eAdhgFVgig6/syNI0Tlp9qUZuu6uG5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnPIJggkfXLNMGr5Ss0pU5kTA8GnK5H8NNDCMgCNeNU=;
	b=CG91Zye4gsYtjPgHU1e9uINxpqXqEokYlz8bmKed0eTBH3Zb9V2kUWjib2v6DpIrLcHn
	 GR72qU1I2gW8JOJc/hnJfGQasJjw14dG3FXPdQOnTVMaCkBrmkSx7RuIBeMfURkPl0jNP
	 o1XpPXxKhqKJTeGx936m6F7jM06UPyPe8jph1hwrCJ6LMeRa5KSO9xhp75wGkvFKD7QcP
	 cJxL7kPRGxWBnWoy5bzdrmkRckCH3xtGz/RRYzdFhs85E3fhHaknjIgrzD8nnnVTMThwf
	 V+mjqX3yOQARRAmotpzO45xChf/AyGtAV7WGeYVQnx3miy0ylMCvQ4i/ssD7xmrnlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4i7MQgC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3773606A31D;
	Wed, 16 Dec 2026 16:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4i7MQgC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91F91F00936;
	Wed, 16 Dec 2026 16:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438542;
	bh=MnPIJggkfXLNMGr5Ss0pU5kTA8GnK5H8NNDCMgCNeNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y4i7MQgCcstY90Q5isuZufXe1ddekSf9cRBKytDIeVmZi3XnPvFUBXT5v2ATUhdMQ
	 47NGLLntEPkkmVqTSHM4jnkICb+rXLzcmlCLVjStjhAxIoah7aj4XKdkrcZG2fj/q6
	 oT/4BMFsHRfnJRWMwUo5NFOeCe9m8/HEVmAZopMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 379/986] ext4: propagate errors from fast commit block cleanup
Date: Wed, 16 Dec 2026 15:43:58 +0100
Message-ID: <20261216145338.295109446@linuxfoundation.org>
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

commit 4a5cc4d1a7f0b22fef7e42e6fbedd4c41ff7ac77 upstream.

ext4_ext_clear_bb() stops scanning when ext4_map_blocks() fails, but it
returns success to its caller. It also ignores failures from extent lookup
and replay-region allocation. ext4_fc_replay_inode() ignores the helper
result and continues replay with stale block bitmap accounting.

Propagate all cleanup errors from ext4_ext_clear_bb() and abort inode
replay when cleanup fails.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Testing: QEMU fast-commit replay with an injected -EIO at the
ext4_ext_clear_bb() mapping call. The unpatched kernel completed recovery
and e2fsck reported a free-block count mismatch; the patched kernel aborted
recovery with EIO. Also built the ext4 target objects with the expanded
error paths.

Signed-off-by: lty <781735889@qq.com>
Link: https://patch.msgid.link/tencent_FBD69AA6034FE7AF98BC3B90CB1EF012C106@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c     |   31 ++++++++++++++++++-------------
 fs/ext4/fast_commit.c |    5 ++++-
 2 files changed, 22 insertions(+), 14 deletions(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6246,27 +6246,32 @@ int ext4_ext_clear_bb(struct inode *inod
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto out;
 		if (ret > 0) {
 			path = ext4_find_extent(inode, map.m_lblk, path, 0);
-			if (!IS_ERR(path)) {
-				for (j = 0; j < path->p_depth; j++) {
-					ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, false);
-					ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-							0, path[j].p_block, 1, 1);
-				}
-			} else {
-				path = NULL;
+			if (IS_ERR(path)) {
+				ret = PTR_ERR(path);
+				goto out;
+			}
+			for (j = 0; j < path->p_depth; j++) {
+				ext4_mb_mark_bb(inode->i_sb,
+						path[j].p_block, 1, false);
+				ret = ext4_fc_record_regions(inode->i_sb,
+							     inode->i_ino, 0,
+							     path[j].p_block, 1, 1);
+				if (ret)
+					goto out;
 			}
 			ext4_mb_mark_bb(inode->i_sb, map.m_pblk, map.m_len, false);
-			ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-					map.m_lblk, map.m_pblk, map.m_len, 1);
+			ret = ext4_fc_record_regions(inode->i_sb, inode->i_ino,
+						     map.m_lblk, map.m_pblk, map.m_len, 1);
+			if (ret)
+				goto out;
 		}
 		cur = cur + map.m_len;
 	}
 
 out:
 	ext4_free_ext_path(path);
-	return 0;
+	return ret < 0 ? ret : 0;
 }
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1560,8 +1560,11 @@ static int ext4_fc_replay_inode(struct s
 
 	inode = ext4_iget(sb, ino, EXT4_IGET_NORMAL);
 	if (!IS_ERR(inode)) {
-		ext4_ext_clear_bb(inode);
+		ret = ext4_ext_clear_bb(inode);
 		iput(inode);
+		inode = NULL;
+		if (ret)
+			goto out;
 	}
 	inode = NULL;
 


