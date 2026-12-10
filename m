Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913087;
	b=irMDIb8ko2GT4iQpUzTHV2ZKmJ2/QlEU7jYkHliYg5Lv4urkRmOEZoYWpol5mW88qigh
	 W8bF7UqnDmkMuRcX9wc5JbMn+T7smF+u+v2YSTUNDptCP+OIjoDJIcp/Ct7aSiBpKrvff
	 9U9MoJd5v6pmO0ch8unqm1zaYz9DMgn9RV4IAcGK7JiWDAjM+OvjWOw2VaOaOt/7Z0++X
	 hN/u4EghfxdNE4vDtNAUVfvvO71PdF2E05Ij2YE+1Qkt/KDxnBNHAvD1FpBeMw+fHl41V
	 cIQQVSKqG3TIUU/jUs9AvOdmoT8kCBNtVPyKGu93QTUtdGUfj0CnY2G4+7P5VoVh70w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbhogolT37lAFvxeYUxS4969QGObowIUe9TEQNOT79Y=;
	b=ihWpzlnmnEloxbFls/91MO1UqjaRd7lgs9ON62iEIrBUj4w9GDu6402F1dZ+oerNwFRF
	 FKZDa4x2FWFjQhHSTj0LXjvqL0s0oMBprkbDzlgrPRLqSat9dnJLlQbk1UoDAWQx2U7lf
	 g4gVUYBlxvwWzXUgLkyTh06UsT2G1mltZbg3x5QbjmhJHjzXfN1/WvrZ5zCSvtuSAY909
	 tLrRqAoPh0c+PIj9RGDFSh5FQWzOOoucqqPBFCOdFp5Kq5rzDQV16ru7Q3W+lGMUmelBe
	 7Dm6PbTBYORjAKA1+gcmX0skKjvBJxwx1WY3a4K40Ovxcq5iO2Vu2e8qiuJd1jAIO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OrBzMhGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD61606A31A;
	Thu, 10 Dec 2026 14:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OrBzMhGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C051F0092B;
	Thu, 10 Dec 2026 14:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913087;
	bh=GbhogolT37lAFvxeYUxS4969QGObowIUe9TEQNOT79Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OrBzMhGWZO2sZt3uU6nEO+YZtFBSr/zYeU8zFociGZiV9QzYeyMPWvmkXZ6q8WSsE
	 W2Kwd00imTZl/9yedVLnnxDP5d5zPhVmR6YDVXCfp00woqzAeSJW5SuKspfPl8sg9/
	 8Arsdn+PtvbSG1ac+adwamSIqoQKK9RegUt42jYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 388/588] s390/cert_store: Hold keyring->sem while reading the keyring
Date: Thu, 10 Dec 2026 14:37:40 +0100
Message-ID: <20261210134041.870484468@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Kept kcalloc(num_keys, sizeof(key_serial_t), GFP_KERNEL) inside the new scoped_guard instead of the upstream kzalloc_objs() call, which this tree lacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 791c35dd50161..5a411cd5024e4 100644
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



