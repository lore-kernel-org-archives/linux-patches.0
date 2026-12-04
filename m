Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383412;
	b=nGgVqhlHhFG9KQ2fcrp9VyAf5iCqRRtVpS8rTN7Vcv91+UY9byQLooEw7gyZBnKxdusv
	 mpAOjvcHiH2piOKydgvLam4PVmwEhJttMrKtptxy17BLwDSZM4uL28O2nTaeL0SFuUoli
	 jtFbBO9y00g/wSK/9MWjTHlIS5x5Uq5Jk9KAGD3vE3Do2YdcZm7vHb5QZGr+nxbu62Ixq
	 9iKyaZGUTCc5+AeZZ48nBkF5SNRxtvlebRVIOyNq1HDeg2gbGBVWbojUfCfm+bK8NLUvl
	 qWHXFMierlXm1WPFZuMcuTPZgZzMgFvlQ5uqrY7pfIHO9USt2v0Va1AUCIy8GLSCeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HQ9uz5nmljrufUWM4XWwr+2d/niSyJMESSV7C7GG74Q=;
	b=EOQWr5Fn5mhvCGe/b7v0gnYdsx9o+A1EwL1gQGKpCq04X93BvJA97IDQgXwAw3ClVqlb
	 EA/s2p8xaPkFA1hwpdOdnCdlLLhzE7Ken93K3O9Su2+KjdwwfDQNzDXi5O65Tooyr03Cd
	 Ku2ANloM9DK37yMf/AH5RjG9O6lKsC8r0XDxEgFrce0wULcJ4/lCusdLJ9LRN+jCtpiQR
	 qNi/RADyxynSMjSzKRLkDke9bsXaKj62z0S4wVkiBtxcEYatFiY9Z/MwK8HmVRWqkJ3T3
	 SR5uNT/3mkLPZOmggfaD0ta2gu2KF1AxPEYhiv+Hh2GJ10epkvGNYbFiyhf3qDPd3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BzF9Buj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D90606A334;
	Fri,  4 Dec 2026 11:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BzF9Buj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8951F0092C;
	Fri,  4 Dec 2026 11:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383412;
	bh=HQ9uz5nmljrufUWM4XWwr+2d/niSyJMESSV7C7GG74Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BzF9Buj1AMYmS35qgxJN+URUmn6pFHyluiC6Pvz8hMoAvKxp4apQl2LzbtzmEgVuG
	 vz4BTZNbyIwRL++iRqCVK4OOWOnil3qHSxQ070LHAf3HxFUJt5sSikz7iz7xLLsiwl
	 vQ2x4KWTDjv3pWmMuKF21fPWazqQPb5o+C8LNCxg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 179/555] s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
Date: Fri,  4 Dec 2026 19:03:42 +0900
Message-ID: <20261204100615.005627476@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index f8e41c488eedd..11a587a40b283 100644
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



