Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388176;
	b=VTzXiLFjQk4i2PHRYuhyKifC/MRs0Fgu3/OfzJg/vk1tieiBxytyQnZew162BMc6gzKt
	 7Z+taOYWY7foNpFed4OEHHeMTnMWM8e1JVSfHGU0X6BoybBp6f2z0hkEBNbeaUQHyy9aS
	 DwGET3WGR8wQZQZsthPj7Pei9Tsw4dAaga4+gvqagUE57NFENP7L2SngMfm6Lwols140W
	 t1do1+xDvTR5XzZ791ZhUlfsm5vbvjFHT1haJFvD9pUy8D81PmMBLpn5JlaW+BF4cW0Y7
	 JtQp2DOY4WW/vB00RSmhlPrDApas5U0qbxyDYQyi460nS6O+K8lvr6hhf6eCLKEQ8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lMfOjIkuMZjtBBYxrloeDFltpkYFCT3PqTd5HpgvVQo=;
	b=K3R36QsjrliH+jLGMhtB9XW00QNRLldReR5WCJz5rresZF833oIjMMV7+pG4rdqxTJR2
	 3iX6bhj8NuqzmAoP0q8IrvCssZjcCUiVGiBM3gU6oh4THo91i+XG5G7YZ5P9ECRsZr/bN
	 Xh7QcQWthZHkNQrDzIxWlyePGWg4lpafEf+GwJGyfl8Yp0kL3UGSQzMvudnPhrhZszdjd
	 LP2vXCR7TaICS9MgQia7r/hs+ynoppKdMYIp3dzMeQTs8dbzwy/jHp7OESwFscaDfmWmC
	 AMyaiqN1gaMo85mlWgGmTHbcUFK/uhFSGkgJVM463qVjXG3e2uo85McdrSPBvWji7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M9jlrM1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF227606A32C;
	Fri,  4 Dec 2026 12:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M9jlrM1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6027D1F000C2;
	Fri,  4 Dec 2026 12:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388175;
	bh=lMfOjIkuMZjtBBYxrloeDFltpkYFCT3PqTd5HpgvVQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M9jlrM1P/AlhnjZ7JlsBIxfoLLH+uFZ4hfTsO9wUxQj2W0kg25xq6IJUR002ibX7X
	 s5F5RFiiLTm0onqnBlG0yiY3Fhn6e1QupSR8QJLCIx/9QNndcJO4Clw5fVFKeM09Zv
	 ZcjiWHHBNuvnkOLUCRhILDpMcAwb6ndMkZqEmCtg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: [PATCH 6.1 0513/1059] crypto: essiv - fix use-after-free in AEAD path
Date: Fri,  4 Dec 2026 19:00:44 +0900
Message-ID: <20261204100657.531567489@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

commit e9ce64dce975a14700e835003847415e29918474 upstream.

The request that ESSIV submits to its wrapped AEAD transform may
finish before crypto_aead_encrypt() or crypto_aead_decrypt() returns.
In case this happens, essiv_aead_done() calls aead_request_complete()
on the original ESSIV request, which can end up freeing the request
before essiv_aead_crypt() resumes, creating a UAF:

  BUG: KASAN: slab-use-after-free in essiv_aead_crypt+0x8e6/0x950
  Read of size 8 at addr ffff888102af1360 by task init/66

Check the return status before dereferencing rctx after submitting that
request. If the operation did not return -EINPROGRESS or -EBUSY, then
the request cannot have been freed yet.

Fixes: be1eb7f78aa8 ("crypto: essiv - create wrapper template for ESSIV generation")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 crypto/essiv.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/crypto/essiv.c
+++ b/crypto/essiv.c
@@ -250,7 +250,7 @@ static int essiv_aead_crypt(struct aead_
 	err = enc ? crypto_aead_encrypt(subreq) :
 		    crypto_aead_decrypt(subreq);
 
-	if (rctx->assoc && err != -EINPROGRESS && err != -EBUSY)
+	if (err != -EINPROGRESS && err != -EBUSY)
 		kfree(rctx->assoc);
 	return err;
 }


