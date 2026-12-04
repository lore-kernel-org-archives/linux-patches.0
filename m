Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381744;
	b=ZPtcWXQgj/FpJ/nkw89qEBOdheqfLCLGECHGYZD7gYQ6noyXhMK6RIwnSXKOdBQ/E4xx
	 9q0vJgQf2SP3Kt2FsnaiHAw+OTJIYuJz3+XFSayRF6Rp8T0eETZbpbUqN17hIie6wH7Av
	 N9NoNKOHkLzKyJwKFaUSoOyoT9L6Ym5SfVeKIgQBi5evzvaDKUk5AXLkHBueADm5rjQrD
	 dc4L0/dWTdFrw08fuQ3teJ/jvC0MpBOIFxRz6u+r5iaVG4A/qyZdBV3u4/GLQs3CKqwJf
	 bac3KZVPBxSctK6EBr5CwoubRiuFawQnLwes+VsEBoCuOiNUQfHC7S8hv9psxtsUppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIxLSi/1Puk7sRg14pJAR+1f84PM3oCxAIvYNnGP4to=;
	b=bQ3q7cy1r4OkveoVl9tGFLctvN2ShlmJg4BFmh9ExW856fy4UTsGOBluWiVKO5W41jB2
	 RG+lGXAPjsDxWY3i3cKR3gHCzHyWyWlL0PFqlzVIMEWSNSLfzzBX2Apld32iK400MchOz
	 OMQKwa+b/wPZf0fF5h6rusjhsduKqeczu4a96/02nqdYggUQLHm7PT4SAUOckl+lGgpmq
	 QOrSSPwwpAq2B7VZa1bHlKEEwomNjy6X/dnsin9hobj3YD5Q2vTzvW5rpbyBpgzsxPAwx
	 8M1KvW5zU4IbxPxgk07j5suaMolyCDnn+Clq2qPfctvREfOgdrqV9njXkXed/SUo6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c+mrnVlC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3640606A681;
	Fri,  4 Dec 2026 10:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c+mrnVlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF1F1F00897;
	Fri,  4 Dec 2026 10:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381744;
	bh=AIxLSi/1Puk7sRg14pJAR+1f84PM3oCxAIvYNnGP4to=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+mrnVlCkGuzEEL9v/HW+vqf3MKH0kVPddnKpE1UVuFrlHnJNs8cKCV/1mgIl+VZa
	 epqJ+Qkt1ebSBcrV3h60CYahODyiobI65EqvZofXWnnKccYlTGmSco1r9na0kzqQRT
	 Efeg/gFcg4Xeo8Z04VJXyt2AXwHc+d2pm3Wf6KY8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 156/703] s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
Date: Fri,  4 Dec 2026 19:00:55 +0900
Message-ID: <20261204100632.047312088@linuxfoundation.org>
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
index c217a5e640943..a52bc4b5cbdb3 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -332,8 +332,11 @@ static int invalidate_keyring_keys(struct key *keyring)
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



