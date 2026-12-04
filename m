Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380041;
	b=VP4w7HcM5CubP/WgwV1eJOenJIGvv/nPuvBXwecgSyejBVFGXeRwMZ9knUuVRcisOMb7
	 427U0Kc+7fqsJJFHpCzo/LSVJQpiqxzVO8+SqJiPHDTpEgDcPgT7PkwUu7nBnEfr/HhWM
	 biOWb9PYjl1N/U+P+mm4xV6NNit+3N4nZ78DaL/JiVgfhfkWgFrQ2cY1e4o+YsbTKXG75
	 nVoXBowU9/Xy2w4NZu/BzIHlIMgMBvune8ZtAOevyUMXpEOD2jueGRvhj+94Y4MkNhNo8
	 hv+J8vYU7AcfUUp4RZx6vuds76+oS4mTac5T2qZ2PVeOEZWvbOGWkiRsv2vwAsm03lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6OD1DFWKfavKYy6JfsZq9qTvHLipeUvKDVbv3zrRwA0=;
	b=4wnnyd4CumZqXloYObp0rTIrXlA27xl0m2rfBEM7+AJtM23GRJ18sc7nFPsriYUbf7ZJ
	 MyYTdHvOtFRDoF3jvU6BpMoAelj6f9d/1fbWgT2ISYmiBD0xVhqqV55RYIvOvmS3fdQRQ
	 AvtI6MaKsXG+rtYKd0F+h5ImA/Uhh5YlOOhrx4+ZSIIXtNAzF/JaBoewlFG/huI/BSHOr
	 qdRXmue/eNMj+o6MDXQlzAi2TfyCRLz8bEjr/UgZ9Gj1L/z4D5m6c8kPYLGne6UQKFFLE
	 VsHhHsDBGp4zZscQt/iLhYdrGIIq43fxFhifuAqhscy/sSoxlP6Pr7ue++AlsH1Ohew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5GIDC1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF889606A322;
	Fri,  4 Dec 2026 10:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5GIDC1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449441F00897;
	Fri,  4 Dec 2026 10:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380041;
	bh=6OD1DFWKfavKYy6JfsZq9qTvHLipeUvKDVbv3zrRwA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x5GIDC1SCR+Hueu7kaz1tUlhziF7xw/o8KN72nTdN75CVWq5UVzwC0v9aQ5t2EDd8
	 FOFPVaIR69dbGQWeuePAI4RsNWmJzpNAhIs2pc6JYJaQufTcoIhIGDlmk1LEmwSHQQ
	 BbrlYs3YZW8sZmJCiijSAERze1OkqfaE+ukQRe3w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 103/742] s390/cert_store: Hold keyring->sem while reading the keyring
Date: Fri,  4 Dec 2026 18:59:27 +0900
Message-ID: <20261204100637.870237825@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index dc1992a675dee..7c8f694731bef 100644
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
@@ -320,13 +321,17 @@ static int invalidate_keyring_keys(struct key *keyring)
 	struct key *current_key;
 	int rc;
 
-	keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
-	num_keys = keyring_payload_len / sizeof(key_serial_t);
-	key_array = kzalloc_objs(key_serial_t, num_keys);
-	if (!key_array)
-		return -ENOMEM;
+	scoped_guard(rwsem_read, &keyring->sem) {
+		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
+		num_keys = keyring_payload_len / sizeof(key_serial_t);
+
+		key_array = kzalloc_objs(key_serial_t, num_keys);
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



