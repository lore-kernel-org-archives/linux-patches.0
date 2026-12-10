Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911669;
	b=l5sXz379xc4u92aAo1d6qokevBc7a8LIde1IhQqLn7esnMGOYhneMjyHte/WYejI36OG
	 1WtOWOqGurleK7loIQe8sgs5e8yVXzriF02FR0hQkM3SKmMLguirK0kkSP+Ixj+McsPr6
	 V6Rm4s7GnEJibixojbR+ZvyDYlW3bpjbnfuJFDZ/X2I9bjPxxlezdKbMLYJtvzqNpxXSF
	 QG46qF1DKunG2XV388fkxvNDrZQFdia+q5RzD37xZXSeQ/VSkiqOm2qjLOMVQi1dWF3ye
	 FIPcnPuynbbVafdl1258f3Md87aDwyOqnqqwVraUKQ4jFWAUok0QyCPkjJoHz/m9Wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tqmYG1JgFO2/v969v3EpBOSFFf3zAQHFe+n5VDpFplU=;
	b=DTG+aBGKd5BSBHWwg1cmeMwIb9mSRNBgKtel7y8VNLYzjb8vlyWC9BUW2DBBDEwzsZA4
	 f2vnsPbRTuLmhZlru3jDtA24XQb9KO63NTr6hgLZ1CZV53nVJBPk2uRcFEwE/gph8mOJw
	 gMtd3U7lr4874QHMWHZePcFA7E1XfD4qArYSzYkxCuCIEDbdgO5m6D9gZyEO+Qe7yWRt5
	 W5uZkouH8t6KRGwfpJYrounCZuO5sUVCWgdY6c57KMdpG22pEm7GiVolSJlOLKSNv6+dS
	 1MZrpy9SqJLobRdQAo5oDoJ6+QT8jDoNc155Mo8akz1b3SRxiCpKms+FUNZrr2KeN9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wkYt/K6k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59784606A329;
	Thu, 10 Dec 2026 14:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wkYt/K6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83EF1F0092B;
	Thu, 10 Dec 2026 14:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911669;
	bh=tqmYG1JgFO2/v969v3EpBOSFFf3zAQHFe+n5VDpFplU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wkYt/K6ke04lmpquYt1TrUwq/mnVAdIvjliQEEG/vHKIUUdNEdsLIS+9jTNwBevEX
	 VtKBWg0LxE1s4E9t/DEntN1qF0Fspx6TmggmqsrSKUrgewKLu8+t1PL5BjtQWmHFca
	 tIhWciBGde1pVbrr1Ixx2sA2ScnoSKCRsLCnYajM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 041/588] io_uring/filetable: dont install O_PATH files
Date: Thu, 10 Dec 2026 14:31:53 +0100
Message-ID: <20261210134033.076900400@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index cb1838c9fc377..f547ab1193b10 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -67,6 +67,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_table.data.nr)
 		return -ENXIO;
 	if (slot_index >= ctx->file_table.data.nr)
-- 
2.53.0



