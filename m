Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386211;
	b=Qu8Ea66fYcvOh8BukcWAmNC+3dBiWKEfazl+I/+rgguuURE6FlANGtfxYf2EkoA7SozV
	 lB7Nh3CiT4263DIR4Gunadrr5AX8gwGQLy6UkivG+h/mZ+WQHq3rFiXwDNv7OQPAvcXJv
	 Nb6SYSNOG4aGUHdWA0DTndcUcO3b+mEBTC2c4KhjTjrVXHRHt28PzNROMwythshUihdGf
	 zfvS6kp9t/AaMJ7GeFoWzJGZYwMwTBYv/ZGKOvUimRW3WQDUyvF7H7Ggj+feZ/KBlIFuD
	 w5A8FIVt2KO5tTiVKkqjRFWs5+8fDwxE5SN2hvxfpd29QY4YgWy8e7JUmm4s0DC8ZwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sMM97VQvinuEhMIsTPvMpx50CgeSHk4r8pUusF/DNg=;
	b=OH2SHllklEJVA3QuKm5lcfKGOYed2vbOSLOGR/fb41PZ2ldbw5llbmNMTVuWn9MsH7EP
	 RS86Qi/p3BwjqaV/0dEC4FAbJvhN4By4Xw9wJiL+CyQDyHXVq2wa3SZ9EWm7/apJsBpN0
	 xtborpQIiy9QdjYQ+BZinob/SbjvS8Nz+Yo4MDXhTHTeFxcNjeEXmNA1BYs6eJS41/U1U
	 +crd182kfdeAb4LbHuok7cKsrvricLyfqvvdsijxkRl8Gz6mAvh/xzgQkKUy/tGIAS62N
	 CGiqqaT3C35+qhAypg6rHbNsQSC7bTdd2SIy0AfftmAfMnSB4a8c9arHjjLfmZfmPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H78WW3e2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEE2606A32C;
	Fri,  4 Dec 2026 12:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H78WW3e2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A73C1F00897;
	Fri,  4 Dec 2026 12:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386210;
	bh=5sMM97VQvinuEhMIsTPvMpx50CgeSHk4r8pUusF/DNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H78WW3e22YKbx3mJrd+YVhnKpNDaEJxvxvJHMftyXSFrO4Bg62BiN92QM1XGm7iRC
	 XW4w5JTZNo7t3kKQPdcGogFEiKdZXlaaHHpttI44vlcNL3sT7GCorGGajGc6Td16BZ
	 kkowlL4fe0o/Hg9NmMALeFcIbvjIy5DZ8QZ4iYuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0872/1167] s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
Date: Fri,  4 Dec 2026 19:04:59 +0900
Message-ID: <20261204100724.862092930@linuxfoundation.org>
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

[ Upstream commit 2a102f513a68ef6771e1cf107c7f98985686ad71 ]

keyring->sem is released after writing the key serial numbers into
key_array. Keys corresponding to those serial numbers may have been
removed before key_lookup() is called.

Therefore check the return code of key_lookup() before dereferencing it.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 554447768bddc..096ba3706893e 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -331,8 +331,11 @@ static int invalidate_keyring_keys(struct key *keyring)
 		goto out;
 	}
 
+	rc = 0;
 	for (key_index = 0; key_index < num_keys; key_index++) {
 		current_key = key_lookup(key_array[key_index]);
+		if (IS_ERR(current_key))
+			continue;
 		pr_dbf_msg("Invalidating key %08x", current_key->serial);
 
 		key_invalidate(current_key);
-- 
2.53.0



