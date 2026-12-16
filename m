Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440499;
	b=LLW7Mua72UhPYhA8gZj7Nhqy5OmxSQXZ+5iyRumMjO+XuFHoDA5+viKouZtfaIaxVPYJ
	 d5VYZsGa4UAii/woG9axvYShBlC6j9xCTqVwp7DEBQVAFVZU8yO9L7i1fKzhqTMR7hccE
	 MWHyD7I28+uV0aJi5Jb/QHQbRWCEQJo2CIk39Jqc1Vu+g7O/3VYFGm9j6+rNaQOm4Cn5g
	 3lriM3uFDJXnCOn//zxEvc5uhpmTDCMgiFR7wnRr95Z797XqMHcvBQIZq4znTACRtCoeM
	 pEz3z45ISf311rG3vU+xsuiP2dnBhfc7Pa7QVfQxw6S4KX3hqo3RnvgUQA2D7Vifvyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GSELdLkgmindc0NI8+2/7HxBAajglw/zBhTrwKRJ2Pw=;
	b=5IEjflrVt5q7Y2Q9NgYanKF8vBz6Er7rgraslXDvDHtpAtJORg/kslJQgUYMnvFLOpvb
	 cKCxqaJTMgPW4WDufL2ugnhl43/nJ2PV5jmp9bR5Z/z8za3lM5fM+ni2kam+Uq3aDWH5n
	 TqW8roTtN+pu7kNgVUAmZo299QLD6Y8AmZs8Jx9ayH/YDVwDLm2ZS/W4q/q5kVHhVOLx2
	 /twbdLa6f5V6+ia+N0tq8YppR8s/08CJPXqUv+lQ3PnqanVfWIn98yFAh+moDnHLaQqKe
	 0tq/AEkTzVVUc7Feno/PsDr2cNPjQA6uXggxIWY9WWmGlRfGOx+uT78OUPqmrCbLeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AQHW8A+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E7E606A32C;
	Wed, 16 Dec 2026 17:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AQHW8A+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966651F01569;
	Wed, 16 Dec 2026 17:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440499;
	bh=GSELdLkgmindc0NI8+2/7HxBAajglw/zBhTrwKRJ2Pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQHW8A+HXCDccFHknkSwk09HCL4mPwr3pC6RoVUOr1VTmJGbcS3W0BJhmBlowi78Q
	 usqIvebzLk5AHppPSeE1ZpS+9OYRqxAzdEHxENTL+VjofeM/CEVOnsWloWKegSnIkV
	 j3MVkvKZ1S26K7Ly0rPlXWzwrwBwSCaVUVcy7pOI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JongHyuk Kim <malhyuk97@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.12 089/747] io_uring/rsrc: dont coalesce folios that dont fit in a bvec
Date: Wed, 16 Dec 2026 15:42:39 +0100
Message-ID: <20261216145308.080161881@linuxfoundation.org>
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
@@ -991,9 +991,15 @@ static int io_sqe_buffer_register(struct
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
 


