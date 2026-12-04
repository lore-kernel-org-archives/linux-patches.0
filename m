Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385398;
	b=cY/So6Xms/X4xLv9Hpvy7M/N9eCJ+OOjR48diSev8oY7QiCaaav5I4HJi2mRAqTdrfOp
	 k1XL3maQEFSmxrP/69WZDOSsHPt3SOny9nVI6D41ZONVyLgCLnX7gc/iydW1ZgqA45C+V
	 BkwQo/NbVm15YDJgInIH2B6bz5jKWz9JEN5+zu0QdVpLtgFUZ9x1n0M6CRUNsXhMkJ42f
	 X6Y+QxJMXSeftrUm5PUiSvlEQUFh0rljgLKWezb2CDWXvryLLzhKI8zm3TWNoodKGxdmF
	 gVRryqdumtYWnTSYSgjhmcEqzAwzAh73EyyPys/AU2R422U+BiA9Cycu0ZZN8BF+v6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qfSMXtHA35W6KXrprULgKiB/z7ui92q3Tbu2Z6XL6Qc=;
	b=wmSaH7saO6HexXrj7L63QuFHz2EGXpSxdPWDyVdVA8r77qa7Ywf0DKw4dTWbOw9gcaC7
	 z71nUvbwer/sLWBt6eKr5dxzuqUBux9L+Kmfl2bBVa3JAfwASPbdrmMmqqU8qSNfUgY2C
	 3y3B/dEMrglia1YvW21R35fZLqZUF0lLocFnhxmKlGKwKW6iNJ8+GsNZZfGpx7Ep8bgJa
	 pF1roYqYcGXoDpzuvr9cmRhb203TqBZNXO6ZX4DU5uVof9gRJuhLk+7/O7t2UtOuRTIAy
	 2fBACLMefL2kps4VjQ7f4SD2tFgy1h/reX1oTa+FV2QDh22Dh99LaC3YMYwpfUdjh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q4NN4HUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B2C606A322;
	Fri,  4 Dec 2026 11:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q4NN4HUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527841F000CE;
	Fri,  4 Dec 2026 11:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385397;
	bh=qfSMXtHA35W6KXrprULgKiB/z7ui92q3Tbu2Z6XL6Qc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4NN4HUuk9VBUE+9nE+bopWHDhgPKRzQhZ84YS1cPK3DfH7kE+Dj0Y6tYzkhL6kBo
	 uDi3l5pNuq7X9Elb9vgf9z3zCVtaPMrYORs7mh7zNFt+jCmnqIwGGazlQbOUraNpEE
	 HdrOJU9BArLaft7VttHDmUZkMk0TFBXuOfJMm9GE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: [PATCH 6.6 0538/1167] crypto: essiv - fix use-after-free in AEAD path
Date: Fri,  4 Dec 2026 18:59:25 +0900
Message-ID: <20261204100716.068590400@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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


