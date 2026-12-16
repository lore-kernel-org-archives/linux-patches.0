Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433125;
	b=wy8ehl+6v3N8B6XV6VX7NGlbjPSS3hfziii+QIyNUS3E+XX6/IK3atyRKDydYW8otitw
	 aRvINA4GSl+HStOhitm9J3C5J2SV8At99OynDJ4lf473So+RAJVqlUvYDuZwN1xDWqjxo
	 8dgvvkTDSFgncrV1F0UX2XtqN36mGY9u5r3wC40dRxWYGxlSY7zxxuc/dtxU5dG/0mk7i
	 jkvKtBy5jLTdx3HlzbjAsifEMvqAckXcAuF6m0XX7tyLtXoZIhFXWScxrHR6583VtUkZr
	 O0/T8mBToMV1FkZjRIuQDlvpwqdRbLaJYFrPPdLiziSJxY+sbAXbIpHeMERColPMBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NIIqVUFTZJ8D6iB0gZcA7W3pnlMtaOC/WOZb/Gt4EMM=;
	b=rvj7CNV9GkjKpQjL7F5TqKDKDwql3FgaKfbJsg4ErGfnWh1A4FRMd7Fr0DNKOFDTghSa
	 W56dH3Pris1vvmKZ8PsLZuNf0/fWZ6DliUMmAq8XjvOFUWSvbbt661amSWWqT6FnTbB42
	 F1kdLGB19RW2gODMPpDlv5Eg4zwPj/jGz6ka/hZ3/Yb1rhyXbDCO6LcOPSyTpE4oQSSd6
	 rCFxmb/DEzzAQ6ZP0+P+96DQte4IY0v1D79BsBbaFohjoO1/Q79tERB/ESE8a6bWa0KvI
	 HCelSOYmLwSOP6bM0xkwd8IaUQfF24KqrwSsHtXsIKet3a4boEvmJeUrtVIj4Jh/zVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8OgfafJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DE9606A31D;
	Wed, 16 Dec 2026 14:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8OgfafJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BE691F00936;
	Wed, 16 Dec 2026 14:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433124;
	bh=NIIqVUFTZJ8D6iB0gZcA7W3pnlMtaOC/WOZb/Gt4EMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r8OgfafJDGjXGp6E/gkc3OgqjB53eTw76Qi1VEwL0UZgHrehTXjm4GzmDS8iI0in5
	 l/QnQI4WXqNnEcvjvEjs7yp+eDWP97rnvIi8yeuVYaz7YmbaHKzaeP80pDunLRbPvU
	 lkgXZ3Jzw8FYqe5nrN6CwHSpJ9A3jfJ8v7lsOwhs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0093/1124] virtiofs: dont abort DAX removemapping on allocation failure
Date: Wed, 16 Dec 2026 15:37:14 +0100
Message-ID: <20261216145344.964701140@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 959a8564989d77efc339d929dc0ffce1c65800d0 ]

dmap_removemapping_list() allocates an array of fuse_removemapping_one
entries to batch the FUSE_REMOVEMAPPING request, and returns -ENOMEM if
that fails.

The batch array is only a convenience: dmap_removemapping_one() already
sends a single entry entirely from the stack.  Move it above
dmap_removemapping_list() and use it to remove the ranges one at a time
when the array cannot be allocated.  That is slower, but it cannot fail
for lack of memory, and it only happens under memory pressure.

While at it, initialize ret, which was left uninitialized if the list
passed in was empty.  The current caller checks for that beforehand, so
this is not a bug today.

Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
Reviewed-by: Li Wang <liwang@kylinos.cn>
Reviewed-by: German Maglione <gmaglione@redhat.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/dax.c | 49 +++++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index 85cdf0199bc0b..b7912362b4355 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -248,18 +248,46 @@ static int fuse_send_removemapping(struct inode *inode,
 	return fuse_simple_request(fm, &args);
 }
 
+static int dmap_removemapping_one(struct inode *inode,
+				  struct fuse_dax_mapping *dmap)
+{
+	struct fuse_removemapping_one forget_one;
+	struct fuse_removemapping_in inarg;
+
+	memset(&inarg, 0, sizeof(inarg));
+	inarg.count = 1;
+	memset(&forget_one, 0, sizeof(forget_one));
+	forget_one.moffset = dmap->window_offset;
+	forget_one.len = dmap->length;
+
+	return fuse_send_removemapping(inode, &inarg, &forget_one);
+}
+
 static int dmap_removemapping_list(struct inode *inode, unsigned int num,
 				   struct list_head *to_remove)
 {
 	struct fuse_removemapping_one *remove_one, *ptr;
 	struct fuse_removemapping_in inarg;
 	struct fuse_dax_mapping *dmap;
-	int ret, i = 0, nr_alloc;
+	int ret = 0, i = 0, nr_alloc;
 
 	nr_alloc = min_t(unsigned int, num, FUSE_REMOVEMAPPING_MAX_ENTRY);
 	remove_one = kmalloc_objs(*remove_one, nr_alloc, GFP_NOFS);
-	if (!remove_one)
-		return -ENOMEM;
+	if (!remove_one) {
+		/*
+		 * Fall back to removing the ranges one at a time, which needs
+		 * no allocation.  It is slower, but this only happens under
+		 * memory pressure.  The caller ignores the error and recycles
+		 * the ranges regardless, so bailing out here would just leave
+		 * the server holding mappings for an inode that is gone.
+		 */
+		list_for_each_entry(dmap, to_remove, list) {
+			ret = dmap_removemapping_one(inode, dmap);
+			if (ret)
+				break;
+		}
+		return ret;
+	}
 
 	ptr = remove_one;
 	list_for_each_entry(dmap, to_remove, list) {
@@ -350,21 +378,6 @@ static void inode_reclaim_dmap_range(struct fuse_conn_dax *fcd,
 	spin_unlock(&fcd->lock);
 }
 
-static int dmap_removemapping_one(struct inode *inode,
-				  struct fuse_dax_mapping *dmap)
-{
-	struct fuse_removemapping_one forget_one;
-	struct fuse_removemapping_in inarg;
-
-	memset(&inarg, 0, sizeof(inarg));
-	inarg.count = 1;
-	memset(&forget_one, 0, sizeof(forget_one));
-	forget_one.moffset = dmap->window_offset;
-	forget_one.len = dmap->length;
-
-	return fuse_send_removemapping(inode, &inarg, &forget_one);
-}
-
 /*
  * It is called from evict_inode() and by that time inode is going away. So
  * this function does not take any locks like fi->dax->sem for traversing
-- 
2.53.0



