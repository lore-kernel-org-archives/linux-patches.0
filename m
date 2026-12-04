Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381749;
	b=nHBnUvCmh5dFWz/oOwgqXcgQ3DEptCC4hKak22bNKy3wf72j9zLAM8U/1DdTHVNUDNhA
	 UViSVTydJLlsPljSgV+N7d7VDfT9lMPeqPnVOaeB+nZvQbTwT4aS2OCW0BfKFPPcug0N7
	 W80jImnCX+n7USk/A/nCfLqeWnDUn6PejeoNN4rwAe985/7SuLi6wct/XYEQHetFlyw8J
	 noqV60DuEYJod4Q/BTqV6p9M0e9OnZlkTHaF8ts6dmKpNLUp+PfSaUL3wZdePDxmg+gpE
	 E4/FGBQNOnkJQN2A5f6FRKnMq193uQ5E2+yI2eL7Zhr8lgMXJPEa5bI7IxjICA+bCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tUXXLN2ytT26KNWnlBemK4cIYHqp0TVGR5W9W/gEKQ4=;
	b=XC/j3kZxO/fxNBk3m5lAO973LgsxwKKYS4N7Qv6R+Imm2HehNEKTnWXZZ8NiMNJKZLkt
	 OFqW8H6WwVoBn8n7XGw85quQuxPq+IBok7+q4YozmCsN8T+N24u+vmklp70uiZF4XnfLE
	 Q7WMQjEAFTU0xyH8s2V23By9IhodiTDfkOjCDkj+u5kUIomYlbpAdmKv8sV/7QVfOrryi
	 ckRQpXija7FzTo51QqEjBGcy73dONNYZXbQzAJn+2g3TgUDMD7/CC74Z1DtBPNdM9c8WU
	 gk2R+oCqTwO315JZk/UL/Zrh5QdQyvZ6+c0KjxR/v0ziV4I0xee0qvAKwnIaGpyW4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QXOFVlEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A617606A682;
	Fri,  4 Dec 2026 10:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QXOFVlEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74651F000C2;
	Fri,  4 Dec 2026 10:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381749;
	bh=tUXXLN2ytT26KNWnlBemK4cIYHqp0TVGR5W9W/gEKQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QXOFVlECPUK/vNy1sFBjK0K2vP2JqbDpMInBaOnHfYGE2gh7W1ckfy4DkvhPTpPgn
	 IxvySND7fdqg3NH+Kzhvx/pAuqnsXm656Xqq2rByNpGy/w7uzejEeXD/tTRAaotRHR
	 ApWPmNWiqrXval26dWrqV9UbElT+v9O/e2Y6QKnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 158/703] s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
Date: Fri,  4 Dec 2026 19:00:57 +0900
Message-ID: <20261204100632.096668180@linuxfoundation.org>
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

[ Upstream commit 92d377a611766f6ab7b9a63a530aa7bbd434abbb ]

find_cs_keyring() drops the refcount of cs_keyring before returning it.
Which means that callers operate on potentially already freed memory.

Let find_cs_keyring() return cs_keyring with a reference. Since
cleanup_cs_keys() now performs a balanced put via find_cs_keyring(),
remove the separate cleanup_cs_keyring error label in fill_cs_keyring()
and drop the reference unconditionally instead.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index e80834adc29e7..d96b234204fd5 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -360,17 +360,13 @@ static struct key *find_cs_keyring(void)
 	cs_keyring_ref = keyring_search(make_key_ref(get_user_session_keyring(), true),
 					&key_type_keyring, CERT_STORE_KEYRING_NAME,
 					false);
-	if (!IS_ERR(cs_keyring_ref)) {
-		cs_keyring = key_ref_to_ptr(cs_keyring_ref);
-		key_ref_put(cs_keyring_ref);
-		goto found;
-	}
+	if (!IS_ERR(cs_keyring_ref))
+		return key_ref_to_ptr(cs_keyring_ref);
+
 	/* Search default locations: thread, process, session keyrings */
 	cs_keyring = request_key(&key_type_keyring, CERT_STORE_KEYRING_NAME, NULL);
 	if (IS_ERR(cs_keyring))
 		return NULL;
-	key_put(cs_keyring);
-found:
 	return cs_keyring;
 }
 
@@ -713,14 +709,12 @@ static int fill_cs_keyring(void)
 		goto cleanup_keys;
 
 	rc = add_certificates_to_keyring(vcssb, cs_keyring);
+	key_put(cs_keyring);
 	if (rc)
-		goto cleanup_cs_keyring;
+		goto cleanup_keys;
 
-	key_put(cs_keyring);
 	goto out;
 
-cleanup_cs_keyring:
-	key_put(cs_keyring);
 cleanup_keys:
 	cleanup_cs_keys();
 out:
-- 
2.53.0



