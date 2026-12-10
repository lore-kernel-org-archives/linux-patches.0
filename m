Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914884;
	b=2KkgSzrFxx30G/5GPvBGe/HDyC0e7mqbYNwvoBTyLNUSdDvvi+/aYlWEB8LzyS6tcBAi
	 hfReBRHb2x1w3iuKNyBD9J0oC9djap+OD764RlI2SrkFHzOFrIrienunLD6EwcpuBVkf2
	 wHDOrSu+M2JasxiMVnLY7zzBucqJu2vITRSgvY4I9Mlmfh1/u4e5OgMsmZ5KwuzF/SNPw
	 hHXBwZ/GcgyPD083LYYbNeVgsqrf5crbMe8jwT16Mk9yY55r4z73Bf8hTMJ5VWnRY59y7
	 Dgz3ZD4EAejpIrhT+MPRO2R0TftP8tqnTaQbiM+u2acPK+7IoLRJ6M275lc1uF9B6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QR0chaadC+HIA52nLZwa7RVnFJ4uFpzlkT3hoy5KFEY=;
	b=m+fu4Pt36ON3eq883jaD77zuEVPE7TyLcvVy58/WrG5A4TWS6u9ADPxTa5/VU35/xnBY
	 ddPITrPCLdt9Xb8tp0WrASnV5jO5UGU/0MF0t91VaFL/FtA+/huBqEgrnvCWNnl9wc4v1
	 SMpcArSrqf8xfI95NhqPr/73oL8Ykt9MAqgj+nHLnYXYuLp55XR/t4hHsJSCXarkchZkk
	 UVhlmdycv5VdYhkNfNvCBEPFHPMVPLkAiOQ7XY5hI61fAsotNm8EbYehEIfdVo17gFxT3
	 IT49fVuRAWK9Uc3oMlY+76icNQM3FecPJku+Dg3H2ZIFhA6YJgBuxbPuxUiErwCrQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tRmgNYTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895EB60A2610;
	Thu, 10 Dec 2026 15:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tRmgNYTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9913E1F00A12;
	Thu, 10 Dec 2026 15:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914884;
	bh=QR0chaadC+HIA52nLZwa7RVnFJ4uFpzlkT3hoy5KFEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tRmgNYTDN2BwsA7xKoxKJFKQehBSs6lGI5fVB+zC+9cZRBExZl/osjhFFIeXnqBby
	 WLV4cbPVzeFTNoABK5WXzgU0MV/57w48o6YSUlXmRr0rzpyaqAGBB2KSt5sf3dpsDZ
	 BEV2OznjQswcdZGPrADRSE/Sfa81hYGkyU5YrThs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 425/592] s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:38:16 +0100
Message-ID: <20261210134043.042919938@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 27a3cec32d4f9..4443683166396 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -365,10 +365,10 @@ static int invalidate_keyring_keys(struct key *keyring)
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



