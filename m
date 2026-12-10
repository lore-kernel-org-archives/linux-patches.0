Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916344;
	b=Z8UPBpDTbekgk0aAWx+mzc0+eNjBYqkb++D3lztTFVMtv7+9+s2ChmgZu+zkNgd/kCRy
	 /Y/igqjXaJBg+a3rGGmB6saEhAXe5jD8dNuK2O8NBc8rkaR5JKAMDl+EIkya4/9SdXuTQ
	 SQJ6alUrLUKysE11oFNurBiqRcxP2fXDketqXmfvhsq1I0beYvWwRDqksirhFZkLO679r
	 bTyeBBPAC9obhZrjsFSfqD3lLcp/1WrlG0c7W6mylfd8aRz7Jq94jIm2T1cZRfO0Tv4Z1
	 Hra8W73+X6NHmK2l4Xq7UI6ixcotozYtZXfrZFLuTzWEGFGmO4VPVUi3w7fvuZtJPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cumlwgiGs9Ph5/w3Kq24MXMx2YOWCO/77uOF8Y9682Q=;
	b=jEtAJeAWddUoFdtKsKii1fDkmqpF2CBsgMdII6DelJGTOrgoAIMohGzO0xVH9lB0LGzo
	 JdKUePISOavDLf/x1ShxfqKFMeu7z6E6jMv4q7rIYq2Zt+FE2RXwg8i/+MW/vi4rhmq4P
	 OE/OKQFY2yoyo+Z9afgnPbAZmQlgAH7fco96T6vNMdeCeXdSUMHJfAJvwYVqCRYkKlUfX
	 Y2yvUU1ToRFgHEYQZUHQa9KKnb8tBxB632VHG3WDIX1sDwfpVwCV5xs4Zb+toU82ioPI+
	 O5xzmQef55AL5o2BPhee6vSdGuAqcsNMe4a+iS1EYhiF24X1vEAVJf+NsLg6kuZXaWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D/dEbYfH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E6B606A31D;
	Thu, 10 Dec 2026 15:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D/dEbYfH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441931F0092B;
	Thu, 10 Dec 2026 15:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916343;
	bh=cumlwgiGs9Ph5/w3Kq24MXMx2YOWCO/77uOF8Y9682Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D/dEbYfHvuBEP544nv1KH12pGuB0nyCTlOvqewhcAzjXFIGKLT1TvP15xtZEe2tLZ
	 HglygP4tVlKysJ1dWTdsMXKFB00P6o1/htZ1bmStkaHGEbFHm46tXJrGOe4kQKAcg9
	 MJgeLAJC7xW5hEYVcMNMw2ZjU64kPaG2eFr5y4bI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 342/502] s390/cert_store: Fix return code handling in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:38:10 +0100
Message-ID: <20261210134032.241005058@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit 1be070c4dc6edbfb015e72156fadb49fbaef47b9 ]

Add missing error handling in case key_type_keyring.read() returns an
error.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
[ sashal: Adjusted patch context to match the existing kcalloc() call in place of kzalloc_objs(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 6709d3c702d07..49bc4290bd773 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -334,15 +334,16 @@ static struct key *get_user_session_keyring(void)
 static int invalidate_keyring_keys(struct key *keyring)
 {
 	unsigned long num_keys, key_index;
-	size_t keyring_payload_len;
+	long keyring_payload_len, rc;
 	key_serial_t *key_array;
 	struct key *current_key;
-	int rc;
 
 	scoped_guard(rwsem_read, &keyring->sem) {
 		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
-		num_keys = keyring_payload_len / sizeof(key_serial_t);
+		if (keyring_payload_len <= 0)
+			return keyring_payload_len;
 
+		num_keys = keyring_payload_len / sizeof(key_serial_t);
 		key_array = kcalloc(num_keys, sizeof(key_serial_t), GFP_KERNEL);
 		if (!key_array)
 			return -ENOMEM;
@@ -352,6 +353,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 
 	if (rc != keyring_payload_len) {
 		pr_dbf_msg("Couldn't read keyring payload");
+		rc = rc < 0 ? rc : -EINVAL;
 		goto out;
 	}
 
@@ -366,7 +368,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 		key_put(current_key);
 		rc = key_unlink(keyring, current_key);
 		if (rc) {
-			pr_dbf_msg("Couldn't unlink key %08x: %d", current_key->serial, rc);
+			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
 			break;
 		}
 	}
-- 
2.53.0



