Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438405;
	b=a2qy3+VLFA2gFxP1XamY+/AKqidbtvT95voVCUQu6/KLMFrhV0APVFJCRJ9JbN5m77fM
	 PgqRThwPqeSokHT8DHvh3YJZwvGX/pVmR7v5VLLJKsdKgO0FaGVmwHu3h9r+4NFePgTeO
	 wAn4gvr/NpwsenG4YaN6QzMgjqFwmJUXDyl2r4WIuH9yn3P8LmUJCX8JZMFY0xhZCUJCp
	 SuLz3IipSAkfhIA9MriXMFaUXDR/1HM3xNl9OTQFvk5HuU7xezCStrudBl9JNaJ4akW3j
	 sD1qALom/Cp38p4b2tvXfvwAKOi98qJyPd8iF3NYKX+5iy0hyJyjIlCiG5RlPYFHsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZPdGT+jTJE8GNCS1HB4drlocKXvU3Rq409vMO3mAq4=;
	b=ghAP7Ss2xuHOj4Z5a6WPhzP9ZhMDdLQjy0NKmtl4LG8HUGZWlP9lkaqCAGeR5Ekm2ppy
	 ixJ+2XLnbpetopoEeTbIBDZdlj+KZ5v9hW5p0zmpCjXkqDhTpgvTI2UKBt+h2GBEaJsav
	 dq4SGhj3etg/dT4aH7h3vq/WTi0hW/LX/RUIxKgLDYvcVkj0M4vpsXyRWQMnS5YEj9c3w
	 inucVfhDLEVdczxqBaNi2MaBcHz2O7BZNMfjWY9bs/FK+TQWiE0iPWT70TSo2nVO28EPW
	 fXiw+plkWZPdc4BFJvfkTV9ATgnrUGq9tUTGq4uX7dyfAH6Cm2JBpcx5EwGfqhzBpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DpJhobsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A99606A326;
	Wed, 16 Dec 2026 16:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DpJhobsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AEB71F01562;
	Wed, 16 Dec 2026 16:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438404;
	bh=uZPdGT+jTJE8GNCS1HB4drlocKXvU3Rq409vMO3mAq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DpJhobsn0ARhXPRr4rabH3HkUULaZs+0Xl+rzdqmfnIEP0doHJ8wB87k9ZppWr2Z5
	 lA74lbqSZAjs2Nh3RRDrLNdHzz5PYiiF8QN9rLt46EaDHFWGKtH2pwMkiU8fcFf+Km
	 KuFVJvU2ncZqicalKsoyNaRsC/+w7J29ICPOPekA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 331/986] virtiofs: zero the reply region of the argument buffer
Date: Wed, 16 Dec 2026 15:43:10 +0100
Message-ID: <20261216145337.246114749@linuxfoundation.org>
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
index c2c8a902a0309..7f89d3b3675d0 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -700,15 +700,16 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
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
 
@@ -719,6 +720,14 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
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



