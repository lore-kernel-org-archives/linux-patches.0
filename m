Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432966;
	b=MtNqLNkRYx9u8TZRvKEHGCxqRUiHCtAqsXvZJb5GpFJevKY6J9m2Sw1CtmCDMKjywSI4
	 gUPANJn4rqPeAxwKf55uRGbLXqH0SoP2gU8twZh0H+sowyLq1Mscl3spD+LZOOZvRQvr7
	 GufsaRDSAmHgPUmMGzNGJAA4XJsSP6MIF73BdNts5X8NKSu8QHIF4Pjl+y4Uc+Eb/7B3B
	 ZNtWdn8EtjA3kQCpsBlOnW5P16gTHV+82zBDaNZv17Y7PccpmtDSuNdIh7x36kOTdT3Jf
	 1VsjGJ7wq1MaNJDicskUFs5tAqHl7SldmA1u2Wwzl5+dgmpNE8kE4QdxRIk4rkMKi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dXSBs9p1kUG4s/UAHwsRuY3/nocDm5LWtTw4U+CbOsE=;
	b=ucYXv5qvJIJN6+jFGMcDAooXmNDDFUaZINYR1MAp6WxtXtcW0MzrK0b6Mar7HotDBUCj
	 1QXp3nHNtRLQU6uqyn408sHmhakGS8T4hljObI46UQa43Dn5SRWSev9thOricijDJ5sSZ
	 qAFQ5CZn3cmNBiL6DaUlJNGvil3VrZqGJQz1MiV0elw2ihAtOuvcFA7rLcDFLyLqVd6eG
	 rzLOBxf1EA37/MV4Ds8i3DGl20FH3xjYLd8Dste77OMGwWkLVFDMPi3w8vV4I7QxK31ih
	 sgmAfU8gH8AhlI5Lyxj0d6x6ONoEjDAyXBcGSIiTTeZeQQ6H2G0kdAcMDn/hxxsmJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v3xMTpUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5FE606A31D;
	Wed, 16 Dec 2026 14:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v3xMTpUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB0A1F00936;
	Wed, 16 Dec 2026 14:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432966;
	bh=dXSBs9p1kUG4s/UAHwsRuY3/nocDm5LWtTw4U+CbOsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v3xMTpUbSuWfuii/Iy8Cmyeoa/A+P/HNy7mMXbJh/fhLewPMtX7i/M6OMyyGQicBp
	 xociEN/6mXOF9FU9C7pxsafPh1YHoW3qXcG9AhNpRaqzWjIIOoCJblhSzYjKI+aSEi
	 eWrplBargFrqah8bfCt3jQl0XZAAgZCfjmTO1TyQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JongHyuk Kim <malhyuk97@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 0012/1124] io_uring/rsrc: dont coalesce folios that dont fit in a bvec
Date: Wed, 16 Dec 2026 15:35:53 +0100
Message-ID: <20261216145343.021872523@linuxfoundation.org>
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
@@ -903,9 +903,15 @@ static struct io_rsrc_node *io_sqe_buffe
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
 


