Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380057;
	b=BFPAZ+sYphkADqYpNVNboW+8yxEAIYrru6sqx2BYLC9yWdkyvya9uF4eOe8CoXnHi8KB
	 V2q7TH9xsIMYxUl++UCCnSn+YeqGyMoUiHHJn5n0SZTMd5P41pM/vdlcIdzCZa27h4lNH
	 +aRRZAcq5KRsmr5z6D9RbeIlJHTLVd1QWNqp2N/0FoJBb+k8IqfPNBxUWjVAJuP3rnr/w
	 fOrKOS6Ztabm6xYEkPXSD9GDVHvHqIApe3RKpMeHSBWMLvFakmvWA0y3qiQPh5fkUxzYL
	 I6Y0bO+t/7CJ4hw520WXFuIGScDLcDrDxoSsJ9JmWPV8VzttajQBL7MdAOS3JGEIcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfbb2vC6Ox+thDu6hC02beERhTObwRGeFxGEyqMWc6s=;
	b=IrIMyLUyu5QQ3OabhgD7fiHaiEr3lYL3K0WsO74CWEErWW6cteWdjaXQnpTFHS+0b5/L
	 Dk8QaDJnI03agT5pELIT/587C1kGxfYkJ/RF3iWbQlcosJcuoOP9N1u7RTjawEOEmwGmI
	 FWqKboaXy1HwdO4srZuKJXtbkKq8hdf9nrkieHhd5L8KD5EVW12TNLYm+XqZf1rKGJKHa
	 o/qMrhdXExY8ixKRA1+R7zg3aBHcnKZnm3c2aSG7NIa4JmFTgHmwEXUis/9GxsKk6MpzO
	 dYxi6BAMN3LTzq0NFlfbhkY12CsbuuNpfLC+h0RU8Oz6hxXLCxi281BDGHqDM2MssHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L12aMr3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956F7606A32C;
	Fri,  4 Dec 2026 10:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L12aMr3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DEF21F00897;
	Fri,  4 Dec 2026 10:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380057;
	bh=rfbb2vC6Ox+thDu6hC02beERhTObwRGeFxGEyqMWc6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L12aMr3HbDJkBycwLGSIUWcQMAkotw9MehKOyckqZqw44WL98CiQOuhQMSEAeAHMp
	 SG759XOoXJVlpAFalGmB9l0ODK5tfBgqKSEKz+gLq8eyYfpr0e/0wbZpjaxSrnWjJY
	 XIfQ9IeQSAt2As4CBdfc7SZ2S0+Hm9eVQ0cPPzr8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 109/742] s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
Date: Fri,  4 Dec 2026 18:59:33 +0900
Message-ID: <20261204100638.031836319@linuxfoundation.org>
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
index 39545f2f3d2ea..6ff926ca039a2 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -367,17 +367,13 @@ static struct key *find_cs_keyring(void)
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
 
@@ -720,14 +716,12 @@ static int fill_cs_keyring(void)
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



