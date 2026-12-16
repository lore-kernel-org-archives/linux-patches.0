Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433934;
	b=smmyCed2FfF25rKsySefoLJk4I5jAd3zNt+o9tdX0mvQulBeS6/oytuzR4eD7pLdfhG6
	 vvPUroByEc8jfPtv8zQ4mvyvSyO6y2VIbVoGf49jgjj2aVuMRyDU79w3EVrsK6CYmnShu
	 jzgB+SP+ZO9z8eglysurNI4BxsRWcJ2aieJQvZSMXIMKlgBgDwVxaZycCYsrGvfLDmKcY
	 fzcihhTEU/7YcgBRrzH8+EulVMXsu/sZvzo00Y+diin8HTFzzNj8imd5df5b32sYbZcWm
	 83WyL7XtFL+iIY3NdiM8OBPCDFqTg3Umb2V/zlyxmpkyBAcvGFr/VYoxkhB6LvcgENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4sRhgxw/NcjK/fLVHxlZKJ39w75mBIjEEBPMxT+XYfE=;
	b=HqbElUNyAve3loWBf2lCl23eqnwk76+/75Pz608XAZQEYlfdgFGINlMma7kERy5x47OG
	 idHf80TeSpWAIjfUOADFeeFsyHkSrJ4BW7lCczKDair8+uMrng3xGinPqUgvF4jUVlVV2
	 iHMxFFRK/tBEYKaZN0xvvm67UV+6yBCfqniUoWscSkLQ/9todGkzSN7pqzVPFYDpl+IoN
	 clFJ6GE/uimVY9FchbreH3dsoJAjw8rdduGXRDQbrZ+64ZlbI9HYKDO7ss5kq++2C6l55
	 7aOTcz0Nde6sv1I1y85W2ie0j2Q17VGpBRax9NMVRQelM6xkP/jRLZdEDpNOM0U7YRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yq9U8mx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EFD606A31D;
	Wed, 16 Dec 2026 15:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yq9U8mx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E308C1F00936;
	Wed, 16 Dec 2026 15:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433934;
	bh=4sRhgxw/NcjK/fLVHxlZKJ39w75mBIjEEBPMxT+XYfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yq9U8mx4eQGyLIO+C1plqeNDSCMe9W7z7k6LpGm2uC3Iax9UsG4siumiItSzmwaI5
	 OKSyDiTfkOnk9XxFdAIjhIsnO8dE6B9sFmMHIBtOCueCf4j6zZfkdzOfjtcLIV3eGn
	 K9koprlzziWqPUxi9skeDA28PHMjNRMwIgH4/w2I=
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
Subject: [PATCH 7.3 0382/1124] ext4: fix extent status cache clearing when truncating inline data
Date: Wed, 16 Dec 2026 15:42:03 +0100
Message-ID: <20261216145351.976117236@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -1911,8 +1911,12 @@ int ext4_inline_data_truncate(struct ino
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


