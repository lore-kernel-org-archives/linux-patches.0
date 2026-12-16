Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434645;
	b=tYs7fR2kEW7CNT9xkmqnTkT6sn19UE3rqT60ZRx2fSbBJ1D/qlRBvjdZ6JghvAnL+T6L
	 Ofiez646QkBavFtwmc4CL3QCxuvH8sF9UXZv6ih3LV2Igh14bIBjBl+ti2bI7ftdNqrOc
	 qXPKidqsAmS8fD14BsHdTQWxWjyMYBtiPxXC9nlMbmLTdQFRDefJJpmI82DIhPVlT7TNG
	 bDeSwxps0Tb7KqWiP1S3Zm8YNfUtZbwqBCR8B3LtZZ7ta4Aan02Kv1lDHfHs1vh8XEguz
	 Wv60qiorNV+1wO1IDqWthtI4N/RMLZkGSwNs5eWXVjfLQCQyUf1UV8pWcp+D+mGPyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OMceR5x4wZjaSEVo1EzwI6aBxZ4VlBVXBPD3ixcDbrA=;
	b=U9j6fXkScUg8cBLXNJp+p1wqeTWscm4ZrbuJbohdG9eDgd8t2n8Qqjbz2+cr1xOlIHHZ
	 o3084iR3NJJwUHP2vUxV+R8NsweeWosT4mpTUkMNWdZdhhg7fCABs3XxdzYJyQfUOl5ZK
	 6LmFiEgPx0iEIEwW2SfW/NA6i2pO7W3A26tb0wYXHiPQVcjI6AtLcg68Pj8wiphE6UaLF
	 MkrjRbCCGdufeWyvUnicoDJWi5u7Wmhr1YrOFtCb2rwk3z96Ln/Fci78KpIVujqQqHcEx
	 qpht7Td2A/763DUDV2BhX2gUaT+Qens8V/AAtWS5S12ynxGe+WmMAZoCLnv8rIlRpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AWDcvnP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EF4606A32C;
	Wed, 16 Dec 2026 15:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AWDcvnP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627781F01562;
	Wed, 16 Dec 2026 15:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434644;
	bh=OMceR5x4wZjaSEVo1EzwI6aBxZ4VlBVXBPD3ixcDbrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AWDcvnP2GOy4lJqAdJxePOYXamh/BE7vIAQnNRrlv7Gai08AwWvJ9OJKB4xPnPiQr
	 rEJxB48avWlbHklpnc6KQk55Lz6p0lcebBy/1zWAhGbzBxyp/XwXxy719ERs0JY1W1
	 Y9ScyBw2SDe6Kizy6oIxXYcRr4GdN5oJF4jTdBjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+085a394c92518a04fd09@syzkaller.appspotmail.com,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0419/1124] ext4: add bounds check for e_value_offs in ext4_read_inline_data
Date: Wed, 16 Dec 2026 15:42:40 +0100
Message-ID: <20261216145352.891062860@linuxfoundation.org>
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
@@ -187,6 +187,8 @@ static int ext4_read_inline_data(struct
 	struct ext4_xattr_ibody_header *header;
 	int cp_len = 0;
 	struct ext4_inode *raw_inode;
+	void *end, *p;
+	u16 offset;
 
 	if (!len)
 		return 0;
@@ -205,13 +207,21 @@ static int ext4_read_inline_data(struct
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


