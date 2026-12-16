Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436748;
	b=UWwKvOeBP0lLv9mq7NXqzc82f74gUAnq2iB3a5ooY0ie6mkLDcgLE3vCx9FB1ikbxlzJ
	 ry3fP7cwz1RnwnTMn9NS6iNZMdBxrI7q+fFPoc2pXozF+qnQhTyw5d/WT7MUmyoCXl2LY
	 8UAnu+y9uFtmMl5rvIGlyhU4/eg4Y9nI9EWHncBscdYgGyotmr5t51iNLcZfW+lVRzxNW
	 aU+kZ0hLHCOMaQT9Zqq363ewvjkSSKLwM43bubFTYGCue/aDu6t8G87KDTxzdn7I9qD/u
	 +j71FSvOvnUOCRcdhxmgMsEfUDcSU3TUCQ4NIT/8JwU3glTX5E8x/IIbuwQ+1c36Xsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TvJvvt5WkQEqisy7jHDxUQd/w7gvefjkTNjp15NLbCE=;
	b=J5A01WL3PM/7ek4CSIFMGNZS/JSPa69RTKf5yBadDCWRH4XVJtlfOZgSrcbKtTsr47Jm
	 I7Y2cjExgZk0u9aASpDdNxu1tOmZ3M3ZDygpHPNswLJyXuGU8CfT82ZJJroZaS1pI7f+e
	 MGErnrfghrCA8FrCQeHWaQ4kXLLLAnvbOFzMb1pkFNOO7+Q6dZCBZsqHoJ4Pdh1gDQdsy
	 Awh0D+0dUVqzGgwOwxZskD1XbekZp+Rv39IzEn9/OoExc/2qw3StjtvsIoV2//FgoEEYR
	 aZbp6YkHn/I9ZLhRwHqOKGW0aiW+Y3sxCUaG7M4xcdJJkqmBpKRTHBw7HDDODfzVcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FLvWrvuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEEC606A326;
	Wed, 16 Dec 2026 15:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FLvWrvuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4881F01566;
	Wed, 16 Dec 2026 15:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436748;
	bh=TvJvvt5WkQEqisy7jHDxUQd/w7gvefjkTNjp15NLbCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FLvWrvuz5SikkGZrDBlzh0MezLlPam/bzHRAUcScuflgss3Fd/VFCXn9Unwsse+z5
	 +Dpf5r2kVfIKvPalIliENuk5BwQQ/Z04ZmvPIG2blvsjpggJdLHrQ37ZXyQEityw9f
	 ogHD0B6dnXRhY4J4SAf22szWwwuEmWrrGUb9x8Mk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JongHyuk Kim <malhyuk97@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.18 044/986] io_uring/rsrc: dont coalesce folios that dont fit in a bvec
Date: Wed, 16 Dec 2026 15:38:23 +0100
Message-ID: <20261216145330.615153251@linuxfoundation.org>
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

From: Jens Axboe <axboe@kernel.dk>

Commit b24e8943f90105a06677ab3c187ee8f93a4f2183 upstream.

When a registered buffer is backed by huge pages, the pages of each
folio are coalesced into a single bvec, with the offset into the first
folio and the length of each folio stored in bv_offset and bv_len. Both
are unsigned int, while the import side works with the full 64-bit
folio_shift.

For a buffer that starts 4G or more into such a folio, bv_offset is
truncated and fixed buffer IO goes to the wrong place in the folio.

Since the 1G cap on registered buffers was lifted, bv_len can be
truncated as well. A buffer that covers a whole 16G folio ends up with
a bv_len of 0, and io_import_fixed() then does:

	if (offset >= bvec->bv_len) {
		...
		seg_skip = 1 + (offset >> imu->folio_shift);
		bvec += seg_skip;

for any offset, which isn't when the buffer is a single folio. A folio
of that size can't be described by a single bvec, so don't coalesce
those and leave them as one bvec per page.

Cc: stable@vger.kernel.org
Fixes: a8edbb424b13 ("io_uring/rsrc: enable multi-hugepage buffer coalescing")
Fixes: b4e41050b212 ("io_uring/rsrc: raise registered buffer 1GB limit")
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/rsrc.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -808,9 +808,15 @@ static struct io_rsrc_node *io_sqe_buffe
 		goto done;
 	}
 
-	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
+	/*
+	 * If it's huge page(s), try to coalesce them into fewer bvec entries.
+	 * A bvec has 32-bit bv_len and bv_offset and can't describe a folio
+	 * of 4G or more (16G hugetlb on arm64 64K pages and powerpc), leave
+	 * those as one bvec per page.
+	 */
 	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
-		if (data.nr_pages_mid != 1)
+		if (data.nr_pages_mid != 1 &&
+		    data.folio_shift < BITS_PER_TYPE(unsigned int))
 			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
 	}
 


