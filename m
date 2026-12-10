Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916350;
	b=1LmQOs+cQ51pq1th1UGps6f+W8t2d89er9Ny/bs7BOvjqnmXOTNZOs4tqtb+2NCXRxsO
	 tJfNxfpuQY3MDUckVGAEAtpDK+I6YUR4HFWWXSbgykT593vq++JtbHzlkMPJdupIs3nfv
	 RfU/JlSGVIdmiNFwv2dDkD2Qgv7ZxOwNagQoZe+n4wA1bjqQnOczuvIeoaYruqk1V/PXj
	 S5Vb5VQTHlt7GoJL9X9bNCP9d6dcytUeKpKRNkxB5X+o5RgrW95FLHBECh3v2+HaOtwwp
	 mNPqLWGQ+ZIFsAY8rymwZLfdxyP8UQdB7fccYhUbKSOwP/sHFV1xpzjQHGTqWNfmiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U3GzRHYJb072dxm+ZQbG8KxmPqrP33F5rvS5j5DiFyU=;
	b=j3qxh5iKkgI78El58CbL9OOUafyMu2EG2BGqh45SBFx5rpQIsKmZUgDw8mPbc6Z0n9JK
	 tHVxNic+Q9Py8TC+eBbBZr1+VKtARWguWr+UisjWOAQzRfaxiWCEX5kGAuXinUa0I9Ofs
	 hP4NWfq98qR5qWOoDZ8bgx0wfIy7JALe40MTa6o4b88dKjeASUFFQGXJHOQE4gg+39377
	 BH5KJplJPUisxzFLEiwsZqzrn/Xa/OLNdDLjsRxLr/bwr28Xo4WLkMhNA+LFZHJvtFwhD
	 jtKa9U8zllpoafPx8IJmZrnEoYq07P4VJYByA+futPkjLJrHXs43WxcEeE08xi+Nlxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hickFYUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21058606A31A;
	Thu, 10 Dec 2026 15:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hickFYUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBDC61F0092B;
	Thu, 10 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916349;
	bh=U3GzRHYJb072dxm+ZQbG8KxmPqrP33F5rvS5j5DiFyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hickFYUVEEzc4t9q239+GIPRIadubvwmnmRWixs1Mp/7U6GCUhoNAhhft4Ci9Ba/s
	 bdThyKw9mIlX23X7b677WLrkiRrHb5aPm12zaLH9jwJiq5ClWKhglWHI9/t9xoY1DS
	 dcj/YNUdI3VB/QD7MU5URun+iLpIlJMRAaieFJZc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 344/502] s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:38:12 +0100
Message-ID: <20261210134032.290651344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit a1e3a45cac3d847e8ae81cc7e9db1b7b2c547a0e ]

If a key is invalidated, the key garbage collector may remove its link
from the keyring at any time. If that happens the subsequent key_unlink()
fails.

invalidate_keyring_keys() would then incorrectly return an error, which
would lead to unregistering the cert_store key type.

Unlink the key first and invalidate it afterwards to avoid this race.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 175e38733ca48..8d9fa1e5babc5 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -364,10 +364,10 @@ static int invalidate_keyring_keys(struct key *keyring)
 			continue;
 		pr_dbf_msg("Invalidating key %08x", current_key->serial);
 
-		key_invalidate(current_key);
 		rc = key_unlink(keyring, current_key);
 		if (rc)
 			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
+		key_invalidate(current_key);
 		key_put(current_key);
 		if (rc)
 			break;
-- 
2.53.0



