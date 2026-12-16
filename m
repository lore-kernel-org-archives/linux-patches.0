Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443219;
	b=y7ApRsme+IBpHRAV1GZ8IYd7ZqvJ6ScXCHao5IW9u98OGfBladyc4Mg1uXxpTFmdpPbo
	 QSer4QX1cZ3nzbep1Hd2a9Blqy/hpktQcta/+4BFUqIaP0ezo8SmLyXf9IclFN+kdqVB9
	 9dGd182j2V4S5BxvOLaRYwSNtCtK+7Eqc/eF+2ZS+pWVqgMjx48IhS++EIAxPAUKiNp/T
	 Ho9P02x56hL46avHqDYYb2F3Y8yTZmLKXJRZPKdlUysH8c3APT9+D5qh9dKGjW7BfwcKg
	 9mWVImAJ6LdSEotiX6JHfh8iILW4QFo3TAMT0P5jp7B0dtBL1QT+vVaySQt/cW33d5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+orPPOAGG/1OihlJaT0CzP9Ga9a7Z6BSSDsJkCjwggQ=;
	b=nPuTtd7Nz9HfdJ/r4nqjWE09WJOXZeJNFbykf3Wo4TTsQLIYQLAg1GkN6JzubO7JsIVQ
	 oUV6g6vGKLtWvB8zJCDjQkijeKlmOQ14F/LNHh4YqUR/8OqrVrivqTNDN7pgM9cd3FcPH
	 FxGt0Uax+jGkkJMu07ucctpb/dbPcVbFdrptYdfgB5F2+4xiR34jJKHELVRn/PzcvLawo
	 H+I5nwqTl5dvg/nkVXQncDvkYk2KRjiqZinAwmHIzuwE4tJ7VYTJpKRSbZyZATG/PG8Fb
	 Cs5OlYzt2SFsmK0E+G7Bo1ELXmGdDLAe2wJms6GQqDzlNgh0qI5w6w5W4cH5DozWgKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MVnuHBf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB396606A31D;
	Wed, 16 Dec 2026 17:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MVnuHBf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20FCE1F00936;
	Wed, 16 Dec 2026 17:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443219;
	bh=+orPPOAGG/1OihlJaT0CzP9Ga9a7Z6BSSDsJkCjwggQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MVnuHBf06mwdmXf1A0O69Qr6AJvelUGCFreuuxpk87oBdrvgKmj+RFkJgKhb1SY10
	 5pur+3FlAFT6QLDa6okaLBuwtyU88kaZ1IHaET8w/gLJ6935/p5Ng2iKEpIgYYjT2J
	 cMafuPufzszQRfO/TsREIRLKM4uI6UiUu4qjpXPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+085a394c92518a04fd09@syzkaller.appspotmail.com,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 281/631] ext4: add bounds check for e_value_offs in ext4_read_inline_data
Date: Wed, 16 Dec 2026 15:47:37 +0100
Message-ID: <20261216145301.567897037@linuxfoundation.org>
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


