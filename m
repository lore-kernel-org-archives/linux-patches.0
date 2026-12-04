Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381764;
	b=0TcyAmrC9mhdzUZev9sTcX1NlC/W0grioNkK2p9aDPTnoWe95GWMbwchetOoRY2SgHW5
	 UWTLU9vSkbJffd0XGXBjP/l7bedtG4jgkE72jebcunPvnfp92fpvFfbTg/GXGjA3jICHY
	 aTVTRGSBxfZb7zHjZuJlcd4ZMNTYRSpaSvsNUFyK7hWJI9fZGBiaw+xjfEH0u+O/ngoNH
	 Zmszmo+vS+v6luobVJWjuA5MbUYAk3wFXKZTwVywI12/CA0wBjRIuZ0XUcIBOM/IVCq/5
	 c1bOdqKjAZfBGua2rYpoutvymTMd0V+yS7N3uuYzmo3FncHedgr9moUl71hxvDbWa8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7MOC1GWNDLrxV60T/+pSo4O2rWgiAKzl+MMQ9Su+Wtw=;
	b=T8t63CXbDSFVxUKccUvUJ1oo9GfX3bhyn/Yhx/XFrehxR+PHUF4O4oujB0unbv0C+j93
	 OjxKN6vZ3uzXPLZ+TOO9/WLsVP2/aR/x9HxufchGChC7ZKPCzrn3F0KKfiv9VCV5E9NNs
	 OH+dSaWB6vXTOVHixl9nbDN4YCHoOGFf0/cu0UqArKodYiWKtUOUg2I9ehQncxHNELoVr
	 PO644p4deQoeXhz7Iwp67bMYy21CQ9xMJQPEMndFqoj/1v0F4IVabas6i4mQFJOJUbtsV
	 6r6HZAcy8NU7xWb3O1DwhZQdeaBO3+LgZDScdEXnmEXsN6AMLVpjdSAIYsXnvmCvwCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PAqCN3eS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690FF606A681;
	Fri,  4 Dec 2026 10:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PAqCN3eS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30721F00A08;
	Fri,  4 Dec 2026 10:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381764;
	bh=7MOC1GWNDLrxV60T/+pSo4O2rWgiAKzl+MMQ9Su+Wtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PAqCN3eS+DYmoNfWJr8Dz6gcqfGZ2HwJUnx9M3meJvssOA1DAeVulk7vemg4ewNM3
	 rTDwn+DAm5edINdZJFlw1z06Cqr0lWpegNFRcOJapKFsu6rhbKh7iOlcc7Kwwh+dMt
	 qRWPVBKfUEsWe8TTuLGR0r5t1mL7HnFEL6TLZdZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 163/703] s390/cert_store: Validate hash length in check_certificate_valid()
Date: Fri,  4 Dec 2026 19:01:02 +0900
Message-ID: <20261204100632.224348204@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 8b4e340f7742c8c3b12353e882ad5d4d25c7acc9 ]

Validate that vc_hash_length is SHA256_DIGEST_SIZE before checking the
hash and use sizeof(hash) in memcmp(). This avoids an out-of-bounds
read if vc_hash_length is incorrect.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 8941ca3ad4841..56b21b4689c4d 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -260,13 +260,11 @@ static int diag320(unsigned long subcode, void *addr)
 static int check_certificate_hash(const struct vce *vce)
 {
 	u8 hash[SHA256_DIGEST_SIZE];
-	u16 vc_hash_length;
 	u8 *vce_hash;
 
 	vce_hash = (u8 *)vce + vce->vce_hdr.vc_hash_offset;
-	vc_hash_length = vce->vce_hdr.vc_hash_length;
 	sha256((u8 *)vce + vce->vce_hdr.vc_offset, vce->vce_hdr.vc_length, hash);
-	if (memcmp(vce_hash, hash, vc_hash_length) == 0)
+	if (memcmp(vce_hash, hash, sizeof(hash)) == 0)
 		return 0;
 
 	pr_dbf_msg("SHA256 hash of received certificate does not match");
@@ -292,6 +290,10 @@ static int check_certificate_valid(const struct vce *vce)
 		pr_dbf_msg("Hash type is not supported");
 		return -EINVAL;
 	}
+	if (vce->vce_hdr.vc_hash_length != SHA256_DIGEST_SIZE) {
+		pr_dbf_msg("Hash length is not supported");
+		return -EINVAL;
+	}
 
 	return check_certificate_hash(vce);
 }
-- 
2.53.0



