Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433901;
	b=ZexUL3Hq5ild5f/pTx3YbLX+08g8lD/U5dT3sOl/6R6vtxG/aQk5AUwwg016RUTwFyMT
	 c6RbXzKNIL6tWMe27jKTv6IKdUJdIa9UtqAzQAhyilRkbVbmTPFjSx+/GRi9OvbFq5sP5
	 0CK/PqnqmxdKgCMntXbvbdlN8bl1ehxUJohxd+x7btevpaT5zaBf3NxJlIrB9tYH2GXKa
	 2FMBEOLUuuzXkR/EZtmds03PqSRliouwXA20/AHUja6SApqyHzTZtrm/s+vnemoMgElHJ
	 zofq1gSXcDsRo96ZnEbfw6Tfl09X0ltLy5TchwatzxsOZ9+UjM0R7EYaRxiyYqcpGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qQi4/YPiPI/phW3Jdw/6pJokYu8BF2g0p/ojdMUHAJQ=;
	b=ww+TBNaS6OOZ6RVLQ1cmDKRCUscJmO8x7zaEhUIXRN4PUnlp3Mnu9vZp56SMjR4DHtld
	 FwEpiwPSICKO3AcH+vyML9zruLPDsg2quatcFL7YILXXQh6hdNL6kPNAFECWbKc3jBXJf
	 /yFinZPfrKsF0nNsBvikoETgTvkOxcWq2pNqW7CdSWDQ5mv1Re0b7pkH6OhKEkvPNQOn5
	 kMSll7c8gugt3WruF0tn7fJHdc+cHiHNShK4T02uI/ECdjHovmVRoECvJqTPxTFs2lvsk
	 MbOrpTWslHEzsPlrG0k+GTHSsAv9Gmw7A2FM7ThhqjIAwyJ/QTz5kxDaLoLGG46nZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oajIAjTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488C9606A322;
	Wed, 16 Dec 2026 15:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oajIAjTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3D01F0156C;
	Wed, 16 Dec 2026 15:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433901;
	bh=qQi4/YPiPI/phW3Jdw/6pJokYu8BF2g0p/ojdMUHAJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oajIAjTIuwWHvNE4JhDo9FsWrPSBENy5xUatZTgN+AB+OJK08lxJlHxIYgcpYhHrz
	 5kmtm5C0TL+AQD6QJZGqYU+J/jvWJBuGVBHC9Vdst+I4sEHMfg87t4cicHoZ/G4n7j
	 bFG7Caurwd7Hbg7MRUP3oMHO4jNmD7lrSfYDit2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0361/1124] virtiofs: zero the reply region of the argument buffer
Date: Wed, 16 Dec 2026 15:41:42 +0100
Message-ID: <20261216145351.462738075@linuxfoundation.org>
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
index a1b6d4ac3c5bc..fcaa76c100ce3 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -701,15 +701,16 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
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
 
@@ -720,6 +721,14 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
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



