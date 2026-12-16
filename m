Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443094;
	b=0FAU1ofMZQ+HdvXtY/f9ZP3evIHd0cDYETmnYD9g9VHg/VBRwkuIBOZYsQSzEj5yiKWW
	 KLlXGZc6km69fsIGigAVAX8FqsuD23ioMOxvfsScNIbhOXsg/i69zk7IEpdMptC32G/xa
	 //K99pBbHdBgcoI0QQ1HToM/8QNwf7RQkBUpg1SzvzTiD0GIcnKpOrqexIL0VO4mz/FDa
	 n3IaTz3SRgai/RQEI3FoU/Ns6Hmm1KRTvLnfTHRGvJzwxOcSDWAhrJUX5nW6xpfOBylJn
	 aJRiracsG9lW1SancfhjhpI6pgVzDwpV9GC1PAjajPCKIkFC7OYwc0wugxM4JHuxkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=viO3Uxkv/4mymQqr5B9ac0iSw95V/A3BjFye6Ck2U5Q=;
	b=41NGrXKdhRLIF7gWY2qxDRdfVaB13JF0LxRIck/qDvryTiW9x20KIzL0JpCQjI8aC5xG
	 y6c3dBqQJpKmRthMHuc/j4SOKT/xp89SiVvBeyCzwVKRRaW0PRTkHpMlUbYP3RwbtStgh
	 h7HTqIxs533ZWgHD60Ls7dIHtYL7ppvKR9i6wsrWjbP93R1w7FTHXxJNnzRQQvP1u5/3E
	 rUTfJ3xspt6V/BMx1jgLvO669Ma8D1oXKQulbbcESh8YEk5uADE5TPdYjjcvGMyO/R8qU
	 u7EzYuUnO/AvM+V4Z0PBZMcxNIjgSasulFhZGZCoy4I8vcJrMg68snebdMOwMUhWqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vxvrmQfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAEF606A31D;
	Wed, 16 Dec 2026 17:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vxvrmQfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD8C1F00936;
	Wed, 16 Dec 2026 17:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443093;
	bh=viO3Uxkv/4mymQqr5B9ac0iSw95V/A3BjFye6Ck2U5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vxvrmQfcQjUZFe25h2e8nx4Hm6Y+SvaKPjKCr4GI8hkNjp/JdPf+TzdNteIk1nwxX
	 VdLCO7Ty8ysDwgJKsoJoZeVPS7qqMtaAVF+IZT5pxsYZ/Lyfq5XZAWoRYSrZGSrPaH
	 iglP2O9qVSYJMoWHSLWIe/M7sEju/n2FJor7aB9g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiaming Zhang <r772577952@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 269/631] ext4: clear in-inode xattr space before adding the first xattr
Date: Wed, 16 Dec 2026 15:47:25 +0100
Message-ID: <20261216145301.258366637@linuxfoundation.org>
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

From: Jiaming Zhang <r772577952@gmail.com>

commit 356c926061758e4a578f3d42069eca65f13d1e80 upstream.

An inode can hold extended attributes in the space that follows its extra
fields, whose size is given by i_extra_isize.  When ext4 loads an inode,
ext4_iget_extra_inode() validates that space only if it starts with the
xattr magic, and only then sets EXT4_STATE_XATTR.  Without the magic, the
space is treated as empty and is not checked.

ext4_xattr_ibody_set() passes the space to ext4_xattr_set_entry() whether
or not EXT4_STATE_XATTR is set.  ext4_xattr_set_entry() walks the entries
there to find min_offs, the lowest value offset.  That offset decides
whether the new value fits and where the value is copied:

	free = min_offs - ((void *)last - s->base) - sizeof(__u32);
	...
	void *val = s->base + min_offs - new_size;

A crafted image can leave non-zero bytes in that space without the magic
where ext4 looks for it, for example by shrinking i_extra_isize.  Those
bytes are parsed as entries, and an entry that claims an in-inode value at
offset 0 sets min_offs to 0.  Because free is a size_t, the subtraction
then wraps around to a huge value, and the free space check passes although
the value does not fit.  The value is copied new_size bytes before the
start of the space, over the inode's own fields and, for a large value, the
memory in front of the inode.

On a kernel without KASAN, the copy corrupts memory: it overwrites the
inode's own fields and, for a large value, also the memory in front of the
inode.  The bytes and their length are decided by the setxattr() caller.
Nothing is freed and reused here, so the use-after-free in the report only
reflects where the write happened to land.

Triggering this issue requires mounting a crafted image, which needs
CAP_SYS_ADMIN or automounting of removable media; after that, any
setxattr() on the file reaches this path.  The issue was found by fuzzing
and has not been seen in production; a reproducer is available in the
linked report.

When EXT4_STATE_XATTR is not set, zero the first 32 bits of the space in
ext4_xattr_ibody_set() before calling ext4_xattr_set_entry().  These are
the bits IS_LAST_ENTRY() reads, so the space is treated as empty and the
walk stops before reading any stale entry.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Closes: https://lore.kernel.org/lkml/CANypQFZzxTAH=4QRRDoqH6VAw1daAq88NDWiQKoM7QTOnP40sg@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261021085635.3633692-1-r772577952@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/xattr.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2281,6 +2281,14 @@ int ext4_xattr_ibody_set(handle_t *handl
 		if (IS_ERR(ea_inode))
 			return PTR_ERR(ea_inode);
 	}
+
+	/*
+	 * Make sure xattr space is properly initialized so that
+	 * IS_LAST_ENTRY() returns true for its first entry
+	 */
+	if (!ext4_test_inode_state(inode, EXT4_STATE_XATTR))
+		*(__u32 *)s->first = 0;
+
 	error = ext4_xattr_set_entry(i, s, handle, inode, ea_inode,
 				     false /* is_block */);
 	if (error) {


