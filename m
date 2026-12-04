Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384840;
	b=p+1h9Jr3AmZCU8gM/Qj9pwBaV1BMPr+MxUlD59NLS0dYtij2APs8Z9p6m2D2SjBMCsJz
	 nTPHAnkPfxqs9nJ9gmnUTgDmXW4FAiu1ZNHb0CnrSYQGFpZOOX6cXc1OcLOmuJTBvL9my
	 jAW9syzj7FAYV1huE1EuJM8+y71Fmt1EPSGYonyZIH7CZcOS0b6KgASXtTkOIvC3RdQrS
	 DpFqXCsiYi+iTQML3TVCQM3UZr+ah9zGw0SRgm/3uyb88B+GzcENq1DlE5uUH7a6BoIs5
	 7OJHXCyvIT9Au6iQ1+Ed4SIuOpn7whxWtCkbuA9LEF2iOw/FPZIwqADpYhVkOrZs/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rin1W48GdbhhYLmcVyFqL3ybVa+to/wl+0tHY2l6RNs=;
	b=4kNXR4/02pnBw3if22rUMHVOwyuJCkZIZ+DSayqe9thhK+aKtlbuZ/njqHIYG+BsFC4x
	 Tvqb8zlTMtUsuxGs5liI2O3mzh7TWYf8VxZ/sV1Vn3P+PcyH7jDWKW4FtKr5sAPVYo46F
	 BzXvucidGgQBnAFNUN8feeNAnhc9ihdnglYMn3VtkO3OOw8gN/ZZzu0W7uXXPAgNIA6hR
	 Oz+bLGATLCVuIOufhyeV8r7qFLuiHOOQjba6tVdee7CEhtyIZwy/b73ssh5059BtXQDsN
	 hVmUijZWH/gu7dmFrLMiN5egRSArLWoNgBhVKJEoauQx2WimHBJle2OE1P3aP7rwanw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T3SqobbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615A8606A32C;
	Fri,  4 Dec 2026 11:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T3SqobbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCCF71F000C2;
	Fri,  4 Dec 2026 11:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384840;
	bh=rin1W48GdbhhYLmcVyFqL3ybVa+to/wl+0tHY2l6RNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T3SqobbOX5QnQi4yZvDLd8vIf7dTSEw9barkQfg7svWyKdBcHusXLRPMT644y1rpK
	 bCvaidwUk1fZ8NoeVyw+ZmJoxP6IqismGqMY6yhtPKW581aJlT8AiMPq3HFrXcqlvk
	 bTHUvzAZNRJPUybMfDAj8FPWKOb0SCMKlWQJ6+Ws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linmao Li <lilinmao@kylinos.cn>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0315/1167] crypto: mxs-dcp - handle zero-length skcipher requests
Date: Fri,  4 Dec 2026 18:55:42 +0900
Message-ID: <20261204100710.220775517@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Linmao Li <lilinmao@kylinos.cn>

[ Upstream commit ac1d6a65a1e1f069f119df42c6b57dbdff5f6be8 ]

Zero-length skcipher requests are valid no-ops, but MXS-DCP queues them.
When such a request reaches the worker, last_out_len remains zero. The
CBC completion path then subtracts AES_BLOCK_SIZE from this unsigned
value when updating the IV, causing the offset to underflow. On
decryption, the resulting source address precedes aes_in_buf.

Return success before enqueueing zero-length requests. This avoids the
invalid source access and leaves the IV unchanged for a no-op.

Fixes: fadd7a6e616b ("crypto: mxs-dcp - Fix AES issues")
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
[ sashal: Context-only adjustment: the early !req->cryptlen return was added above the key-size check, which here lacks the key_referenced condition, and the added lines match upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/crypto/mxs-dcp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 5994a10cec003..43e6f11273056 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -453,6 +453,9 @@ static int mxs_dcp_aes_enqueue(struct skcipher_request *req, int enc, int ecb)
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
 	int ret;
 
+	if (!req->cryptlen)
+		return 0;
+
 	if (unlikely(actx->key_len != AES_KEYSIZE_128))
 		return mxs_dcp_block_fallback(req, enc);
 
-- 
2.53.0



