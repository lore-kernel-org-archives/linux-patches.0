Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435689;
	b=jat9ssEi9tpL6W4rmHvzBIvaU5k8QYvC2PECzMbQLu+KpRhVirkmCERbzmdJ2Iost4Ev
	 Rl4ia6irxHvIA6wzcHR+3OvwqGS64YEbqgbsiVc9MzIcN+et8zFJ1SXoCMGX+PCojHxm1
	 /EaCOi2pdYTDvCjZcaAkkwA1GFzwAOPbz76UHxSTxMh/t3KSG1RM6q19TUo58ghecPJjA
	 rq4WG3eS2g66GsXMT59vOMLAr9u7P/dNcywYL8WLjAEDX/ePCWNdJ+t2FJIt+WQJFSA3B
	 JxoAF4G2gXh7ZXvw2uJv+voxAxjsCIOGTyb4FSt1sREoOtOGYRVjTLfUNM5LCsmSGNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EB7/A186Bmdme5vUYHM7qpyPyjTJDd2SgjC21MnJq2E=;
	b=2BS0A8zot5oYRoOZA2eTY3uK3vqGkSu3KEbtVdOoYfqKO40EqoA7SsJeMwPJnv2yN7ar
	 A97qW91ORWxEuKbbBjwy6I1U5vgbxJn/UqohqASPG2h3t4Em5I0uutGT6vtCmVrIGhNCQ
	 CFYzNlBM087fRYzqApVwIReb5kEBmnb7a4LUPUy+5TsVobxOyzmJl+tB4+4DeOGddohz1
	 ZI3SGAc3JwapcJ099ToKWjNbKMHLXWv6/nRRBF6l95a7TYPzLTgrju9A3tPuH+NIM1Wri
	 rj+ckl070soh4RV8O4z+jwYRoKPzctmlyCjZdgMs5tonNJaSg849c4tqNJOW2+kW4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+p92Mdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AE3606A31D;
	Wed, 16 Dec 2026 15:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+p92Mdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298871F00936;
	Wed, 16 Dec 2026 15:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435689;
	bh=EB7/A186Bmdme5vUYHM7qpyPyjTJDd2SgjC21MnJq2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A+p92MdmAbhRHd/7vcEM71MEaNm3ObccPB5/wvqgkxiTBOyujmGWSeC19aPMvev9K
	 e1Ga5oODaWiuBiwIpsLn4kBFGkgoK3BCKvCCHnBnypj+g6mWUyGNOERJSMsCMVlSEw
	 oPzWHMKQIsfERUJG65iS+XCIH6yb0YXx9ValPELU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 7.3 0790/1124] crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
Date: Wed, 16 Dec 2026 15:48:51 +0100
Message-ID: <20261216145402.608601000@linuxfoundation.org>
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

From: Eric Biggers <ebiggers@kernel.org>

commit 92006eac8202bad8a1df6f6c81a3fe504e069cc9 upstream.

The linear fast paths in crypto_aes_cbc_cts_{en,de}crypt() and
crypto_aes_xts_{en,de}crypt() write directly to sg_virt(req->dst)
without going through scatterwalk_done_dst(), so they fail to flush the
dcache on architectures where ARCH_IMPLEMENTS_FLUSH_DCACHE_PAGE is true.

Add a small __always_inline helper sg_flush_dcache() and call it from
those fast paths.  When !ARCH_IMPLEMENTS_FLUSH_DCACHE_PAGE, the helper
compiles out completely.

Fixes: 20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")
Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")
Cc: stable@vger.kernel.org
Acked-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Antonio Quartulli <antonio@mandelbit.com>
Link: https://patch.msgid.link/20261129200245.146503-2-ebiggers@kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 crypto/aes.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/crypto/aes.c b/crypto/aes.c
index 9508a975d8ea..367bd4f58118 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -240,6 +240,19 @@ skcipher_request_is_linear_lowmem(const struct skcipher_request *req)
 	       req->src->length >= req->cryptlen;
 }
 
+/*
+ * Flush the dcache for a linear region [off, off + len) within a single
+ * scatterlist element @sg.  This must be called after writing directly to
+ * sg_virt(sg) without going through scatterwalk_done_dst().
+ */
+static __always_inline void sg_flush_dcache(struct scatterlist *sg,
+					    unsigned int off, unsigned int len)
+{
+	if (ARCH_IMPLEMENTS_FLUSH_DCACHE_PAGE)
+		__scatterwalk_flush_dcache_pages(sg_page(sg), sg->offset + off,
+						 len);
+}
+
 /*
  * Call crypt_func() (a function that operates on simple virtual addresses) zero
  * or more times to en/decrypt 'cryptlen' bytes of data from the source
@@ -462,6 +475,7 @@ crypto_aes_cbc_cts_encrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_cbc_cts_encrypt(sg_virt(req->dst), sg_virt(req->src),
 				    req->cryptlen, req->iv, key);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_cbc_cts_crypt_nonlinear(req, /* enc= */ true);
@@ -479,6 +493,7 @@ crypto_aes_cbc_cts_decrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_cbc_cts_decrypt(sg_virt(req->dst), sg_virt(req->src),
 				    req->cryptlen, req->iv, key);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_cbc_cts_crypt_nonlinear(req, /* enc= */ false);
@@ -584,6 +599,7 @@ static __maybe_unused int crypto_aes_xts_encrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
 				req->cryptlen, req->iv, key, /* cont= */ false);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_xts_crypt_nonlinear(req, /* enc= */ true);
@@ -600,6 +616,7 @@ static __maybe_unused int crypto_aes_xts_decrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
 				req->cryptlen, req->iv, key, /* cont= */ false);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_xts_crypt_nonlinear(req, /* enc= */ false);
-- 
2.56.1



