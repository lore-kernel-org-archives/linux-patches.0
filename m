Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438447;
	b=Sx2OXhiXL0MrF85amaBA1d+0h6fP3pUYhXNjS4YMWAF6bK6P4RgP3vV26KsGcEtrGgyO
	 XfI2q5skKSEq+c9buR8xRc2mnO5GBiP8Nav6PFjY1N8OG6KjIspkS5X72M2fwm58OyXfD
	 iVJvg6e2SsEGURuX+N+BHjZf9yfw1JEmYnpT3QJkxY6pNcEiFgsm3Q6lX0I51O753tWpl
	 dA0lRTEwH86X5Wk3hCjguVN93BfxTTP6ZY6CgdBQAGdDmhPmy5AR8mdieAwmWj7FKyzq2
	 tK5aEguNj7GR7Kg7DVD2hLTcYuWMer5qGQct3zCbQaET7l55kd/UceT38EzPE2ai47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tv4k3Ev1c+tIHId0acMLUq1klyF4x+fGmsoFMRvFJeY=;
	b=rCTLx2b+dZQr1m7vovF7X+g2CM15rcCFOfT5ObpJllOxgtk1pft8FMmOrEPKM7Bn7Wsq
	 b0frlFFPMomWo+NQEUm7wDKnueHZfK5pTUicrcSoK5CNxKRhyPBzt7u0zyjNviU+mOK2R
	 ltKn+YXrp0wQmXP21wlmF2qg8y9H6jvEE/iIofpMmnNmkP99CaBREokTStfXVVmLupTFp
	 B5iUM6S+nyfvmtYfF4s9D6gQzvwanyghp6M1CvY9utQULzg3R+kPK3Kok06BaodAFvEOS
	 IO+DRDLwDKf3yDVNFP68u/2WpMyhlq/Kbo8QO8X17dafKmAIFSsd2w3ouEl88q7WNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lkef37d8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EA6606A320;
	Wed, 16 Dec 2026 16:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lkef37d8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A154E1F01565;
	Wed, 16 Dec 2026 16:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438447;
	bh=tv4k3Ev1c+tIHId0acMLUq1klyF4x+fGmsoFMRvFJeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lkef37d8O6UZA+KaArLts740Z/MT2E4E+FL0roLDfnf1GtND43q5Scxv3Mp1M1v4b
	 1Rn914RY2aJJg5AfbF1eSVXJCFrfIdjo1OgrCWS5JhpGeOHqVJJ4t3g88vYzdJGwNl
	 77+QNN2p1zz6Jv/X+gLu88euYM3CRV9sZHhC8C9Y=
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
Subject: [PATCH 6.18 345/986] ext4: fix extent status cache clearing when truncating inline data
Date: Wed, 16 Dec 2026 15:43:24 +0100
Message-ID: <20261216145337.554008235@linuxfoundation.org>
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
@@ -1914,8 +1914,12 @@ int ext4_inline_data_truncate(struct ino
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


