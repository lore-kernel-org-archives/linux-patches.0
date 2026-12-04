Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380071;
	b=2iLrpRedzu6XJEdoEWVT2skvlDSMqnBqk0hkFDqETiQNQ2ItowohZVXOiCgUUYI1KQE9
	 hC8Ap0CUan2E0RxjQv6xIyZUyNbIhJhHkjCoUL7I34WD2PzSYONNIOMDTryXsvaFnMSxE
	 ClF/X2xbOihRXpFy4ufMiryXQZIRoEty1Les3OCPjF8D3Yiww2VNO5xuVcOipo3DPJe4u
	 rOeQP3p7VAe+5G1KTWHK+xaVw1UqQFGQAb/Saj+wgmdSELuF7Hcsy0WIMShOMwQN72RSX
	 8eQPyWELAEJFNd/CNTplhbfLwUTVS4d3Ua4rdgmrLtJvhX/wCy82YX+PI0REvuvbGBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gFjE5tj3lDql+2k4kaw7tLt+KBQ8krA1sceeKGf29vM=;
	b=136evZPkGuPbCogist4GWJIjSPXveimIe8nzfykgTA32ghFXCdaTK04e/cit+GsLKJjn
	 PJoa1LjXV+6dtRPACBdAr5XxtxtiHQbhA7wdjqp3Pi92X9k9WLNa0m1ZiPWgp2qKkBo/V
	 45N0/LURNr2W3aX75lvJUHef+K6AYLv2UMsNLQdVXgg+gaf3xbLFoGBtbVVzUDFl/3kwd
	 9vfnpapBegRd/BSxvcWdltT0GnyS5/tNQ3IzCBJHqLkNXrzJQRSDfmD5f6MGXqAah89EG
	 ME/oTY7LRvb2J7sltkUn2j93o9hhwTFbfOMNwBohGlILTUxj4vIqHGaCUgS80i6wiFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C3MPK5VH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA329606A322;
	Fri,  4 Dec 2026 10:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C3MPK5VH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3D81F00897;
	Fri,  4 Dec 2026 10:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380071;
	bh=gFjE5tj3lDql+2k4kaw7tLt+KBQ8krA1sceeKGf29vM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C3MPK5VHRUhOyEQpJ7YTHUNRss4Eq6SAff2CoDkO0E7mAgydlL95aiUyWjpSG+++p
	 Bo9wfwnFWQhkVfJKh//DPnzljWPgrD8AhEm2NMYYXKXbE7LN6acrde9fLJRN5trm9p
	 SjEKp8Yl9PNuVyQEJqCb6wdYNBgg9b0cytUa6qxQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 114/742] s390/cert_store: Validate hash length in check_certificate_valid()
Date: Fri,  4 Dec 2026 18:59:38 +0900
Message-ID: <20261204100638.162649798@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 1014f62b82a0a..56a16b71a8d7d 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -261,13 +261,11 @@ static int diag320(unsigned long subcode, void *addr)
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
@@ -293,6 +291,10 @@ static int check_certificate_valid(const struct vce *vce)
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



