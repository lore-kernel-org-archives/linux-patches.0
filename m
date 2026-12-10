Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911146;
	b=Y368VMo/IojyEqZp2P3ok+yFcQlVIxV0pDgl1Y3ysKnHSw2Vzj/83GD0aKVKuHTulkh4
	 I30uXtLICA6pCiT6AfyD9ePVuOSQdGtz4o6n40dpTzHYRIVhxh5E2iuwjlgDk3pUKE9k4
	 otxwWDw6fwP5WWWL1aXk6ZTE2hqABzNJchgysrOoFxT5yA2VcN/ZHS3EJ8a8OIzRvweBH
	 RnKp/REQjsRV8Oq6EYcjgqjhhzU7VMcv/pZCdgY+YFxF4siJAlEm0Yfhv2kwKPubKI6yW
	 P8HIH+CFWElaLuIRvZtACIlUVODEfTwMAyulLSUO4aTvOqfefxMOCnYilCGl1kFezfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csmRdtMzA6nVitsLujqCU+oheN2EJfUlwHdr59qdN7I=;
	b=UU4N7ID5MOww3HZlP8bvH9BmnFvb3xINi2RU1444IesXw4RyM8dTHuDeIpEC4eqFQ/pp
	 1YfNK94S1Czbm0Xr1wgTR8T1NRlcDI0OzlyikoMappYRyRNA6DQpcurcPFIxImFgVqi0Q
	 UbVomc1ticKAWiYh6jTnZYlp2CVNK+APdUxp+0Ra+sk9uXY5+jGFBY1P0m8Gvyy4tigiL
	 mnoBo/aBrJMWwIk7YXue0aTs5TWaVRh7cEQsUJp0M4FlxxEJIgFXIawmK+kGweAcr/XQL
	 RgCx67+FY6lWVVVZCeVLCxC6eZUeepNvZfwjRHe06FssGOSsOYCDLmJpKW4opj8nQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nskhDU82;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48579606A31D;
	Thu, 10 Dec 2026 13:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nskhDU82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E171F0092B;
	Thu, 10 Dec 2026 13:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911146;
	bh=csmRdtMzA6nVitsLujqCU+oheN2EJfUlwHdr59qdN7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nskhDU82OhatCpQQlSzbwjRL0eGcxPtOMNhHwH8gF4x1PbfzYb2rWyUe2XDcn2Ldc
	 M1rs1Ewft0KQ0v7fCBj6NIZDz7jbrBboIti8CbuxY6ZPhuo2pri3vIDryxiz0mjquR
	 i6bKisFgycRTDlirNdH75E+K5BsxTC/aAE+EFNsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 362/509] lib/buildid: Check FMODE_READ before __kernel_read()
Date: Thu, 10 Dec 2026 14:38:29 +0100
Message-ID: <20261210134032.942811715@linuxfoundation.org>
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

[ Upstream commit cb634df2b91e1f9c9ee476458b2757ca31188cc9 ]

freader_fetch() hits the WARN_ON_ONCE() in __kernel_read() if a sleepable
program reads a file dynptr whose file is not open for reading.

__kernel_read() expects its caller to check FMODE_READ: without the flag
it warns and returns -EINVAL. The sleepable branch of freader_fetch()
passes r->file to it and doesn't check f_mode. Neither does
bpf_dynptr_from_file(), which sets up a freader for any file the program
passes in.

The fix used here is to check FMODE_READ in freader_fetch() and fail the
fetch.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-2-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 995a327f46ae7..1331d29b15d16 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -101,6 +101,12 @@ const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 	if (r->may_fault) {
 		ssize_t ret;
 
+		/* __kernel_read() warns if the file is not open for reading */
+		if (!(r->file->f_mode & FMODE_READ)) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		ret = __kernel_read(r->file, r->buf, sz, &file_off);
 		if (ret != sz) {
 			r->err = (ret < 0) ? ret : -EIO;
-- 
2.53.0



