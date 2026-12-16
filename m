Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441160;
	b=kS9xBKN/D4UZ575KDTTCWnImFSQVXzuEq51JuS+95d5Gv8MFWyOzo+0Tgo11XQeJ+13J
	 o0Tssb/Xva4bBunEl85vKLRXIr9uG/ItzQxITukAM9eleQ9TyEYvseJBA8KIEqipdNDk3
	 K+Vj7Rfoqpa9z7+o/xSjtoVU8h1PBRFefDwijvGq+ju6aKU2Dv3lIIHbkCs9+0N1aG6z2
	 WR8zy0BnpRqLW8cDedIYttYBaRA64NWs5b/ftlo3SVT7bEumsUMvVzGKzG/UyVd5HU8wx
	 8AJv3fF6I+fsGHlnpMXArCwmweT14jORXKjSLPNgvkbYw0Dn5Lc/g0CjsyhZacw5BYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9w7srOVgnc+5z3V2pmCAryLvnJ66UFUCVxSd2u/v18I=;
	b=BBQm9bcI17eGDNEr7c3F06QQesJsRtHQ9LFRws2R1bG+p+I1Mwi3oYgvCC0EEdeFiQF+
	 8as5sk6+u8gbhA5nFjGF7ky6/nPBm/1N/IFLNa4Rt//OHVJ7fGtph87RiBGsP6ySAbawM
	 uEJcrAL65dXdHb0zB9hXNIw8GHmrxbatPLEeNY0hZYlDcv/Rqf2pDmfWa1SrV1Ty0wleS
	 s704ug6LSGWUcRn1CAe+dCmy4PRWu4+vuD/KjImvf0yRx/inmvAchBAmE1wiMSvxQQMXQ
	 3ICg7KhD6r2b0M2+MMbSbZzd99v5x4+YcWKzJmOh4p3tDnHmGH1woKfz67FXfTPnJEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="N22/XXMn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA33560A2638;
	Wed, 16 Dec 2026 17:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N22/XXMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54F01F01570;
	Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441160;
	bh=9w7srOVgnc+5z3V2pmCAryLvnJ66UFUCVxSd2u/v18I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N22/XXMnHrN8CK2tVTrLp3LzndDZKlwpiGeknLS5m+sQcnBPttnvvFGwMpVyxs673
	 XMHpXaMzgoWgX2wBRrCMjSx/ApUbG1snMSyJBLZ8uIICxO6T9sE3VbuzGJZnNk0FgV
	 SCkpZj5J/a6UYOlyp0etOIZoT+H4Ym+t3GMAuLk0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot ci <syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 325/747] ext4: fix extent status cache clearing when truncating inline data
Date: Wed, 16 Dec 2026 15:46:35 +0100
Message-ID: <20261216145314.735281637@linuxfoundation.org>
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

From: Zhang Yi <yi.zhang@huawei.com>

commit d5fd7d0564d800d42302c6750b74b78f655fe81d upstream.

ext4_inline_data_truncate() clears the whole extent status tree of the
inode when it truncates the inline data, with

	ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);

It does that when the inode still carries inline data while the
EXT4_STATE_MAY_INLINE_DATA state bit is already cleared.  This is the
case once an inline-to-extent conversion has been initiated, which is
triggered by a delalloc buffered write larger than the inline space in
ext4_da_convert_inline_data_to_extent().

The clear is meant to drop stale extent status entries of such an inode
to prevent stale extents and stale reserved space after the conversion,
but the range is too wide.  It also drops the entries of the blocks
below the new end of file, that is the blocks that stay in the file.

When writeback of these blocks starts later, the lookup of such a block
misses the extent status tree, falls back to the extent tree and caches
a hole entry for it.  Those blocks then have dirty, mapped and delayed
buffers together with a hole extent status entry.  This is an
unexpected inconsistency.

This problem has been hidden so far because we allocate blocks and new
extents for them during writeback.  But once '244392197bb9 ("ext4: skip
block allocation for holes in the data submission path")' is merged
during the iomap conversion, the writeback behavior will be normalized,
and it will no longer allocate blocks for holes, thus exposing this
problem.

Therefore, restrict the range to the blocks that are actually truncated
away, and pass EXT_MAX_BLOCKS minus lblk as the length.

Reported-by: syzbot ci <syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com>
Closes: https://lore.kernel.org/linux-ext4/6ac92a4c.70ed5d86.2ac85.0072.GAE@google.com/
Fixes: 0add491df4e5 ("ext4: remove extent cache entries when truncating inline data")
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reported-by: syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com
Tested-by: syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-ext4/20261009103033.2920530-9-yi.zhang@huaweicloud.com/
Link: https://lore.kernel.org/linux-ext4/6ac92a4c.70ed5d86.2ac85.0072.GAE@google.com/
Link: https://patch.msgid.link/20261030021338.1768292-3-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inline.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -2014,8 +2014,12 @@ int ext4_inline_data_truncate(struct ino
 		 * the extent status cache must be cleared to avoid leaving
 		 * behind stale delayed allocated extent entries
 		 */
-		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA))
-			ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);
+		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) {
+			ext4_lblk_t lblk = EXT4_B_TO_LBLK(inode, i_size);
+
+			ext4_es_remove_extent(inode, lblk,
+					      EXT_MAX_BLOCKS - lblk);
+		}
 
 		/* Clear the content in the xattr space. */
 		if (inline_size > EXT4_MIN_INLINE_DATA_SIZE) {


