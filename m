Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441121;
	b=4PlvvcXMgZk8AWDOqKVC2dgIwV8pTH0Yl+VGKAzRwKdMmwjEt4VQStjG0kwu56WO4SKB
	 9a/LgA79AWeH9W2W1oYMr47J6kcMBO98DIysOUZthJ23hmkhUQCuAsD5jv74KhiazUxHj
	 2VNaA0BbZ63P5yFrtTxUHw5seqIZUoRbLivyJTef/RJZC5zXwdJxCZUbKmdleFSjpflwj
	 uVNANqUUd4DkNh0VzRl63BpSqoEM19Xwlw4B5VNM22lVC8jWzTodb0C1IWOP5kpdjPzL2
	 dI9aN5rqta3UQTlabdWy4424gySKdrSGaWsyuyoEsrA2IEw77dbOc3wNHLxCCzpvMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZwK/tuG3wqR6nyisNFAmpAlY1rlACbNWNGACzameF4=;
	b=KLJuiOTft3xmTwR+2woMAZWZzTexHcYKGoSByPcqiJPBkZcG/CPqZbRHH+OKgIS7Ii+Z
	 u49fEaf2YKrDQ06IrTOP2Kbvnwfs96PAmPg7habJ+zgJHTZtTyXWj/LWRCJyOa5qv29GU
	 OvKCuQDJlWeU7DBOkEbxe5AhZAxM2dZCvxMTLUd9lO5uweKdd08fTkrGq9oxyzvsdPndu
	 fqfNPibH7pdm+MjJzq8HZ169rL54G2xJFeijQPjCad7fMk+tjP/XlDwSS8Ygc0Qlp1Gkw
	 b4Q+GZthwy3NEUHjQD7ELNb6mnPCcVNrL4pEGfRN4onFyR/B0HrAoY0Yn4fQF+Iwt6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=POGapQYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D08606A31D;
	Wed, 16 Dec 2026 17:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=POGapQYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD79E1F01562;
	Wed, 16 Dec 2026 17:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441121;
	bh=tZwK/tuG3wqR6nyisNFAmpAlY1rlACbNWNGACzameF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POGapQYy5D6B23gTINsBGFkZYgvAK79UNpiO4K99Locm//nlyk3DeN430uwC31cjn
	 dkFGIyuT9MdG3yImBVF+zGL1LOQPdzwv3C0xg4NtHsNZj8FCKooVJw6kBsrJZTxh/j
	 LjBEb18cSrKc0cL4ParGaLI6TiszW9ohu+2hEXiY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 312/747] virtiofs: zero the reply region of the argument buffer
Date: Wed, 16 Dec 2026 15:46:22 +0100
Message-ID: <20261216145314.362437954@linuxfoundation.org>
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
index d85a28c516af3..721d2488322cd 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -699,15 +699,16 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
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
 
@@ -718,6 +719,14 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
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



