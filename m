Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916960;
	b=sZTcXhXUlvj9J2/Y8theV49uVT/R91vLOu/1V9JGDBV2LyMnYuLHWQbghV4NyMu8Kp/8
	 MFuHOcSG49Y8NsOKnUEHeopatWTz5r2Hi/7755Cw66Ud2hsjuU/RT3t2DQ+3+e7ql5tI0
	 WdBhw0I67LYZYaEKjh95mx1yp8y3PSGSz/JC+juJbNBF7VnGWJRjwKh1stIJLflmk7yig
	 Bdhnu09BdNdfeWyGENDrNfWa0eBfweDnQpHqBC95HxfHbISrEgy1l9N1USYnSFkxRHUaj
	 XzmQhtdpX2Na+WHYeel5Y8pByZDtNJrz3IdN1KlMdv4kX/jVRsw52J1ARZTEVM5PupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6hc5fauMEefq8JADWdHQDz29qYdIsFnpJoA2tIIsXXU=;
	b=UNvmL1ObwmjuSyyuKhTP1UCMGQ31/FqlARMC1VRxqSjoMgLroKunCPudd6GjdxXl/rUt
	 kdVVSzmkHKo8KK5grzRapBo7pf950bdCKSA7NWZ0zWK4fkZ8IdOSTlRFoVawGdZ7YLuTg
	 /FitSIRuUUNmjcsEkYtg8NzIbA5fQNLDBolMk2Tton4xNjFhdhjO3gWAQGmZ+ciKeRez8
	 ULcvFCXNxxzEPnbdHVJCeUTNrr7BhtzncFWhvCe1WHR2MyM4kjRGoFqB9OvpJDciQfcYU
	 Ial3eyu7r3lPWVpPHteXZAXgB1J96872P5tKhTkCV8hN9tvHpQJFeAFd3PYagcX6wxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fawtFsei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF73606A329;
	Thu, 10 Dec 2026 15:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fawtFsei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7DD1F00936;
	Thu, 10 Dec 2026 15:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916960;
	bh=6hc5fauMEefq8JADWdHQDz29qYdIsFnpJoA2tIIsXXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fawtFseioSfWCBOTagi9fUoobn4QbodFMXxGbMriNmktxZ2TgH2b0uSHerF2zi07T
	 5EBQxi4NXm5mXIGD0PV/HMQBFlImmg2trGgmPYwDUU55boCfzrt+TkDEMDkrVkkwO0
	 dIbq/g5v2XnT9puN9ZqV/MXPRhAXye6RXTtY4ErI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 058/443] io_uring/filetable: dont install O_PATH files
Date: Thu, 10 Dec 2026 14:34:21 +0100
Message-ID: <20261210134021.440625091@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 6a4d0bece0c78..ada4b27baca32 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -74,6 +74,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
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



