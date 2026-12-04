Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381747;
	b=XD50t6NvWSeWiDOmNA/3t/mMwoWZbITDhJeMkZqq8WzNsT55UpCGCVZ8n84La5/100NW
	 E9J6GxuzD++8AYL3R2xBM/w26DvtQedVMXd7V3LkF+a/9jRlnSSR33zIcIvZRUgOaDxfb
	 4R0kxSJpmy31ty8QYWpHp9Z2dsJzpsAMf+nyb4mw7EbYDBcpTZ3PcKih5UTkCZVm6maZ+
	 YjJK44+9QGaSubre1OMlct/OfC8sfTEE/zymxvqmtkvG3jh+dLAzkuM2MpBIXYL4QnSAq
	 Wh9EbI5OwhB3b7G4G7+2RXkvDA3v4IjRkgbrpH3dWM1f5SOEhMACHknUx/80n8ZhOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QuZE72cfzVZVyOplOlvUSzZTZlkdIL0w9g+EGCZHIBo=;
	b=n6Fcuf5QLxCI1dI7Cx/o/GPvRdRrvfBgem+S1Z9TDkLFO7UtwIrAsCa7aB6fqShKXzO5
	 Qmxw56GEA8d475AalSAc39yGPypnuORv9/v5s8V6hbpDAxXZLZAvYZUOja4A0X9c07p07
	 gTJUV1if9XMExOPbK+z+VkiaCjyf0eN+mVBn/HFBDbOmwNgM9Tm+v+QhvrMtRASLVFMWJ
	 Ac4FObEeCodXb1y0zF/X7x+1sYzXaWN51/xF0jJHE1sjoOxIRUI3tWaOjfn4Kp0HrBDQP
	 kknibKypbNbOczNuK0WBuNpJ+CEn0WgZsBzd1dgcERRkxwO9ZpodGAofzgxyyt+dv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G8mjTcFu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DBD606A681;
	Fri,  4 Dec 2026 10:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G8mjTcFu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667931F000CE;
	Fri,  4 Dec 2026 10:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381746;
	bh=QuZE72cfzVZVyOplOlvUSzZTZlkdIL0w9g+EGCZHIBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G8mjTcFu5Mo0HNpleS6PzKRX3Py0NSspexw3i4+Bkrry6O97ZpPaxQ/JtJDjs4Uk6
	 8W6pJBieYb4EAmGca2f1pKq2U90hdJIWx8uca2tObnFUezhfzZOklVW0pP004pdXJv
	 Jotu6KRDPpR7UmMNoRmA4DVGJvDVdDhj43fwTRoQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 157/703] s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
Date: Fri,  4 Dec 2026 19:00:56 +0900
Message-ID: <20261204100632.072104575@linuxfoundation.org>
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

[ Upstream commit f992716c4c767a89b6be32e24ee6e4e41ad99da4 ]

create_cs_keyring() returns cs_keyring with a reference held. On the
success path fill_cs_keyring() never drops it, leaking the reference.
The keyring is kept alive by its link to the session keyring.

Drop the reference after add_certificates_to_keyring() returns.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index a52bc4b5cbdb3..e80834adc29e7 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -716,6 +716,7 @@ static int fill_cs_keyring(void)
 	if (rc)
 		goto cleanup_cs_keyring;
 
+	key_put(cs_keyring);
 	goto out;
 
 cleanup_cs_keyring:
-- 
2.53.0



