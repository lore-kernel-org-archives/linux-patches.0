Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910201;
	b=4AxNh9QjzdhyW38awcctZj3QMgA9hkAvyE3RBgUZIEEp0Kl3zOHdBc86kJVp9mfXrVsR
	 Ktthv6mUkJ+WJY95UsaSmdxD1T/GhvYPHhDfPujArTjXP17zpFPDik2IZQvTO4QVK9C6m
	 eLsq0z27JubYNTsS26iXoFoLmJRKrqj3leN8Qqq14AO84W6qnY9NUBcnFrzejfxVbdRpP
	 /ytMPQJtRiDzWtdxi/nb3qZUfZYTiNbcTyXdpJMeUttx+Ayujikbi67Ew8EA5Jt37J6UR
	 XkHW4Om76cO0EZHTAkNcj7jya9AXXrAHukackw4cYW2jsTD5b5Ds4J1UMGQ+V4BYcsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J4ImXQuDtjngZuWV5ycVunE7vOsAtXTTRIDsiwF/Y+k=;
	b=Hg5etC9Cx4ie/JZjOZZB4jJV3Hvc3rBdF0WXiZPP2wyd0Yzf7BWPBM+mwIxnD5Vuq1Gk
	 Fn085e7bhV2HIjHF3ZU/Eyk+zP4aKhbh70JnQQ8G7C/w1em8X4HrjYSa971EUgUj8v+JI
	 nzOwaVccPLwatpWq+MKYy9mLu3xJ4n00fJSzvCETuIdYW12CHx7HxZj/a+JIpFs+FKH0T
	 7yxwRPikdwkB0BShia4Rh1Xk+Tgsqkntkm4/XaSx2/WpgigxBVK2n2lIbClYZMULkdBMi
	 QSN4aoU3/JlCBXkRzb1f4Wd47+BnV5OkHhdwBFUqDcQabElsO8NgfDKSr7lYyi1CxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=etMRtk9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CE0606A335;
	Thu, 10 Dec 2026 13:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=etMRtk9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F361F0092B;
	Thu, 10 Dec 2026 13:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910201;
	bh=J4ImXQuDtjngZuWV5ycVunE7vOsAtXTTRIDsiwF/Y+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=etMRtk9JBnpY2qbqDHwvqI623/2L9YcLr62W3T/uG7CbVWmxm9F5MbE03zLUl00Ub
	 8lf9T9f1VRrMaBZovtLcqnVGHx0GSckCkF7FoWgX1lyUkrmH2wRYnaKR3vYmrmXymj
	 gNFvdxUsuJUIF5V3ecxWju856yg+zzGdmblAIWzo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 028/509] io_uring/filetable: dont install O_PATH files
Date: Thu, 10 Dec 2026 14:32:55 +0100
Message-ID: <20261210134024.020987277@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/filetable.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -67,6 +67,9 @@ static int io_install_fixed_file(struct
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_table.data.nr)
 		return -ENXIO;
 	if (slot_index >= ctx->file_table.data.nr)


