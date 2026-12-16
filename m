Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443145;
	b=tGyTD9DvsjEN4NcGSntiXf3yWkzdr5XH+6INPG9st3W5zumEkXCXlFlT10usYzQHbE1J
	 xwIJVtx3ndnb2EX/+EDx4/C15/TdU2PzvcWsbbfBJRC/4vgxseCUrAPUk4wFAkrbpBi9e
	 lxRlOqdOb2VfxGyLOVgYRYyoCJxZbVcc49TT0prphJ9Vg//rFgmLuDEJwUeJZha2BX4CB
	 NNH+Poq4TG167KlNwzBgKmWh0HD9uiTejelKO1SXLiTVICCyu7RW76BqVUVY1i9sQA47m
	 GCcZ9ncMMrUSb647uLYyB6cne9yYWPt0N/tmyJfNZjad64ABRVg2ySHpeWQtmpJDzKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3dPTc/KxKnCVuoreKWSG/zxV9zu/QPZkeVqPVrHaUwo=;
	b=oDApROda/qmEUiKBNw5iGCcG0N9dUC+HygjXIenJCFRF9Z1ES9IyalFU+ZIyCZYZdtqs
	 eCWmXIb9nfvJplnrbfuhq6bX/zDXemnoQ8mU1xya4mgleIcKkl3xooJqSQxnsZ5He2d1v
	 fUc1TS7bjBYFxNh8r5vs0sePCOx0VzdWI1chCyHaxufBIJRcr9PSk38CB3zmXq9PazkP7
	 jg+a5KCxaR9VbMMhQp3mKPZH8zrR3SMx3TKucGpVdrGXSwbltAAIQLOAtOJaMS33/cByo
	 MPn22nnpaWhm1JEM6juLto50zQQdVoohfzswrsId3uaqdTIoZ1ObuIUsIiKFwSlzgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pl21sbLK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223C0606A31D;
	Wed, 16 Dec 2026 17:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pl21sbLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B491F00936;
	Wed, 16 Dec 2026 17:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443145;
	bh=3dPTc/KxKnCVuoreKWSG/zxV9zu/QPZkeVqPVrHaUwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pl21sbLKSVu7vd+3gACIB9I/Goea/vIGlle3v8a3c4sVhQyVhr1snXWmNfOASOz2D
	 5da+9OuFcRZMUFjn7CIdE+AhsqXBveHoAHnrszXGrWvPieoGrE72233QBR5nYOcsSn
	 65QDmtb9N5CoIJc51vSasnMZRCYQyBiqPbx+ZXSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 247/631] virtiofs: zero the reply region of the argument buffer
Date: Wed, 16 Dec 2026 15:47:03 +0100
Message-ID: <20261216145300.685931069@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 0d2eb896e634c5c843600780164a9fc0f0cedf72 ]

copy_args_to_argbuf() allocates one buffer for the fixed in- and out-args
and fills only the in-arg part.  The remainder is handed to the server as
a device-writable buffer, and the server is under no obligation to write
it: the used length it reports is its own claim and
virtio_fs_verify_response() has nothing to cross-check it against.

A reply that declares its full length without filling the buffer makes
copy_args_from_argbuf() copy the uninitialized remainder to the caller,
so a server that fails partway through writing a reply returns stale heap
contents from e.g. fuse_statfs() or fuse_getxattr() instead of an error.

Commit 5364d081125a ("virtiofs: validate fixed-output response length")
covers the case where the declared length is short.  Zero the reply
region so that the remaining case yields zeroes rather than whatever the
allocator last held.  Only that region is zeroed; the in-arg part is
overwritten by the copy below and the buffer can be as large as
XATTR_SIZE_MAX.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f0d6d4a3-f5df-4f72-ab09-802e5aab49a6
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/virtio_fs.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 3ae3fd2d06c08..b49dd23e15fad 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -511,15 +511,16 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
 	unsigned int offset = 0;
 	unsigned int num_in;
 	unsigned int num_out;
-	unsigned int len;
+	unsigned int in_len;
+	unsigned int out_len;
 	unsigned int i;
 
 	num_in = args->in_numargs - args->in_pages;
 	num_out = args->out_numargs - args->out_pages;
-	len = fuse_len_args(num_in, (struct fuse_arg *) args->in_args) +
-	      fuse_len_args(num_out, args->out_args);
+	in_len = fuse_len_args(num_in, (struct fuse_arg *) args->in_args);
+	out_len = fuse_len_args(num_out, args->out_args);
 
-	req->argbuf = kmalloc(len, gfp);
+	req->argbuf = kmalloc(in_len + out_len, gfp);
 	if (!req->argbuf)
 		return -ENOMEM;
 
@@ -530,6 +531,14 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
 		offset += args->in_args[i].size;
 	}
 
+	/*
+	 * The server is not required to fill the reply region and the length
+	 * it reports in the used ring cannot confirm that it did.  Zero the
+	 * region so that an unwritten reply yields zeroes rather than stale
+	 * heap contents.
+	 */
+	memset(req->argbuf + in_len, 0, out_len);
+
 	return 0;
 }
 
-- 
2.53.0



