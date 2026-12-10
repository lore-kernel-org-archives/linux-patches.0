Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915550;
	b=jpH0XVMU2TJYBRNL+sh/71PkA+5iiOClwDw/9sl7jOyNMseFQAoYaQHp8jy1kdU/JSBd
	 GXmfsX1gLlkRngoTP55umtFunc3MyN9MGUOBRrNYzfoj1j/OwTrOe8xlfwk2fXeCVnHwP
	 uOAvUsPKIekpcsiWxJWNKqNEjOfLgJa4KZyag/jxeJrrqlGdzxpM1cp50DtSTOcx03BGU
	 jyGs4k/706pvcyHiVJBubh/JOpsDpTvyPXbH3UhbRRRjYRDzGRPNFOF79I1B817qS05qw
	 hejW4AW/DwuQBqgYRUDdGbe47Sn8V7eUHxl6dAovxemmUId5RRWJWkYaNNGpAjcs72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ebPlo+KBkSbZJYzJGfsduKoTNruyw0o1A1Ogpxhhqwo=;
	b=xmN7+Bp6PKpHwx3JZK/QPZkfLvnOKF7CZe3CAgAcrTFuWjR54gBTofjkrwXFikY5C+Ep
	 2ZRXcnw7UP00tAtIwMS8wmPBkzGycibsuq5WJ53d+6xJoSbhMjwo3Fw3FMPlKZ8+kOsBh
	 bgFDBpVRXEWab092lLLNlmKpLxvewqFl7Ql7CgdQ3k8q8ihlZM/3mmZ9aqopjPJyLK8XP
	 474aGXfSY6PKaQcuV0FWgkWRf+xiKt+GLzo+M5v1kfR2McGIi3CnhuGYin4QeWed7Cm55
	 NwWvDQ7e4G2oAafRVwv49GDghPg1MrFlMrFgmcAWGjmgTbiqxIKBQGUYgOERmybk2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v4w36V++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40804606A31A;
	Thu, 10 Dec 2026 15:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v4w36V++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968BC1F0092B;
	Thu, 10 Dec 2026 15:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915550;
	bh=ebPlo+KBkSbZJYzJGfsduKoTNruyw0o1A1Ogpxhhqwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v4w36V++ze9neDQZlABsBucbkC5N+EftoNbL9AjkDdnWiZ4NNUI74MCxN423iZpQc
	 qUzUGRfyIDJ5VBaggFHo1owJZel18n32mjfZrfRBxKWXYnuT6PBg3sgx8U13i0dHuS
	 MWxE1H34W5Dc5/XKQjkulmSdG5Yp6hrgXLJ9/1TA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 074/502] io_uring/filetable: dont install O_PATH files
Date: Thu, 10 Dec 2026 14:33:42 +0100
Message-ID: <20261210134025.136299284@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

Commit e49d115878796b7b7f77f821d67b7b2f7ccaf400 upstream.

IORING_OP_FADVISE with POSIX_FADV_WILLNEED on a fixed file that was
opened with O_PATH can dereference a NULL pointer in the readahead code
of the filesystem.

The opcode handlers are written like the system calls that they mirror,
which get their file from fdget() and so never see an O_PATH file.
io_uring has to keep that true for req->file. io_file_get_normal() does,
with fget(). io_file_get_fixed() checks nothing, so a fixed file table
must never hold an O_PATH file. The register and update paths take their
files from fget(). But a direct open, IORING_OP_OPENAT or
IORING_OP_OPENAT2 with sqe->file_index set, installs the file that
do_file_open() returns, and io_install_fixed_file() refuses nothing but
io_uring files.

With O_PATH, do_dentry_open() returns before it calls ->open(), so
file->private_data stays NULL. generic_fadvise() has no check of its own
and starts readahead with that file, and fuse_send_readpages(), for one,
dereferences file->private_data.

The fix used here is to refuse O_PATH files in io_install_fixed_file()
as well, so that a direct open gives what an open followed by a register
gives.

A direct open with O_PATH now fails with -EBADF. Until now the slot
could be turned into a descriptor with IORING_OP_FIXED_FD_INSTALL,
passed to another ring with IORING_MSG_SEND_FD, and used with
IORING_OP_FGETXATTR and IORING_OP_FSETXATTR. No program that does so is
known, and a fixed file can't serve as the directory of a lookup.

Fixes: b9445598d8c6 ("io_uring: openat directly into fixed fd table")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/filetable.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/filetable.c b/io_uring/filetable.c
index aa9f0abcd8eea..802a45c6ee746 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -73,6 +73,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_data)
 		return -ENXIO;
 	if (slot_index >= ctx->nr_user_files)
-- 
2.53.0



