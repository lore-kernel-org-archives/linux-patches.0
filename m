Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868691;
	b=DO6A2jgEa3rOt0qzViRcvYEAT6dgzWr8B2pBc/1mS8/afLqk0Zpoq/snyMi9/rlrRmtk
	 ffsLIhhMgJtYoJAu/OJ8oecIwpzR0OeFgA6nmSuhezRABy3prg6w+muPrzdBwj+CG+HsQ
	 y0w0hCBtQehm5dzbvL6Y5g9dROD7IOk9pPNwf+fy2U5dvT0yN88en3i5SttIUyNsDwQjX
	 gp1reoJspQckCNhQRAtfHRhbaYI9OMfmvGkwZxnjVvouenvJvGTdigE8lB7K0FM7nXV0Z
	 l9/EzpGCk4/gMf86pR04+up3ogjy9cVkd29GIPcsXEW67BPW3nT6Wy6GHrWE9HQ5Smw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l3xwlWXcx8jn3h9E+jEUn040ol/FRv5FSY7VNXWlxUM=;
	b=TqenTHzLAfKaC7RVddbpgZME6Nl+MnIHCHM9l3R2NTMXYiggQ2dy9/7pmH4fyRZWfS/k
	 eF14IdMOo/NHHq4BEEskXVxMTF7Kh2StJVudbZq6Ry+Z3LZ91zy+1ETnalwlDeBBDl0SA
	 40BtbbSrGKioIPQaxssUtpPVQDVa62b5zcuBUF5YxFa6oijMKhR2S5WNplht3aIetQVtG
	 z3B++t0vjw0QoPWTLAp6L0crfWsto7iUM9dxxCH5b9O50KOXTqRL3bM+Iq7UJB2UDe2V8
	 rfGS2YBtNGdUQiO20+keBflY5bQgYIB80Vx3k26Bi2BZUdr2EzGimYkX/XYVj5y2fuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oAd+qYck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3209606A333;
	Mon, 21 Dec 2026 15:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oAd+qYck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8FC1F000D9;
	Mon, 21 Dec 2026 15:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868691;
	bh=l3xwlWXcx8jn3h9E+jEUn040ol/FRv5FSY7VNXWlxUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oAd+qYckQslQn+iMMYckOUQA5YXicKvegRZ28rj/qwKlkgiQCFlnnE659c1F2Ys5x
	 p/MuUqLFYaE7kPW9GTT7OX6W86OZGoXqAI1dqu+Em2y6rBq/OmkueqS+f1EOEUJ/U3
	 NbzJ65LdgfbyLm0ADfYN9EHw9+mBcq9f249i+tO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	German Maglione <gmaglione@redhat.com>,
	Li Wang <liwang@kylinos.cn>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 098/359] fuse: dont take a lookup count on the root inode
Date: Mon, 21 Dec 2026 16:49:58 +0100
Message-ID: <20261221155108.335317515@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit f40abd54ccdf2c31e272aada583105e815eeb3e5 ]

The root inode is not obtained through a lookup, so the server holds no
lookup count for FUSE_ROOT_ID and must never be sent a FUSE_FORGET for
it.  fuse_iget() increments nlookup for every inode it instantiates,
though, leaving the root with a lookup count of one that does not
correspond to anything on the server side.

This is harmless today: the root inode is pinned by sb->s_root for the
lifetime of the mount, and the only eviction happens from
generic_shutdown_super(), which clears SB_ACTIVE before calling
evict_inodes(), so fuse_evict_inode() never acts on the count.  That
makes the invariant depend on eviction ordering rather than on anything
explicit, which is a trap for future changes to that logic.

Drop the bogus reference where it is taken, the same way
fuse_fill_super_submount() already does for the duplicate root of a
submount.

No functional change.

Reviewed-by: German Maglione <gmaglione@redhat.com>
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 33f93b2431140..ddb98f036b814 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -1043,12 +1043,23 @@ dev_t fuse_conn_get_id(struct fuse_conn *fc)
 static struct inode *fuse_get_root_inode(struct super_block *sb, unsigned int mode)
 {
 	struct fuse_attr attr;
+	struct inode *inode;
+
 	memset(&attr, 0, sizeof(attr));
 
 	attr.mode = mode;
 	attr.ino = FUSE_ROOT_ID;
 	attr.nlink = 1;
-	return fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	inode = fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	/*
+	 * The root is not looked up, so the server holds no lookup count for
+	 * it and must never be sent a FUSE_FORGET for FUSE_ROOT_ID.
+	 * fuse_iget() incremented nlookup, though, so undo it here.
+	 */
+	if (inode)
+		get_fuse_inode(inode)->nlookup--;
+
+	return inode;
 }
 
 struct fuse_inode_handle {
-- 
2.53.0



