Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381759;
	b=H7AJwnLHscI0herBveDudqCmMwqJhLcddSy8S7rX1qOU14jEfoHS4mWxvATtOl3iGEJh
	 qtTETtoQLNee+8pSuTlMy8n5g7d1nGnxgHg7zuo7GfnU2ZmgXSBa7bB8pLJlIW60CabSP
	 6VKrp+PA4XT/zUYeVrfd/KlWfueSb+l77c6d2TYzdekscgEx3XAJjeVML3wFi/4mz04UL
	 X+kRGJrtNr+s9GwTNPzKwcRPmobd4rsU3G6fkhXFEafpfG8o5jpO0R50ei+Z3Mw409YLa
	 oBGY2GFGLvMyz5BX5yx/hHhX1DgjKsQI6kBiNDwy9ZSYvj3hKqZx2pgII1braz3vKGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CASuEmLcF25eqa6fvPhVZt91g4vvS6HW3hPXFHEZQrQ=;
	b=KERNbTvNtTGXmE0EoXzMQBSFxpZ3yqd9SlLQjyAN9zV1NpFFKcOE+Ss6geusNE6kTGVB
	 pXBL133xuyRF24N6ZrR514T0aoZvFoXvPGfst5aCqBpW0cc6iiwbeP3xbBArcTmDAIMdY
	 6PzMdbezW6sWFqIRuCk/IT8wC4zrYT8xHA0t2Y1oQYSTNxPXi46/SicHdxfNOxMa8Rrg1
	 /9st5JTnhDJctOE++6x37IESGFr+eE8qLt/V0j3j6QOLBkqyWBh4uc+b7Wb2LxmkvsA1+
	 lJqhddJBPi9UdqPi9VgNGAH2Wgqu+tXAOZj9+xDPe9mxlZZqxcKtGPe5aOQK2Je6/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Gxzqo0/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F26606A681;
	Fri,  4 Dec 2026 10:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gxzqo0/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9C31F000C2;
	Fri,  4 Dec 2026 10:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381759;
	bh=CASuEmLcF25eqa6fvPhVZt91g4vvS6HW3hPXFHEZQrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gxzqo0/ovnw0abTTbtm2W3ElnTKOwLm9cebTRNkZD1jdrDXIMF3obr3GPp/VWyO/V
	 uvK50KPBoPn7mSaJ72NO90bWgl5ZGHETSzScmT5FqmG4PJXnOPbcL1d6PM2bxRlNYL
	 PSXI3CqefqlOEL2Vui159ynXj2TzhNF3HPDnnDJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 161/703] s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
Date: Fri,  4 Dec 2026 19:01:00 +0900
Message-ID: <20261204100632.172553574@linuxfoundation.org>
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

[ Upstream commit aa7ee9e9cf17fcc7b0af55424aba6f0abd065fa7 ]

get_user_session_keyring() drops the reference of the looked up keyring
before returning it. Callers therefore use the keyring without holding a
reference.

Return the keyring with the reference and let callers drop the reference.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index bedc0aecb8581..444766e89c2db 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -307,7 +307,6 @@ static struct key *get_user_session_keyring(void)
 			   PTR_ERR(us_keyring_ref));
 		return ERR_PTR(-ENOKEY);
 	}
-	key_ref_put(us_keyring_ref);
 	return key_ref_to_ptr(us_keyring_ref);
 }
 
@@ -363,6 +362,7 @@ static struct key *find_cs_keyring(void)
 						&key_type_keyring,
 						CERT_STORE_KEYRING_NAME,
 						false);
+		key_put(us_keyring);
 		if (!IS_ERR(cs_keyring_ref))
 			return key_ref_to_ptr(cs_keyring_ref);
 	}
@@ -392,8 +392,10 @@ static void cleanup_cs_keys(void)
 	keyring_clear(cs_keyring);
 	key_invalidate(cs_keyring);
 	us_keyring = get_user_session_keyring();
-	if (!IS_ERR(us_keyring))
+	if (!IS_ERR(us_keyring)) {
 		key_unlink(us_keyring, cs_keyring);
+		key_put(us_keyring);
+	}
 	key_put(cs_keyring);
 }
 
@@ -411,6 +413,7 @@ static struct key *create_cs_keyring(void)
 				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
 				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
 				   NULL, us_keyring);
+	key_put(us_keyring);
 	if (IS_ERR(cs_keyring)) {
 		pr_dbf_msg("Can't allocate cert_store keyring");
 		return NULL;
-- 
2.53.0



