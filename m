Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913113;
	b=hNGoUB76qxy1pnmfK2OR37r6EzpBX3lA1G1Wt3r7Fv8LAhotGv/LdcJTv4upTNSEebyn
	 KtafbuXhzrrvRHt2EmsLt/9U7vWqCZtVFZpTaBS6t8+76Z0hYi131Jiz0CVDufRe1fO8J
	 9VuWi3A19/DdU51Kodw6iESoj3WBGbD5pEWee3U3pjCqtHN8P7aQ+RpFzknY6GWl2OMRd
	 VG6T+KP/UCTh4CS1A38bozTHNgoN6OUs4daZywB4+/Ao6NOd3KkdfSX8Jmu4iiOuKGHO/
	 Enj6DqEHckAQAU0zEDEo+gVss7gTtvDAVdhEWYK0xvTkUZVS+0iyrK6nVpz80XEhs6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qxGp/AWk3wGIE+VsUJI6n5ABtAFinrK4ioEISz8RT0=;
	b=A6ORPs49cx/Gtjfv25e08uIr3NjSfP9iuE2tuI8w3gQmkznXAjaoxNfsQJpoEMgrxBEd
	 l+v94MPjpdQtckuk2tM5r6ibKEcZi5qqAbPJ1DGcOuDRG6KDm9SIIzOU05AyjcA0iDtBl
	 rSCRJFnHC+ZknGVKCgxrfvigE9DX4BvU3hlEH3vkFkYV2qtL+Yl0FDDCwvCRCWTx4Cknx
	 K03yvztvPXJ+PsgxRLeiaCeSgPNLo2EKFRc9febZHRuWn3WFDaooZMRZl8X/H6S2LxvwB
	 46q2E4ibTiKbZ88+ESScqPYrr13sojocMeZIlObl/J946uuL96dCrrVgh/td1QOd2qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gnT2ACU5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EEA606A31A;
	Thu, 10 Dec 2026 14:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gnT2ACU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E51A1F0092B;
	Thu, 10 Dec 2026 14:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913113;
	bh=4qxGp/AWk3wGIE+VsUJI6n5ABtAFinrK4ioEISz8RT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gnT2ACU5rNlGhJYolien/kjcmjtGXCqkPd9H/5HC2uZJwAcAuqsW8s818zSYFT9tD
	 Kd0ixkKdRb06nie54zkwiekxfZW7vtrl3hLJkOIL/8vw8I0WtdH4/6e9Q2HFqDsjbq
	 3u4oEVfm//FTfN8flaWpCRcLJf2sPBVeBZQBXTEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 391/588] s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:37:43 +0100
Message-ID: <20261210134041.941404290@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index d10504f58e1c5..534028ccabe7c 100644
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



