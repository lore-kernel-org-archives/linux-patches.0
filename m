Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384134;
	b=1zDI64L+/PI34a9/9ySh/h65gzoPgfLzDb/L8aCFkDUEM8dBvorA9kymYOJdAv9GwdvF
	 MSC4QPE+vUzbeQzn9voeW2LXGBP8KkndslMifOoyPGz0hbaLJuQwONO33AVZTvvqVnO/l
	 HbivnmhhuD79x5OWCnA+WWqTiVXeS57lVvsy/1n4bpbT3/wVdY9Tvddqjz48cPFqObW/j
	 Ort5ROGG80zb48SHZwLR4U7PycOEImUaQgIA2pxvz6cduKPwZpTmN1XgApI51eTuMYPdh
	 vFzHvANyBOMzEEkIZTNsECBGI8ANp7z8KplzztDDLLzQEfrkcuBYmT221ke44NV6gSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=POX00pZKf/SmKcq8P0awla457swTZR8oOT9e67P9TRg=;
	b=4dhyz2qNDL2AatkFE/4UJNjHagGdXnOtvn8Giz13ixyn3J3h/iV8ZzcfRkOt3AOzbuGq
	 hHYLWdnJJcxsu51b9v9gdNwh6xximqdDikXTdbp+xO/YHMZW40ehsDmCTKu4S+AWBomhN
	 r954/JrntMECYKiFjubPlYV17tY3JR0WqNWPDMKf9VwUe7Uy4rN16DrHSSvmBfYCgwRna
	 XCPgsHflPU2VWrg45pouogOmdmURz/9MDJwKAi0rOEhNmxc7srBbpqpL7qgSWJBMjdVuj
	 bxsOesTXPahHfULokgxDSz7U9TX/m2lG5cQs4B5SRynh628KXomV2BTTarvuCytiWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rL12qQUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA954606A322;
	Fri,  4 Dec 2026 11:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rL12qQUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FCD31F000CE;
	Fri,  4 Dec 2026 11:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384134;
	bh=POX00pZKf/SmKcq8P0awla457swTZR8oOT9e67P9TRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rL12qQUQMlTuess0K07nkxRR+MlUE48/DbiA2fmVMa3KhNlnN/m74iWPs4oTOyGf4
	 +MmdewAAMykvwoRP1GFF68v2NOqvHa/we2YdlCscqmGlSw8aY1rQHgPhesvLOaVk65
	 opMXZOHOy71RCJK85cq1UUoUicp0ywLbypmnCwyY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Biggers <ebiggers@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Calvin Buckley <calvin@cmpct.info>,
	Brad Spengler <brad.spengler@opensrcsec.com>,
	Sam James <sam@gentoo.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 512/555] crypto: nx - fix nx_crypto_ctx_exit argument
Date: Fri,  4 Dec 2026 19:09:15 +0900
Message-ID: <20261204100628.338467985@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Sam James <sam@gentoo.org>

commit 4e67f504ee9ded15e256b64f4fde150e917381d7 upstream.

nx_crypto_ctx_shash_exit calls nx_crypto_ctx_exit with crypto_shash_ctx(...)
but crypto_shash_ctx gives a nx_crypto_ctx *, not a crypto_tfm *.

Fix the type in nx_crypto_ctx_exit and drop the bogus crypto_tfm_ctx
call.

This fixes the following oops:

  BUG: Unable to handle kernel data access at 0xc0403effffffffc8
  Faulting instruction address: 0xc000000000396cb4
  Oops: Kernel access of bad area, sig: 11 [#15]
  Call Trace:
   nx_crypto_ctx_shash_exit+0x24/0x60
   crypto_shash_exit_tfm+0x28/0x40
   crypto_destroy_tfm+0x98/0x140
   crypto_exit_ahash_using_shash+0x20/0x40
   crypto_destroy_tfm+0x98/0x140
   hash_release+0x1c/0x30
   alg_sock_destruct+0x38/0x60
   __sk_destruct+0x48/0x2b0
   af_alg_release+0x58/0xb0
   __sock_release+0x68/0x150
   sock_close+0x20/0x40
   __fput+0x110/0x3a0
   sys_close+0x48/0xa0
   system_call_exception+0x140/0x2d0
   system_call_common+0xf4/0x258

.. which came from hardlink(1) opportunistically using AF_ALG.

The same problem exists with nx_crypto_ctx_skcipher_exit getting a context
it wasn't expecting, but apparently nobody hit that for years.

Cc: Eric Biggers <ebiggers@kernel.org>
Cc: stable@vger.kernel.org
Fixes: bfd9efddf990 ("crypto: nx - convert AES-ECB to skcipher API")
Fixes: 9420e628e7d8 ("crypto: nx - Use API partial block handling")
Acked-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Reported-by: Calvin Buckley <calvin@cmpct.info>
Tested-by: Calvin Buckley <calvin@cmpct.info>
Suggested-by: Brad Spengler <brad.spengler@opensrcsec.com>
Signed-off-by: Sam James <sam@gentoo.org>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
[ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/crypto/nx/nx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/nx/nx.c b/drivers/crypto/nx/nx.c
index 010e87d9da36b..e9186ff339451 100644
--- a/drivers/crypto/nx/nx.c
+++ b/drivers/crypto/nx/nx.c
@@ -756,7 +756,7 @@ void nx_crypto_ctx_exit(struct crypto_tfm *tfm)
 
 void nx_crypto_ctx_skcipher_exit(struct crypto_skcipher *tfm)
 {
-	nx_crypto_ctx_exit(crypto_skcipher_ctx(tfm));
+	nx_crypto_ctx_exit(crypto_skcipher_tfm(tfm));
 }
 
 void nx_crypto_ctx_aead_exit(struct crypto_aead *tfm)
-- 
2.53.0



