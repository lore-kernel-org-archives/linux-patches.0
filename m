Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438519;
	b=E2RLH7af5YuJvs6MipJqiVvfX7hu9jF60UDbavSRT9fsgV6Mv4BPPic7TvtaC0yx5MgL
	 J66LXoXmAGR6nDLLu1p9C5ye5brlNJXzsPJLruxv8IGbe3vdpM65zSomP5VfsJPbCN3G9
	 S3micp5krVIZzYorOnOGqD4NFdo3bUgG0G5XPAX+r6Bi+SGYqYci3Jd7gzarcD6Zfr8Sp
	 sZVGujtIhoFVMzhgGcUkfIolVXB96FfYBFyVOUW6p9aT1Hp0OFNzf46EBPBIbEsAbp47B
	 3url1SR6GA8D7fczAOb8GRSz5sPVW/be/dDxc4//kdYifVxkun/xA5/4wB5gBvUDiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hPtL3U5kwhg9uFeMhaox0IkJaECKqWv6X1VhBeFFs6k=;
	b=QSgzG3tVP4r+yGmw1qVK+VpbY59y7xJy35TWYjFwnCi4oSivEo83+W/I+pNxMEBzSk99
	 P0dI6PXT2NngcH590WT4U1AB6m0kVows1o7Qg9reyUe65+qnSsA6inGiT6tnL+rftjvxZ
	 jXx7uzH18bZYM/Kb6my3Y6sPZSkwBVuctGAMI2kQZmLhk1HectQ42yFx/u/v105DSVyw6
	 t/N3qDNJJq0D1eyz35gH7hF5CnM0wi4Z1bsmJNnb+Xb3XJYjNHECQ7L/ITOOqUy/8l588
	 1lT0YvGQtTCHmMVvQMy+BDVcYK72h4KIM+rY/faAY/Y6pWvu8wbANwsQ+1jQnNNACGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pMVe1BFN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E568606A31D;
	Wed, 16 Dec 2026 16:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pMVe1BFN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0B3E1F01562;
	Wed, 16 Dec 2026 16:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438519;
	bh=hPtL3U5kwhg9uFeMhaox0IkJaECKqWv6X1VhBeFFs6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pMVe1BFNKLLrujgLYifG7j9OdSbB/AN06UPW8xz6UoVvMXP6UeVSMLEZl83mAEp0u
	 Vc7wo84SYMyuk4qf+xGtyj57JvhDZkYH3gDtwOCz6Jj0zeovmcGvc9Eg/Ze7ULlPXB
	 OrscNSdEu8Eoz8ga9oDgdP3/Fb+bchR8S2Uo4yQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+085a394c92518a04fd09@syzkaller.appspotmail.com,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 372/986] ext4: add bounds check for e_value_offs in ext4_read_inline_data
Date: Wed, 16 Dec 2026 15:43:51 +0100
Message-ID: <20261216145338.140017796@linuxfoundation.org>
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

From: Deepanshu Kartikey <kartikey406@gmail.com>

commit 3b9f870a75492c1704448cd27ec13781948033ed upstream.

ext4_read_inline_data() reads the location of an inline data xattr
value directly from entry->e_value_offs without validating it against
the actual bounds of the inode's xattr area. A corrupted filesystem
image can set e_value_offs to an out-of-range value, causing the
subsequent memcpy() to read from an address far outside the inode
buffer, including memory that has already been freed and reused for
something else. This mirrors the check already performed in
ext4_xattr_ibody_get(), which is missing here.

Add a bounds check on the computed source pointer against the end of
the inode's xattr area before the memcpy, and reject the read with
-EFSCORRUPTED if it would go out of bounds.

Fixes: 67cf5b09a46f ("ext4: add the basic function for inline data support")
Reported-by: syzbot+085a394c92518a04fd09@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=085a394c92518a04fd09
Tested-by: syzbot+085a394c92518a04fd09@syzkaller.appspotmail.com
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260918010558.8210-1-kartikey406@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inline.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -188,6 +188,8 @@ static int ext4_read_inline_data(struct
 	struct ext4_xattr_ibody_header *header;
 	int cp_len = 0;
 	struct ext4_inode *raw_inode;
+	void *end, *p;
+	u16 offset;
 
 	if (!len)
 		return 0;
@@ -206,13 +208,21 @@ static int ext4_read_inline_data(struct
 		goto out;
 
 	header = IHDR(inode, raw_inode);
+	end = ITAIL(inode, raw_inode);
 	entry = (struct ext4_xattr_entry *)((void *)raw_inode +
 					    EXT4_I(inode)->i_inline_off);
 	len = min_t(unsigned int, len,
 		    (unsigned int)le32_to_cpu(entry->e_value_size));
 
-	memcpy(buffer,
-	       (void *)IFIRST(header) + le16_to_cpu(entry->e_value_offs), len);
+	offset = le16_to_cpu(entry->e_value_offs);
+	p = (void *)IFIRST(header) + offset;
+
+	if (unlikely(p + len > end)) {
+		EXT4_ERROR_INODE(inode, "corrupt inline xattr entry");
+		return -EFSCORRUPTED;
+	}
+
+	memcpy(buffer, p, len);
 	cp_len += len;
 
 out:


