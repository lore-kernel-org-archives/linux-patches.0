Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380048;
	b=rumVbF2I1oRhH+3M+lDNms/Nhf0F414Hu8tcVzwXflUw8j5C+ye7Sk0//ybN7r3dSqUZ
	 l4oTue0IdbkiuehHTD8CYDJ4HKB4/aD3pYfMiD7dM+DqtQjKnvxYS51hgs1GcjvIab1gu
	 5+56a8y/cmB52c0q7tTCb0s8iHQqsiufVdY39UsOr9aSusAmaCdY4Vt7iXDfqe+jhjjnv
	 6dF1a+v/vTqA5kRW8UntLClCa8KZ1zygQaQ7+0WvTTk7c179xLSmROxXwOynvCFw+Fqa/
	 sNJ/QsA19F6lCAQpqnXWsCwV4DXT8QVwYqJ13kHb4U7qLlrlGrHg/Y66hjh4s0tiJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4vXgQxaqy4h4CSeMexUC7e5LFJfWvCSeF6rgrKl2bU4=;
	b=jtMjjVJlM0ZoPKR4sOd0n7qkS1MEWMEpfFMqi4bn99Ocs8RaVO/8+4YaXa6APJZwxMWJ
	 jq4tw2nHr5KNyNtsUlGuTEUdyJpP4NlHYPj/yhUvkiTBI6/hdiPlbSrKGujzUVuOZqBt0
	 piHQB1E5xKHaZf1s4tal4kYM8itNLy1N9t9N/zsaXN5W6ft3zynkrG63mT72DLs8jKR5C
	 1TdtXfxKhQZtpOxFZr0+WiSN+MNuwL44gZ3hwwNCdeZQXyipRGNYMvGaG3Ytr3HLvajGQ
	 xehXaQlectJPs4FyRtV0uJUoj2t9ZTqJHq5di+ohMDLAB/NKC72LmrpBk8I0XdYA39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="p4AaPB/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F487606A322;
	Fri,  4 Dec 2026 10:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p4AaPB/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1D61F000C2;
	Fri,  4 Dec 2026 10:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380048;
	bh=4vXgQxaqy4h4CSeMexUC7e5LFJfWvCSeF6rgrKl2bU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p4AaPB/Vw016jMIGOCXe1igNJwDm589nomo+F5qB/jG5jJP9SnK4BHowbGgJD7Dap
	 9DcjdDlJBTjEpHNiyL9++/fBgyYuvDFJFBwtAkWQPW6p3h182GKiw+LO2A2fKwQ5cj
	 4uCaPko5e7jN7TTyh+OMmq6JPdPj+0xhsFbJj5XI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 106/742] s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
Date: Fri,  4 Dec 2026 18:59:30 +0900
Message-ID: <20261204100637.953377911@linuxfoundation.org>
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

[ Upstream commit 2a102f513a68ef6771e1cf107c7f98985686ad71 ]

keyring->sem is released after writing the key serial numbers into
key_array. Keys corresponding to those serial numbers may have been
removed before key_lookup() is called.

Therefore check the return code of key_lookup() before dereferencing it.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index e00d8766ffe1f..87aced367a61f 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -339,8 +339,11 @@ static int invalidate_keyring_keys(struct key *keyring)
 		goto out;
 	}
 
+	rc = 0;
 	for (key_index = 0; key_index < num_keys; key_index++) {
 		current_key = key_lookup(key_array[key_index]);
+		if (IS_ERR(current_key))
+			continue;
 		pr_dbf_msg("Invalidating key %08x", current_key->serial);
 
 		key_invalidate(current_key);
-- 
2.53.0



