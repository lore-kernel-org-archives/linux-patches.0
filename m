Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916341;
	b=11Oc4rypAfKEa78Hd1LvQbJr8SYw9IFdRBDmMWMu4qUsWlYBtJLgiIVbOwuMi4KbiCwh
	 D8P9ixWcpOionMppzQAWOVbFScpqJ497hT6QpO9CdqHVlGtmb33+lVHlOgmnf0JSKqe2m
	 g2OYRkHCN3GBLPPaWi4EtVxkcXDzd0nNUn6QyZ7/SVOR6eYmz6QcHIDB4QcLLo6CYOV5+
	 saNKOK+qFnwI4W99pvaPZcun1uvprOSYUNOQpNkTb/uEGgWvXDO8Vfcm/i27lixXWNWT3
	 Qg0lHBvJk5P1/xqND0ZXlyJiqv6zDMLZqawDlFkUJdopqeiFRaPJTia+R1/4UHLx83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6qevbMBj1/xJvqLJ9VVAvQw52Ywy6G27JTv2dek06SM=;
	b=SH0znRGFXB8YgnYeFjxWAtXcVjnKgSlhP+TqzrOLdZFzcWc4ziZn+C24CePdC8SQjJ8Z
	 PoNm6aek8mZL5N9jolBHAN+r4QIYRk9tqbhej00h3CtPaL5SI/Ql3sSvMiEUuKL3ndqs5
	 JyKVi062acqLb1ExauIFTTkSxJvbyPk909iAFUlgU9ynkdKzlPdIa3SpA4W6zjX1TLydC
	 j7eK6cmrTngVvuxhL+Khq6AmR+uy7IRTZs8l9/RiOn3YjaYDjsg/kMpNry0mo/9p5Sjb3
	 v0UU8uGyFc/4EyZtdGUI07QT6wUtHZtZJDgmShK1KsL07Kt3YyoKp0LXfPaayZkGsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TrNHeNxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006BE606A31A;
	Thu, 10 Dec 2026 15:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TrNHeNxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540821F00936;
	Thu, 10 Dec 2026 15:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916340;
	bh=6qevbMBj1/xJvqLJ9VVAvQw52Ywy6G27JTv2dek06SM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrNHeNxt6QANsINHVBJFgp7pfMx/ZEKpw99bL3eOU2ijwYOBZVFiCrO4DZt4reLXm
	 9XmNb4yKFhExwaNrTRNNJPv1wVJa9ufIJ/pZgtZiIw3qxW36pIfwxXbxwgKwdHu7xG
	 eqPC2iK0SEAx1+IWA9ozrKUSj6BDFQK+8wO9f76E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 341/502] s390/cert_store: Hold keyring->sem while reading the keyring
Date: Thu, 10 Dec 2026 14:38:09 +0100
Message-ID: <20261210134032.215421832@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Kept the existing kcalloc() call in invalidate_keyring_keys() in place of upstream’s kzalloc_objs(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 8e18c5f64ddac..6709d3c702d07 100644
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
@@ -338,13 +339,17 @@ static int invalidate_keyring_keys(struct key *keyring)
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



