Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381936;
	b=5mMvzW3o79l8X5BShHv2xbzDQOMDHAkvb+7eYC4FsZcq5W+dN5eYBpPbTD5sUf5VaL1l
	 NPlnrErUBtTsLmSmrz7EUBcAVorF+fG1kf2uMreV28OIcgIgLxHcid+sE4WnXgY8+IXXj
	 jdzFbGcaMGm7bhMdPfBiVO8NWHBiVXJCWjYAaICQ7G2A5qFl1U6HeSNYJ37WJJ1QDnKVB
	 RQugdPi6fUskjBPwWKhVkP8f18Cc2cxGBVRW8YwsTST7YxCasltGKLrL9tZwLcTGgaquS
	 QgJC8SNlxXOW3ktxQvKwK7/0kfiqf9+E4099LXRdbGO2NZuiDUrZwTY+LSyX9WuGYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKxGdcg++6EOM6obPbM76PDJojgLKmAxsfnIRbJQBbw=;
	b=5J9n4j7Shxk3lKivvggWKXs4a9VbfftEmFZwaLScTxlglPjH8rCVDrqo67qVGEF/jGAd
	 p/qO8KB7km+J+tKNZ1Hc3By/SYpfNeVgAN2dU4eWGF0QzJ1wN/5aO6j8hahvHrlriDD/Z
	 4Ako9kSQyMQKyWvunUeGUlO1e6p8gVpRmguPWCu4kccFlfGQtDimHol9qdHZfwxiAIU+a
	 AyJmLrrJGJY2wGMCfgahMep1G33JHK6J/1titnEW5a+uM2yvGoWtSNxcAMBSzNtgX+P6f
	 VJ8Xpt8a7H2D6RQrw2fNS2W0Vr9yPa9P4ep7TvSCwtDZGTx39MFiJi94IvLLJG5I8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x9NJBKPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4813606A322;
	Fri,  4 Dec 2026 10:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x9NJBKPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B401F000C2;
	Fri,  4 Dec 2026 10:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381936;
	bh=nKxGdcg++6EOM6obPbM76PDJojgLKmAxsfnIRbJQBbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x9NJBKPjTMiqwNTBiPlkDUIiagX4iOi8FtrftkNCCrukoJqTRAod9vKc5qVs5KH66
	 lYcfrRPO8YLyQyl79uKlkDUuXa5g2qj3PBjiViNYJu4pKjbccRsIafttSh6DCjpYW4
	 DwRLJeLe9FXnKu+FHeyRQ+4Tz6e/dqNrDNXdwsMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anastasia Eskova <anastasia.eskova@ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 238/703] s390/cert_store: Allocate keyring with link restriction
Date: Fri,  4 Dec 2026 19:02:17 +0900
Message-ID: <20261204100634.141523199@linuxfoundation.org>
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

From: Anastasia Eskova <anastasia.eskova@ibm.com>

[ Upstream commit 602af7b1c19309330a36ffe787336cb95e040ab1 ]

The keyring is linked into the user session keyring on allocation, but
keyring_restrict() is only called after all certificates were added.
Until then a possessor of the keyring can link arbitrary keys into it.
If keyring_restrict() fails, the error is only logged and the keyring
stays writable.

Allocate the keyring with a restriction which rejects all links, create
the certificate keys with KEY_ALLOC_BYPASS_RESTRICTION and drop the late
keyring_restrict() call.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Anastasia Eskova <anastasia.eskova@ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index d8f1c1cd6b1a2..8c93b94335624 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -402,6 +402,7 @@ static void cleanup_cs_keys(void)
 
 static struct key *create_cs_keyring(void)
 {
+	struct key_restriction *restriction;
 	struct key *cs_keyring, *us_keyring;
 
 	/* Cleanup previous cs_keyring and all associated keys if any. */
@@ -409,13 +410,21 @@ static struct key *create_cs_keyring(void)
 	us_keyring = get_user_session_keyring();
 	if (IS_ERR(us_keyring))
 		return NULL;
+	restriction = kzalloc_obj(*restriction);
+	if (!restriction) {
+		key_put(us_keyring);
+		return NULL;
+	}
+	/* Reject all links, the kernel bypasses the restriction. */
+	restriction->check = restrict_link_reject;
 	cs_keyring = keyring_alloc(CERT_STORE_KEYRING_NAME, GLOBAL_ROOT_UID,
 				   GLOBAL_ROOT_GID, current_cred(),
 				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
 				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
-				   NULL, us_keyring);
+				   restriction, us_keyring);
 	key_put(us_keyring);
 	if (IS_ERR(cs_keyring)) {
+		kfree(restriction);
 		pr_dbf_msg("Can't allocate cert_store keyring");
 		return NULL;
 	}
@@ -478,7 +487,7 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
 		desc, (u8 *)vce + vce->vce_hdr.vc_offset,
 		vce->vce_hdr.vc_length,
 		(KEY_POS_ALL & ~KEY_POS_SETATTR)  | KEY_USR_VIEW | KEY_USR_READ,
-		KEY_ALLOC_NOT_IN_QUOTA);
+		KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_BYPASS_RESTRICTION);
 
 	rc = PTR_ERR_OR_ZERO(newkey);
 	if (rc) {
@@ -646,14 +655,6 @@ static int add_certificates_to_keyring(struct vcssb *vcssb, struct key *keyring)
 
 	pr_info("Added %d of %d keys to cert_store keyring", added, count);
 
-	/*
-	 * Do not allow to link more keys to certificate store keyring after all
-	 * the VCEs were processed.
-	 */
-	rc = keyring_restrict(make_key_ref(keyring, true), NULL, NULL);
-	if (rc)
-		pr_dbf_msg("Failed to set restriction to cert_store keyring (%d)", rc);
-
 	return 0;
 }
 
-- 
2.53.0



