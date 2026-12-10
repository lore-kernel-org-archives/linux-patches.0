Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910263;
	b=z1x5U+tRm4pxoeNcG5h6bPN4RILkAc/0+x5sxJiiJ/9ImVPRKYyKIWRSUdDb45OxjS++
	 PUR6JKbIfuwGAZvnerbjDYr+Ij6mwZvaGy6a8RdVlzo+bzs9WBQY0+TIkYGye5Hgs7N/x
	 TRlrNCNmEjOj0TyPC5Be1ytbZoUGZhbSVrj7j0DEYqmMd9Df3+hpSyZ5Xt4vEgRXiSiCJ
	 BK34nJGxnPrX7txzNjVxjgZtqPkCYtaWOpDeit9i1S1Gc+8G+veA9tdW0bMZcGdJ/NLR1
	 Flz7wBgDRlOnAY89pdNMGjAuF7NbEIUA3vpBJSVQ/3DrkpHkYzhgbuOjWmU33cFGMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jegt77/d0UOeg32IXWd6FMSjZPG0FAAvFhXSHnkqGGw=;
	b=DtgySKnwarGQvuNUdnzjuHCA/ChnlbBke1IGFctOaNYEsc9E72eSu1Ia4iNoRLSFLnYu
	 UQdQSJkWI2ZkH/ayd6uanAXAoAm2dRklBUrzEgJx6gbR+nJPCrPQG0fTcK0/UuGnjUvin
	 YfqM3yYJpGvLzCqloDxgDdUaSVl3Wx8j/4vT+AqysS2lSj5bTVbDH3Gz83/JOMGutObuF
	 tVR+oz2WOkGqESizx1uB3tyBLDdtHeFtoXOrBXbNcsiNGCw4QAyWK00HBMUP7FFut/uIs
	 d/UE2ThJ65eUQWEAwzwANiYKau+chyPhCLToEJee91HwFWilZdLoGiJYatARodz5D4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j+5gHuFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3482606A339;
	Thu, 10 Dec 2026 13:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j+5gHuFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0DE1F0092B;
	Thu, 10 Dec 2026 13:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910262;
	bh=Jegt77/d0UOeg32IXWd6FMSjZPG0FAAvFhXSHnkqGGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j+5gHuFvb+oNXP9tm0uHLOHYsrk9sHxovnQwBiYCGUUUv9uH69Z5J2U6mGTSepNWw
	 4hVL+j/Lz7GVW0bduJ6OiHvD4SfOxV/EeT885pwiZH614mmbOpKCaniprh2Ajidm0a
	 AyOrQbzjnNGIZnuJbgcPGh1O7K2FhFbP3yjdsvAQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	"Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 033/509] io_uring/openclose: allow an empty path with O_EMPTYPATH
Date: Thu, 10 Dec 2026 14:33:00 +0100
Message-ID: <20261210134024.150735323@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

Commit 080434cbb0e9bf03e83f35ebc1cb339546ff6e1a upstream.

Commit 31cf44efa6df ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
made build_open_flags() accept O_EMPTYPATH and turn it into
LOOKUP_EMPTY, so that openat(fd, "", O_EMPTYPATH) reopens the file
behind fd.

However, io_uring also uses build_open_flags(), but __io_openat_prep()
still copies the name with delayed_getname(), which rejects an empty
name with -ENOENT. As of now, IORING_OP_OPENAT and IORING_OP_OPENAT2
accept O_EMPTYPATH, but fail on the empty path this flag is meant for.

Before 31cf44efa6df, both calls fail: it prints "openat: -1" and
"IORING_OP_OPENAT: -2". After that commit (v7.2), the result is:

    openat: 4
    IORING_OP_OPENAT: -2

Copy the name with delayed_getname_uflags() and AT_EMPTY_PATH when
O_EMPTYPATH is set, as io_uring's statx already does for AT_EMPTY_PATH.

Fixes: 31cf44efa6df ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261125180817.3682397-1-hengyul@cs.unc.edu
Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/openclose.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -54,6 +54,7 @@ static int __io_openat_prep(struct io_ki
 {
 	struct io_open *open = io_kiocb_to_cmd(req, struct io_open);
 	const char __user *fname;
+	int uflags = 0;
 	int ret;
 
 	if (unlikely(sqe->buf_index))
@@ -67,7 +68,9 @@ static int __io_openat_prep(struct io_ki
 
 	open->dfd = READ_ONCE(sqe->fd);
 	fname = u64_to_user_ptr(READ_ONCE(sqe->addr));
-	ret = delayed_getname(&open->filename, fname);
+	if (open->how.flags & O_EMPTYPATH)
+		uflags = AT_EMPTY_PATH;
+	ret = delayed_getname_uflags(&open->filename, fname, uflags);
 	if (unlikely(ret))
 		return ret;
 	req->flags |= REQ_F_NEED_CLEANUP;


