Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383362;
	b=eNKrjf6FqvRAKBSAxx13tyeCM4YRSHLkODBwc0R1eNeYQBuj2uOsi20TvC9ZwywFxVoj
	 JDtLGuiXLU5Qjc7eyhhyAaxBGDSmfSPsAPN90lGOAaQOuPezqEl7uHW4wE4Rt6UGDVq5r
	 58VmxCYIX6HB/fRGkBbnER51LVuH909HTakGdOdh6HgvZfkYKO8nF8pA5g95tdHyuzlL5
	 Mx9n1bCi/hlbZjb6DyA7Vo3LHoT/rqH+xI3UCQyx97ijxP088vW5mkCTBC41+zwPZgJuH
	 fZA1OAP043AwnkqAhU8oBoSdsBdaO88eqjaUdo2cCSrvFoDk8XkPQs1WCwO5QwWKdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v8pCG0qodsp2Kl363grr3x/dbXDjXGGQFiyM6seI3/M=;
	b=WDcnzA+bgC9tE6PJrtEXYw8mzMNtgHbeALinib90YlIuMZqEOnvOhY67kMmRz8yuL9jm
	 hZFi3l4B0/bT2D7+oJ3PibSjyXjWwzva7lzCppOcoargFbl60Cy6bGEdYaTIGfS1VtWsV
	 TtoztaVhH8SrcivIVJyEv/A6f7ddE1ktw/oX8B6eOutPq/WKZ7UwZnZsITjuXD0Q5GrhT
	 qIGKuLgZ4ajZ+mOA6WqjbciqziI0tD9ipBZCVNm7JT/jAelo2TBxzTUG3HOQ5yHWrtLFe
	 GFsXxOhZAny36Cv89K1vFDndUQl91kcBPixRw++aaQUTNgnj03GukWShUZw1EQxTGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ToxQTfSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2799606A322;
	Fri,  4 Dec 2026 11:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ToxQTfSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E7D1F00897;
	Fri,  4 Dec 2026 11:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383361;
	bh=v8pCG0qodsp2Kl363grr3x/dbXDjXGGQFiyM6seI3/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ToxQTfSrQ6MEzN37vmTzuAI8f18SV4VgQjvbLveN0LVLSN/IpURn5HJmn4IEx65CS
	 bWF4KavhgUrIYcCC0103MdMge4YPulB7suRNDEx04rn6zpi6a1TCubfeQv7TcGk9Hp
	 nEHQiM2vv1byzeppyGz1SAq0bETdXEM09CBpdLsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 177/555] s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
Date: Fri,  4 Dec 2026 19:03:40 +0900
Message-ID: <20261204100614.934515972@linuxfoundation.org>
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
index bf983513dd333..4b54e57ad5e42 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -332,8 +332,11 @@ static int invalidate_keyring_keys(struct key *keyring)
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



