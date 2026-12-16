Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440496;
	b=Z6iWIixoeRXNQ66TOAV0CSJ+cFDmG58wijiw+Y4xQBYV01CVexz2pJ7OUlwuwSHtACVU
	 1eTV7HtzO9ut+TJ1BbpzmRK8zxgqHa3brUx+kOZ+mXFR8s3rU0ZUw95KoEedcTW9lGjKL
	 hIl8+MpdVSGATO+x2hpGC+bZ5xmZMPApACX/hmMk9zMiNQDMoKhafUwQb4InS1V8uWDzM
	 JO4LP3HVzcP0N2Q2DlLnwm/nALz0tsmLAHcsB1tszcHfhTJ7JRRDpHppkSGX5AEuPxyKU
	 TH5V7Jes1FRjRF/2E7bID0ezLyumbDVBAZgBLX3ahxYo/e2c1iI45R68ZR0cq0kavLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dyGvIaAtgTRiV4PtqL+ywvTTzAVzdcopZ20X17Kne0U=;
	b=bNmdiw81GH0w+b8SHHy0oiQyTRn7iiLDzwvPdzBxjndzmQjYWaXF3RNmx3luJeoZDkF/
	 SnA7BqVrfUcJ/z9vwfNuEcRs3HbC9sUZG/mTC9DftFHlPRqRLmDlyCsJ+dYFTK3alG3wb
	 8J8x3wiiqDWO+IIRahUgdT3uiIEd8+LAoxBV1qXi2vfgzUCRf0LEu7rd2BSlmTVlHQSBy
	 tmdqWe91xhzItlnv1gUtyd9+1l+WRi2UUmuG0S5IiMcNGzSeRPf/lYTtuJDXYX0GVpNbF
	 4Y/Dh4K41QFSEHVQKQL7hxvqDidufiIDR2zKJyDsAst+/Ffb8oKGUFSOvpOH3J2ZMlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GXcS+HSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7824F606A320;
	Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GXcS+HSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20D91F01566;
	Wed, 16 Dec 2026 17:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440496;
	bh=dyGvIaAtgTRiV4PtqL+ywvTTzAVzdcopZ20X17Kne0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXcS+HSZCfoGDhBz1HQQi/K9S29UExwqNd5DDVBwRBOMkaKmEECo+4M9XpQlOAkiz
	 9DJZCdiXRMnccZugnrPh5aav90s34y7Y5SMNeqKezdEPi6/1GUM97GjraQqaVeoNCX
	 Wo3jhruweO2D2GCkvEo3z97wNuFNJScxtwiJXwiI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavel Begunkov <asml.silence@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.12 088/747] io_uring: dont vmap single page regions
Date: Wed, 16 Dec 2026 15:42:38 +0100
Message-ID: <20261216145308.049966546@linuxfoundation.org>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit de3b9e2e48190be28473ea84c384bc64931facf7 upstream.

When io_check_coalesce_buffer() meets a single page buffer it bails out
and tells that it can be coalesced. That's fine for registered buffers
as io_coalesce_buffer() wouldn't change anything, but the region code
now uses the function to decided on whether to vmap the buffer or not.

Report that a single page buffer is trivially coalescable and let
io_sqe_buffer_register() to filter them.

Fixes: c4d0ac1c1567 ("io_uring/memmap: optimise single folio regions")
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/cb83e053f318857068447d40c95becebcd8aeced.1733689833.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/rsrc.c |   13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -926,15 +926,10 @@ bool io_check_coalesce_buffer(struct pag
 	unsigned int count = 1, nr_folios = 1;
 	int i;
 
-	if (nr_pages <= 1)
-		return false;
-
 	data->nr_pages_mid = folio_nr_pages(folio);
-	if (data->nr_pages_mid == 1)
-		return false;
-
 	data->folio_shift = folio_shift(folio);
 	data->first_folio_page_idx = folio_page_idx(folio, page_array[0]);
+
 	/*
 	 * Check if pages are contiguous inside a folio, and all folios have
 	 * the same page count except for the head and tail.
@@ -997,8 +992,10 @@ static int io_sqe_buffer_register(struct
 	}
 
 	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
-	if (io_check_coalesce_buffer(pages, nr_pages, &data))
-		coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
+	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
+		if (data.nr_pages_mid != 1)
+			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
+	}
 
 	imu = kvmalloc(struct_size(imu, bvec, nr_pages), GFP_KERNEL_ACCOUNT);
 	if (!imu)


