Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441332;
	b=hfOszD3YpGps3X8R5K3nPGSNAe7bAKou9CtQSITshgxCqfE6q0WWtqU9SHuq11n5Y7f1
	 avy5JKOe90lzgrTnpNQgV3MIggAVufCZIRuuTJ3SNeLtxHf9tJC8H8scTYhrmNLSgpRSj
	 gC5LQNzJUeWe5/9uF4/mPtIO5jBbUXHwNPEy4cr+3nvR74XbkJ2O/LrqkLYGYLTTswqfY
	 LBl2jvGzZwVGQfGAAEeC3PAHxs0Zci7nrZRLzFxB8+ihHjSYcYueSxan9y3RrUpU3hbsJ
	 e1g81eb++vKBoJQ8cOxgLGusfb9KdR419bb2M6Pi2zqOFrvE7c5cAI79zH66AGQHWRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3LUDK5/q9x6nRWFYOQElCKmRqrU6J8AkWrYQtt21q3c=;
	b=sX+QCa7Gi7Q8jCFOJCcpxiV1cJPAr7YtGsXbrb7/jVx2kmash1OMgL0mXKpAYI4/BKDT
	 WbWIbs5F3rl0ZE7QLOptB0iehHkPmiwqzHV3Lmk3FxenkHA0K+PiskfoFrG/z0B9J2gWT
	 u4G8RyScWl9umAp/WggAxaQdeup/y3Ufm1dg3cvbYK+IMaBPVUnSAPfWwO00XeUq0lAjI
	 PAgNIdcs6IXBxB5pstfz6qfoni3P1aKKsziwlnbFHVHp1Yg8EulUXn0gbVrl9R3vTAm6Q
	 0Ger+Xp9D3FxbDijuAsFXAHp72q0cn+PhOSbU6Y8zNNTumzit4ZAHg9Ge8Gf9PGvp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L0DNIe5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6BD606A336;
	Wed, 16 Dec 2026 17:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L0DNIe5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6B91F00936;
	Wed, 16 Dec 2026 17:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441332;
	bh=3LUDK5/q9x6nRWFYOQElCKmRqrU6J8AkWrYQtt21q3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L0DNIe5JOYl5vWtgjEY599NbeC6yMVUx/Y1veSal/9izUMmcdpvk5PMDds8vt2ApI
	 hMn6ngAPfWB0eySYQAiCPGaHPb67DFoaobLh7+DRRQUAPkH95pdbVP3R9Nw+irAaiD
	 RwlyNdUx4fLkcSjG/3SZi1GJggupLLzVP9fd+reo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+085a394c92518a04fd09@syzkaller.appspotmail.com,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 348/747] ext4: add bounds check for e_value_offs in ext4_read_inline_data
Date: Wed, 16 Dec 2026 15:46:58 +0100
Message-ID: <20261216145315.387301617@linuxfoundation.org>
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
@@ -183,6 +183,8 @@ static int ext4_read_inline_data(struct
 	struct ext4_xattr_ibody_header *header;
 	int cp_len = 0;
 	struct ext4_inode *raw_inode;
+	void *end, *p;
+	u16 offset;
 
 	if (!len)
 		return 0;
@@ -201,13 +203,21 @@ static int ext4_read_inline_data(struct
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


