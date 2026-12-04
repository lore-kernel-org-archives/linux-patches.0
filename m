Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386225;
	b=D7dsW4pS4OdO6H6HAms3QHzcmh0nzE8CLjhyFzRkOz74awvf0CP3V9X/d3RoAzHQG6Os
	 uzqdNgXvBR1BLUzOJ9UshDfKkWx1l4e8ESe1mxYaKGgi1APXCmPv7wXcriCDRhl4LYgkB
	 IkA4sA+Eh85ZawnarqBXfaHesRLA/UMy1xXzcd3wGO1ofClh5h/dDZGO7Fpho+iHm4LcB
	 xLn4hubflZDjQ8rn1C8dpN/9qqRHRbV+XKV/fvuu4CnBWK6lf8WbhHGzkGR/NrayjnclL
	 h0vxhQfNqNaGVHZFvBnaF5w/JKcjbL1ziP3hFP9fTTKxMJsB81f9Ignh8LSbSOG3nHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3l56loRWRrEvU/i5CFsZDhoW/jE18pG8NMdwSRUHDmo=;
	b=pRh50+mtD4jpdmZV2Rf6xiJTS7gBtFZcBwgEx4P4X0daUql8wVc5s+sS+T53OPenoKtK
	 dRt8HIa7r6T8CizI9OX9ewgNJ3tRnjyptYyYHyZzKg50yxSRZ+s5+dWlAvbJpRWI2zOJI
	 Q6H8r9eRB6U9SsBnt3b0CTMXwn+YE9z3AQ6RxcV7RR8rF6hsgG/zaZgmD38MV8vDBsoBr
	 Ps77MuAMa6vmFEpgw7E28jefrw9sI4XeCoAtq2sWbXBMbWDEt7AchDGFMbA4MWdHFV2wa
	 Q+3g74uU0QYw/V2UVgt9/rGOZ2/V7JBYEK6zmQXcG3uOhDlremZiQo3CGBWaPjwmjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xwX6xtl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E33A606A32D;
	Fri,  4 Dec 2026 12:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xwX6xtl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D991F000CE;
	Fri,  4 Dec 2026 12:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386224;
	bh=3l56loRWRrEvU/i5CFsZDhoW/jE18pG8NMdwSRUHDmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xwX6xtl1BSSGGj8tjfiZAGGSSazWd6zfOJpmqGYjMVMuY59FYxY1G5sxatGny7y7Q
	 Tk/XX9fHOVjGsLkzXHx92CqDKhApm1oTHpxkl1ENR+R+t880UfF4L+6QqVE29ZMvRE
	 R6NR7JDofMz6U1CrDrjb+utrEDcQMTcTCWne7m58=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0877/1167] s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
Date: Fri,  4 Dec 2026 19:05:04 +0900
Message-ID: <20261204100725.006465327@linuxfoundation.org>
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
index 93ab1ebd7eb2c..6625b3bee2c49 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -306,7 +306,6 @@ static struct key *get_user_session_keyring(void)
 			   PTR_ERR(us_keyring_ref));
 		return ERR_PTR(-ENOKEY);
 	}
-	key_ref_put(us_keyring_ref);
 	return key_ref_to_ptr(us_keyring_ref);
 }
 
@@ -362,6 +361,7 @@ static struct key *find_cs_keyring(void)
 						&key_type_keyring,
 						CERT_STORE_KEYRING_NAME,
 						false);
+		key_put(us_keyring);
 		if (!IS_ERR(cs_keyring_ref))
 			return key_ref_to_ptr(cs_keyring_ref);
 	}
@@ -391,8 +391,10 @@ static void cleanup_cs_keys(void)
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
 
@@ -410,6 +412,7 @@ static struct key *create_cs_keyring(void)
 				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
 				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
 				   NULL, us_keyring);
+	key_put(us_keyring);
 	if (IS_ERR(cs_keyring)) {
 		pr_dbf_msg("Can't allocate cert_store keyring");
 		return NULL;
-- 
2.53.0



