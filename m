Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440758;
	b=Rkb3MyIz5bNQgfhaNSDnQGbWIkW3b0yLUQ/lJzV/Qs2qP7BYv65kRzJoW/2J02dYTS2S
	 jb9EC5YnCISu/DxaJ0VtTLyp+pJ2OZmBmJwZ9bc4M3/9yIaXP1cne3BVPXSFlGD2nBH9d
	 m/RN3IlMjJpAiAxHReu5937BQPydZjrbY1FOoLHAOP19LJRtZu7SOHpQ2pb2Ug1Vy3JaB
	 WS6QYdL9rSuou6C2JJtuwJFf7/mFIB5w0FAZannmx+uy5OmbWqfFTgUw8wepLZWE8QILr
	 GhDD6dm3uJMnpiV4KJtX25WMFB2e+4j0Ge+fylFj+QCfgBglTHGyTUeiuWb0+6347mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XjAtG3qtdtA5HqDGTWxY0H8kCCSO+EEZHjPOORVROLk=;
	b=uFl+ysD8eXaAs4pE7ts2tB31f6pY+YaLmIi2gUhUojyI/qIa+nIc0o8iT/LwJR+HnJXH
	 mPWRMEqIfrnrg86Pu4rM4uJg3vqJ8Nvws2oqCmDw7MnuvwxvCttvofi5MVdZgHlUF4C98
	 XusjPqFRIwbDjQ/ipT566EFU+jTYDmY4KOjhoVPB+ysO6Yx0k+aC2PqtSdU+CoUZ2aaTf
	 qqAf+rAiKiYoJRyLkakwgtu57yXggOIDxkeNGBcZwjjACkufs5S4Ird6RooaKGPk8ggZV
	 ZQ+7K2PPLhYxRmjxQiD0idKxNpTxM+kEbgwgxS2H2WoUoMzwARTZoRnLxo1KkZDVtxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJwPDymw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA6B606A322;
	Wed, 16 Dec 2026 17:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJwPDymw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99ADA1F01567;
	Wed, 16 Dec 2026 17:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440758;
	bh=XjAtG3qtdtA5HqDGTWxY0H8kCCSO+EEZHjPOORVROLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJwPDymwnVZRpSto82S27CfzYao2EcV2xd7UcnvNmKSWuMmFOAFRRSqXi8ltL5g5U
	 6Iu3ev7Xaxu6Y18O9HK414YQO81agK8wisZoh92i/HHvEVEFaB2wGvOsifveBT+l55
	 2DZkrAVBZVgz8iY4xJyMg35r/6ZPrrrJDmkQF4as=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 144/747] s390/sclp: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:43:34 +0100
Message-ID: <20261216145309.546692362@linuxfoundation.org>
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

From: Alexander Egorenkov <egorenar@linux.ibm.com>

[ Upstream commit a5ca5e4ba952ffc73da6901399609074465b5cb1 ]

sclp_find_gds_{sub}vector() does not deal well with malformed event
buffers consisting of GDS {sub}vectors. This can result in an infinite
loop or an out-of-bounds memory read. Therefore, abort with NULL if
* the next GDS header would exceed the given end boundary
* the length in a GDS header contains an invalid value.
  A valid length value in a GDS header should be at least as large
  as the size of the corresponding GDS header (2 or 4 bytes)
  but also not lead to exceeding the given end boundary.

Use the new macro in sclp_find_gds_{sub}vector() to iterate over
entries of a GDS {sub}vector in a safe manner bailing out on the
first invalid entry.

Signed-off-by: Alexander Egorenkov <egorenar@linux.ibm.com>
Suggested-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Fixes: 30c2df51173e ("[S390] sclp: event buffer dissection")
Reviewed-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/char/sclp.h | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/s390/char/sclp.h b/drivers/s390/char/sclp.h
index 6a23ec286c702..bf48665b2dfc9 100644
--- a/drivers/s390/char/sclp.h
+++ b/drivers/s390/char/sclp.h
@@ -367,25 +367,35 @@ sclp_ascebc_str(char *str, int nr)
 	(MACHINE_IS_VM) ? ASCEBC(str, nr) : ASCEBC_500(str, nr);
 }
 
-static inline struct gds_vector *
-sclp_find_gds_vector(void *start, void *end, u16 id)
+/* Loop over all GDS {sub}vectors in a safe manner. */
+#define sclp_gds_for_each(v, n, start, end)						\
+	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
+	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
+	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)
+
+static inline struct gds_vector *sclp_find_gds_vector(void *start,
+						      void *end, u16 id)
 {
 	struct gds_vector *v;
+	int n;
 
-	for (v = start; (void *) v < end; v = (void *) v + v->length)
+	sclp_gds_for_each(v, n, start, end) {
 		if (v->gds_id == id)
 			return v;
+	}
 	return NULL;
 }
 
-static inline struct gds_subvector *
-sclp_find_gds_subvector(void *start, void *end, u8 key)
+static inline struct gds_subvector *sclp_find_gds_subvector(void *start,
+							    void *end, u8 key)
 {
 	struct gds_subvector *sv;
+	int n;
 
-	for (sv = start; (void *) sv < end; sv = (void *) sv + sv->length)
+	sclp_gds_for_each(sv, n, start, end) {
 		if (sv->key == key)
 			return sv;
+	}
 	return NULL;
 }
 
-- 
2.53.0



