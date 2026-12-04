Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381751;
	b=FgYyluFHzKRZxosh3c5Pic93jraYfhF+38MAZSXtpWbsAywmcgR9IYDu3+mB42zeZbJw
	 GOaWhVH18+C5SCQXPZP28H/NxBhg9XVMnHN/+ejo4Nrt+X2YGsyyuilg3bhTRLShpBQpJ
	 JjSyk2iGnZ4sY8lU9JsrX3pDc90atqNjygKN3V/ICYR2WWFiocL4Qw52gxB24Qo6ZfN6w
	 C2BFgVu0mMfYXZX0vfzOFjEufFEJGguFfi3w4jpvRlYqjSIVNgsCDgDlPQQOuwC7TxxPH
	 fWpH51f5E6AT5pEnZrbib4TNl3846alDbSxa8kmaYiS3xsFFQBmUf2/v2lqttxtcOXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fPgihGJFse+sVXi1Ht56oYCbV6bPL2sTByA233qJb9w=;
	b=bb6+ZAFMBJbq88cAnr1a7v/38L6oYJlTx2yrYJNofvWMXqigqd/4gimylUp7agUuXVhR
	 DEx4HbrWKMYSMDSqmspevmsg08leFxLkb/NfseoDMOzQzMHKieFnvrF5NtWOqaFENwypU
	 03FZJTuW0CPzQrCv8fO+FGc4urb9ANGAZaq7w5y94kr3zZiYtooDEQDerd71Vk0aJhaGr
	 W8kk+mhEUul0A8jjKPv57gG8ttx0fYJ6n/twcsp7uwLP6JMT9V9WXo3/y1PsKtCVz7jzn
	 dqpNgApwSSFl3ibWmD/nJrngSdEgZ4emjFQ5ShcDd576AbnGngF3F6ulxtBVJH/UIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhH0oZ7k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834FF606A333;
	Fri,  4 Dec 2026 10:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhH0oZ7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6001F000C2;
	Fri,  4 Dec 2026 10:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381751;
	bh=fPgihGJFse+sVXi1Ht56oYCbV6bPL2sTByA233qJb9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vhH0oZ7ktpa0jOJjtZ/p7iSQhEAXSdCycI5ySsUo0Qi1sbLwwrmSzMTQaA7d0kpoo
	 2Yvzv41pzhDcMNcURcZRL03Neck3+Rf9aMN436Nj9QHh/J33WqIPcgHNcdp7P8ZwdJ
	 mib0bSUEM80FhY+pEpN1lBD1ZK1Ksu2mC2DFichg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 159/703] s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
Date: Fri,  4 Dec 2026 19:00:58 +0900
Message-ID: <20261204100632.121549906@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index d96b234204fd5..cf1c3e7f7608e 100644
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



