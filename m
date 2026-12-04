Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386233;
	b=X79Gr7/QoaC8wD694I2mBpV8MorZdMbWZMaNsbnx/XTHXlwgxtt3HwLTiMYbwQ+1Nwat
	 6Oh224JVD0WOAjBmhIlKu7FrX/cjyEB9jQD8LxLxlfNlVGxaatlOb3u61ChyZCcqbRye8
	 54RGsLRPqToqIvK0YAFFzUIoJg/Ye6l9Mb5vP8uojvf2yqTdJ7AtWe4cE07//6ZlpEJkz
	 ZlSJp37dZims/IcwmElKJbc4p1iwPAQrGCHqTqJYK1xDn/3qVM0074W5DhN9hWNNBcoi8
	 MqWBd9eKZd+cxR5HlDIZRf/k7XXQgMqnz29KYDzIqf2K/Cl4RSEKvSwVIlliVRtMYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2AM+yTRTs4YNgypCbKKDvnZ30r7n6I9sCQv5nmm1Vzg=;
	b=Qa3W09qMYQaU0Kt/3Txit2vLqtxHO2ZyD19oO8/f1d0kuGR0JYNTFqoH010/YOqnXAi4
	 /P30zbT7VOm/D+clrvJ8dvP10x5eQIFOJ63qPl0WYUbZNyXd2qD/mv8N4cBXUbbld7II8
	 9QwvJjUHpJoc+g7Cv7BJVuYvIwpj7683LGX9rAIYk2Aq+WNtGHb64n8a4dR08iwreAUBd
	 kMzqPkEi7NmrEJZwJJp0BkI2BDvzQiIfqsxTDBtK2nBBSLgU4HigxHQzBvhlzMG0nXS6K
	 OSj+uu2q3LrR9F/7WdVk4SFGx55xY3oJz3DGwr/RGPQxG+q6qw004W+is949tSk6ssA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BgjbqbBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF01606A336;
	Fri,  4 Dec 2026 12:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BgjbqbBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E781F00A10;
	Fri,  4 Dec 2026 12:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386233;
	bh=2AM+yTRTs4YNgypCbKKDvnZ30r7n6I9sCQv5nmm1Vzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BgjbqbBh212EAZivUtX2Zw7o5iuumjS3/Ay9pcTGjo9o5pJN2oqgrfbaahjOZOiUf
	 B5hlQn3Llw+gxrplJvwFs0PYJzmbTfiny6XizG6dJzZ8rtjxDGDAALg3KqS7vB+zCp
	 dBZ6+SfmSrC66f6aUsP+lDQQPrr4AVS7POE37hZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0879/1167] s390/cert_store: Validate hash length in check_certificate_valid()
Date: Fri,  4 Dec 2026 19:05:06 +0900
Message-ID: <20261204100725.061690990@linuxfoundation.org>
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
index 67867f3d88fca..44e7900193ed4 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -259,13 +259,11 @@ static int diag320(unsigned long subcode, void *addr)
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
@@ -291,6 +289,10 @@ static int check_certificate_valid(const struct vce *vce)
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



