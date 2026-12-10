Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914876;
	b=NtyoLwlwXBx4itGRyqE511X42J1OhGrUtzP3mQP42Z+ugYLJCPCadzAwWWNZXvsvAdvI
	 Nu6QhE58OFtGYhPgbUDdbWfpOhvTPI49I/2BT5l3pswrUIZnePY9WJVSa3RAODdGW0g8W
	 t4T97AdjLWlTml+qmyZgdqXZrxxi55UF4xoe5tr5+ZiVtZZN34hXlfA5IFS7+mMBPsX5y
	 PUunLdJN0S/K1jA4N4mf6AmAem3UED5LerQlSlLNXn1cGfVUGuoYFEo4gXDaQ4qmiLAl7
	 syHz44iZwOqbgCbwKWyy0jRNJtMST5U6m9ZY5vfHDg52AN4chJAc2ZF0cz6DQtxAlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1clcRq51BQAkBALqX5H/Xv9oMn0csBjPgY/hXeHz2Eg=;
	b=MixGpPhMdftmrtutHUu4S65q3qU8ut39flWOpTE7f0LEVTh6HprAcKKdPqSL+FQ3lxaz
	 do2kZ7HXZK60ZgIpMw6BkCMmxFD4QdwT4/ILs0oFU7voOkRSkUo5iYBFcNIm2icWFEOSY
	 sRQDAaB2QIJxdbON8nfucAfm3JeDhHzJ8LfevN/pp8tClJ7tSGbfhPTQlFHMz6kJzZYQI
	 dAo9UubM2TMTMO3UGmsCjTdCkesY22lb2Rv4M0998bFq5Rk+5lOFIPYgtqN138nrgiwpg
	 ICgYLctlJF+i6nwiXEJQdDc1sV8Tx/5V+Cir058FH+/GPrKENxXh3GCEg8Cy9wjVqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="YT9F/6L6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC541606A33F;
	Thu, 10 Dec 2026 15:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YT9F/6L6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E921F00936;
	Thu, 10 Dec 2026 15:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914875;
	bh=1clcRq51BQAkBALqX5H/Xv9oMn0csBjPgY/hXeHz2Eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YT9F/6L6/nzlU7Ew+3ASPNwULvJzvhLHYRFtx6HvHsKO2+fGRRZT1+nTFkCE3B+1S
	 SEWCFXMqH4Atn1fGK9V6zy/flY8YAMU66KO6xhmjFxCwh1Vp9c8gWez+TiUQgcZZK0
	 h4Sx3o186UyLYj7agftHL2U3gd1RhDZMQ9Cy6d5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 422/592] s390/cert_store: Hold keyring->sem while reading the keyring
Date: Thu, 10 Dec 2026 14:38:13 +0100
Message-ID: <20261210134042.972922871@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

[ Upstream commit 008b903f55eb4bdb1af77070bb93e6e1dfa9145d ]

invalidate_keyring_keys() does not hold keyring->sem while calling
keyring_read(), which is contrary to what keyring assumes from its callers,
and can lead to recurring bugs.

KEY_FLAG_KEEP alone does not protect from e.g. the following call path:

1. keyctl_keyring_move()
2. key_move()
3. __key_unlink()

Address the issue by guarding the critical section.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
[ sashal: Retained kcalloc() in place of kzalloc_objs() in invalidate_keyring_keys(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 8e9c0025f2dba..45de5aaca430e 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -18,6 +18,7 @@
 #include <linux/keyctl.h>
 #include <linux/kobject.h>
 #include <linux/module.h>
+#include <linux/rwsem.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
@@ -339,13 +340,17 @@ static int invalidate_keyring_keys(struct key *keyring)
 	struct key *current_key;
 	int rc;
 
-	keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
-	num_keys = keyring_payload_len / sizeof(key_serial_t);
-	key_array = kcalloc(num_keys, sizeof(key_serial_t), GFP_KERNEL);
-	if (!key_array)
-		return -ENOMEM;
+	scoped_guard(rwsem_read, &keyring->sem) {
+		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
+		num_keys = keyring_payload_len / sizeof(key_serial_t);
+
+		key_array = kcalloc(num_keys, sizeof(key_serial_t), GFP_KERNEL);
+		if (!key_array)
+			return -ENOMEM;
+
+		rc = key_type_keyring.read(keyring, (char *)key_array, keyring_payload_len);
+	}
 
-	rc = key_type_keyring.read(keyring, (char *)key_array, keyring_payload_len);
 	if (rc != keyring_payload_len) {
 		pr_dbf_msg("Couldn't read keyring payload");
 		goto out;
-- 
2.53.0



