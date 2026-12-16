Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441239;
	b=ni255h2LEMn58mnifhya3muSPYHYwTAF6qf0BGJpda3Twplo0ffII3Ta7UMjkW30kfXQ
	 jTzH7g/NLNCzZh0x9ZvZFjFvERcfTlFnPq5uVAUHYTUM2DRLYz4oggROfSzJUrMlUQetM
	 9K/q/vj3BE/1NqhYqk6lOVzBL17fAbLAHxbsZ/xwcVX5GrZOswfIVlPIupWdwl8A5Itbp
	 1Y6Uj8oAUcaJMb8lbzxE3EBN0j62oOvHGpwQa+TEyKaSEUJYMWqlEq+twnEWHmnlz+Brz
	 K2NuMFBt1oprwHgqExy6AHP+o4N2nCrFtuNovLaCZY9PMSoWlWtJdZ+G8iPP28kmT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EsjnQead57wjrD6W2NBIrXa0/R7bKvPH016xgBHfCC0=;
	b=ucuqVilXOhbEv1fPtaIi4oiYdTZOI2MiyuPNk7x96oCLfCxhlKCCJpUFc8AtRzTnPdGL
	 n5GQs0gqez5vvHlTt8zKSD02HVGTTdIz29d8BB/feKLUWtLoVYLPVx1qiO67TteAXwDOV
	 C0vW2dil4idGBQ+PvmoT2Mfxm+eJAGUOIgus8mkKwhVEHBtcqIB9mpN3tHt6gFZAcF8dG
	 q7MZhzqzF6NDm1Z8vWNQRlJpHMgNzROfGauNBukb9St8w16NGgxmoMRiN/A2qFlEhw30H
	 tQnQJyun3DKt3xZBjCQP1nYTcMUNTs1zfIrcOH/DN0Ln/8tDF43HF/88wVutiFynCrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OOAr2+M3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06384606A339;
	Wed, 16 Dec 2026 17:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OOAr2+M3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D171F00936;
	Wed, 16 Dec 2026 17:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441238;
	bh=EsjnQead57wjrD6W2NBIrXa0/R7bKvPH016xgBHfCC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOAr2+M3mPYF6T2C32dr/f12eTp71l5VQdkwJ2TQnCmmAMRu2CWQhPvw1vWxiVeSi
	 +Ctfy4QsJ/qg4yzS7GDluwMZC8Z7EZoK/OqdaRZfRrc/opD8gIg33dTun5VFqty6bx
	 CoI+KU6CnkvcMFDLaV8usnBwt5yq49N+66Z6ggho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 354/747] ext4: propagate errors from fast commit block cleanup
Date: Wed, 16 Dec 2026 15:47:04 +0100
Message-ID: <20261216145315.562310536@linuxfoundation.org>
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
@@ -6081,27 +6081,32 @@ int ext4_ext_clear_bb(struct inode *inod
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
@@ -1562,8 +1562,11 @@ static int ext4_fc_replay_inode(struct s
 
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
 


