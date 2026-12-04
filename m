Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386228;
	b=mvcPBKCPQWznD1kD8nky25PHr3SF0D12FR950NU00LTn2Z7LwOqQJizZFZr7Dy46s3vU
	 6LC+D+Z9QqxKs77Hrzqn5zp/TVK52ZcSX+bHwnZBGdbcfnWfKD/b67r+O2r3c4VG/pqMK
	 Zj1x3fdxoAXCPiHxdZu4AZxqj8TTMOakMKiPlbzO5IUTQYQ3pjk79rSL04REOGovNvlKu
	 uZQAfAMFjPHEf4L30f3M3frT5bKuPY2YQvw1dRqbiSuqDnX6RlxumwQc7r24jVkFRoOSK
	 ikSDFXNq1pcNzjq+xb7JNxkMS4/KEmGPhhgwDouvcU+J1C3qmj3PWrOkBIOIbrOLjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+dh0lZiLorni5a75DLmzXTfXxBBkmFPS5EUb5k8uBM=;
	b=0sPH49TuO6VRZbJyu3UF01VSdf/Crl8KM5jwOs4wthOy80z2JBEgxEfhXD76f5ncWKoN
	 EBjA5j05g9KBM70N9u12lFyJoT4UZco9YMoOkwaRyqS2yJJ7bmEYZPHEkdvXJoiPqRR7+
	 asI5kbo/eZ/MHgaZqq0zE9TuNYzExHOrvGYYP6EF+mGzuPxdVIRukirUMiXoAcuB8TGAA
	 ovK5JqsYNjBKF9pyiZTkZNmflqQwyHgy3XUjh95/yra6cMLM9WPuY5aM559soAlUjpCTc
	 Rc3EdHzQ4OiTAiRnGejlyMiD4OAyrNrhh1MmrrCPrWu87afB6BlQEghJDnglv5DdQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OU6b3SMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07136606A32F;
	Fri,  4 Dec 2026 12:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OU6b3SMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0CC1F00933;
	Fri,  4 Dec 2026 12:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386227;
	bh=D+dh0lZiLorni5a75DLmzXTfXxBBkmFPS5EUb5k8uBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OU6b3SMwiiQz3my3v1a457oIDluVuBznP4xrW4fGOkm6K7JrM+8PUr0K6GXMCRobU
	 aGdsGTe2M4KdPPy+Qg5hVbbd7FqHGx7QH8CpXNyzeGWOcwelllSwTNVUhZN78Sm5Wb
	 lauwr9dZQgFt4BsfnmzdyZpmM5YzitgDu87BgfxI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0878/1167] s390/cert_store: Do not search the process keyrings for the cert_store keyring
Date: Fri,  4 Dec 2026 19:05:05 +0900
Message-ID: <20261204100725.034559065@linuxfoundation.org>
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

[ Upstream commit 5ac71bb84e34337d7be280d2c06ff9cae77b7bcf ]

find_cs_keyring() first searches the user session keyring for the
cert_store keyring, and falls back to request_key(), which searches the
thread, process and session keyrings of the calling task. Any keyring
named "cert_store" found this way is accepted.

cleanup_cs_keys() then invalidates and unlinks all of its keys, and
clears and invalidates the keyring itself, without checking permissions.
If the refresh is triggered by a task which inherited a session keyring
that contains a keyring named "cert_store" not created by this code, this
keyring and its keys are destroyed.

create_cs_keyring() always links the keyring into the user session
keyring, so the first search is sufficient. Remove the request_key()
fallback.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 6625b3bee2c49..67867f3d88fca 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -352,7 +352,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 
 static struct key *find_cs_keyring(void)
 {
-	struct key *cs_keyring, *us_keyring;
+	struct key *us_keyring;
 	key_ref_t cs_keyring_ref;
 
 	us_keyring = get_user_session_keyring();
@@ -365,11 +365,7 @@ static struct key *find_cs_keyring(void)
 		if (!IS_ERR(cs_keyring_ref))
 			return key_ref_to_ptr(cs_keyring_ref);
 	}
-	/* Search default locations: thread, process, session keyrings */
-	cs_keyring = request_key(&key_type_keyring, CERT_STORE_KEYRING_NAME, NULL);
-	if (IS_ERR(cs_keyring))
-		return NULL;
-	return cs_keyring;
+	return NULL;
 }
 
 static void cleanup_cs_keys(void)
-- 
2.53.0



