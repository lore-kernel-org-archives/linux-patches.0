Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380044;
	b=I08bBZ5Na7EGFYMBolPmdqsgKTIAX+rT57wSsCLvDOV3XZwe+1gdvKn4/gBbEVvaF0lp
	 jfX82Pf2kq+khuJveGllMEyu0NFrSoCvAACyH57YOqPytTJiSKZ4foWLugLunR3qMvUEO
	 2VP1mvgZXyWQFXBJZLUTaIIWQyH2WfRIww13FmOB5uteA557mepubjgR6wFNQgAzVYnUb
	 WleingYZlJqvSQ5ciH34LvcX//3vdZRjHpPnFxaC5awd71TejL24vzFJ7IkHywaklv+2A
	 FOHHQgJDIJsEJerckA9NzM16xAvPKEYQwbc+u3aW5ZcsZbSADggWo2+eDQm6UDEfqDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VumwSST4gregXvR/CP2Vg23BWXX57vL3ozWcL9o3i2E=;
	b=fz/JCHnP6UOsNQD8AP+6R+47aivtazorhdjG9I5spVnMhlO1v0+yGyPFFQOAfbgBAqaq
	 OBfcKkYKpCBV49upQJ9qRQnMmVZRAS55ICDh0L2z4silej4OU6avBzu1gbgO2FJM0Z3FQ
	 XG+rlziLvMVawJVPEVUqZ6niZj8RRRxIhw0/X8vmN1u6SBn0fiKxqJTRViT+8cL+Z6bm3
	 rFqMlq636wNbd5z1W3cgO51QvJGxuGzQeXJJ2n70oPcUUcSjuduM6qkRyn+D6E8I1klg3
	 jOKXw8Zeh2YAAST4tvlA48dzR39jF2U4i6KvpJlvin5O+3p5UvoZTcduN/A8AmdBUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uX7YPOkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAC7606A322;
	Fri,  4 Dec 2026 10:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uX7YPOkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2B91F000C2;
	Fri,  4 Dec 2026 10:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380043;
	bh=VumwSST4gregXvR/CP2Vg23BWXX57vL3ozWcL9o3i2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uX7YPOkKfR4HGUAupg3aJHiyc56eIN6FQZ9N8tHshzHhscgLd3bhEKFhJxHKM37gJ
	 nfnqL4unrHjMA6FJUhhFOrBmRKRlTSNNA1VjLPA5vxh9Va2wkuOGCgBqIl15iQGz3N
	 6WSWfA9C5Bm8RAuD/zSsvnLQNoDQsXGA+kMxXcj8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 104/742] s390/cert_store: Fix return code handling in invalidate_keyring_keys()
Date: Fri,  4 Dec 2026 18:59:28 +0900
Message-ID: <20261204100637.898878515@linuxfoundation.org>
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

[ Upstream commit 1be070c4dc6edbfb015e72156fadb49fbaef47b9 ]

Add missing error handling in case key_type_keyring.read() returns an
error.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 7c8f694731bef..71f112c414460 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -316,15 +316,16 @@ static struct key *get_user_session_keyring(void)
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
 		key_array = kzalloc_objs(key_serial_t, num_keys);
 		if (!key_array)
 			return -ENOMEM;
@@ -334,6 +335,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 
 	if (rc != keyring_payload_len) {
 		pr_dbf_msg("Couldn't read keyring payload");
+		rc = rc < 0 ? rc : -EINVAL;
 		goto out;
 	}
 
@@ -345,7 +347,7 @@ static int invalidate_keyring_keys(struct key *keyring)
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



