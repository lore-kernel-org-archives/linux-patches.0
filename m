Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386241;
	b=wUzuxi7nIL3uk/xmheRpysqS44U6+Wwc324xOjg0rTTWxkXgaOgYS2tYyNtDJSgC+F8k
	 W9kVklLu6ZFIn0RzkFwpByjGL2CIQIDDjKPQkW3i6ym3YMQSDP2AkaUB3C3MdFKD/Xpht
	 Fw7Kn+slnQ74r/ftmVn4LNdpaBCA0fBWC3eis/NzdxfRdYbWWekLNaOO1xzuJmCxbKsWa
	 or3mUlcfEsIqWZc3vqw8OKXC3fpGlSt7KnNhNOqXx9OnenckzZnurU6DtmFjjcfBYLRgC
	 RpH4FqbJZeBtMXDSynZwMKap/O8fdAoW0STMrKHIzHwRScxGyI8KsKDRSudAimDbYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C6j2qopxfdeE/56bR5hkTEtZiIDEvbEmeg3djuGtETI=;
	b=zvSdy0Z6a00taB6laGwlAvtrVbFyBOn7vX2eSvUW/xfuGyFm+lcJMr2AmvqQYuXodI0z
	 FIg6ELDUp6RYgqURvENBc3UpcPD+K4tqJw3QGfZnGUvXr/MlsEubvExQu20FUdfd37vtm
	 mgyHuhiGN9fql5fw8OrrS33FikGhzK1abgK31kH6ubame7/GLqwlV01w99Tn33LP8UXNw
	 yaK16+vHEwdSoQvi5nv+t704XU0Et1dX2qRQwr5xnH4pOEQ26JVLUB9ySx3zsu9YygZ9p
	 b0iGivgxIrV15cGWzOK57NiA3XOSO3nlPFz/i5dh3cjolXaglRLSU6UE5TyB1USDwNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q4O29C7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDEC606A322;
	Fri,  4 Dec 2026 12:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q4O29C7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DABFD1F000C2;
	Fri,  4 Dec 2026 12:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386241;
	bh=C6j2qopxfdeE/56bR5hkTEtZiIDEvbEmeg3djuGtETI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4O29C7EeA0JGhjsfy+j8v2PmthAy+NgmB/e/IPcXexV/ldum2s3/lB0IgMVyQlLl
	 W0FOxI3AnIwzonFp3QNuDzehamg8AOz8DwXqmkL6VAan1HVx+zhyjZjx1xN5cv7q78
	 qGQ+oHUB0jTFaeJAC8sTUK4/+URQuY1WKlJ8T9TQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0882/1167] s390/cert_store: Initialize ism array in query_diag320_subcodes()
Date: Fri,  4 Dec 2026 19:05:09 +0900
Message-ID: <20261204100725.143693308@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 2c1f57bce05244165f406e45982bbcd036071d3b ]

The Installed Subcode Block returned by DIAG 320 subcode 0 may be smaller
than the ism array. Initialize it to avoid copying uninitialized data to
the debug area.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 0402803aeefd2..f556dc3c74ea5 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -662,7 +662,7 @@ static int add_certificates_to_keyring(struct vcssb *vcssb, struct key *keyring)
  */
 static int query_diag320_subcodes(void)
 {
-	unsigned long ism[ISM_LEN_DWORDS];
+	unsigned long ism[ISM_LEN_DWORDS] = {};
 	int rc;
 
 	rc = diag320(0, ism);
-- 
2.53.0



