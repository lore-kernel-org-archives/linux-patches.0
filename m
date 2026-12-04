Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383442;
	b=VmyRLk71cmibZ6pirvg4XpN7w/mqDKLp5K78DU9wUDCdG/JfEe71NxdNnFLVcraOjgjy
	 0k+omRg3Y3nJoThBloNBCuEKleA5zHYVTzGyWyqj0OMkHNSUolzR7aZZTczWI2Cclm9mI
	 dEy/FK8h2tXEqTgz3wOEtnXWgqWzst3T4+USAYQMks2d56Wm69QxAphV7OW6/9wsL7lC6
	 0q/3lvgxj05heINjOUdf/bVB4kgLeNuSdqYlTSrP3YSK+oZZVEJBq1eiAYhoj+u9C/rh2
	 /FXC3Lp2M0lWr0VD9symb/q4cgX04jW20VQsq8AVOpBvTGE+kWRH9gmlzpnrZoW2I/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58xvogU8gWvjuS5yigd6P7bFJ0gakKF9TIKeu5BUVkE=;
	b=f8ylDld56/qvRxM36QP7tUVBwkID1mjuXfZ+hI0d3pq2q9JFVdo9vGJaV9wS4R60AEEN
	 aV0G0R1l41qyqS2JLBeWClIDdsx3JkdNR0u+Q5qjMw4/tgtpqUSN7U4vtFL/DslvVTSob
	 6EfJG5Toc9ECiUrCbFyUNfg1zIUWuqqKA6We7+rannc6W5RxaKREitwKs4QsbmuQ/CIsB
	 9jvTjYjTZbTnO0e6U00iMp+A6dzAdMewe5G8xr4MTSZUmF05DmWIFKuNlwUrp3UL+NNgA
	 313G7mNn9fgkYpDZ88W3e8h+K609C6PbD8nd8UKMCqEu+a0owv5wJsgpgraJG9fN8Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9Enkppz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D29A60A2605;
	Fri,  4 Dec 2026 11:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9Enkppz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6F21F00897;
	Fri,  4 Dec 2026 11:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383442;
	bh=58xvogU8gWvjuS5yigd6P7bFJ0gakKF9TIKeu5BUVkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9EnkppzZo1M5PZPsU4HdYaAjIyKij4/WE7uTCo/fblpZ8nmIDc4M1q9rdsUe/uqD
	 PxUCI+wDNtOCUXfgDnoDJy1Z1cpn8EFLvf8zSfP951YF77/CLkZpIeWL5g7+JUpmEj
	 2KBDjUrqPiuKrxFVOOG46lBidVYWhx4HQzzmVMIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 180/555] s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
Date: Fri,  4 Dec 2026 19:03:43 +0900
Message-ID: <20261204100615.041065115@linuxfoundation.org>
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

[ Upstream commit 1a58d930c82fcaf3a6a9e9daf21c7ae9ee088d7e ]

The local variable cs_keyring in create_cs_keyring() never reuses its
assigned value, therefore remove the static specifier. Callers are
serialized by cs_refresh_lock, so this does not fix a bug.

Even though this is not a bug fix, this contains a Fixes tag since other
commits require this as a prereq.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 11a587a40b283..51dd2b2cbe6e2 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -394,7 +394,7 @@ static void cleanup_cs_keys(void)
 
 static struct key *create_cs_keyring(void)
 {
-	static struct key *cs_keyring;
+	struct key *cs_keyring;
 
 	/* Cleanup previous cs_keyring and all associated keys if any. */
 	cleanup_cs_keys();
-- 
2.53.0



