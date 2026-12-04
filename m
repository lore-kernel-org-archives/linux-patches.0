Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383453;
	b=hT8KuYWGvjQDPn5C7QuOcrvCnAo2URZ4Z/8h8pINQzccpm+BvSyy3SjK6ZcWi6+2P8HI
	 FsyJ+vs9HwqHHPwKT7fBlbB37ffJf8oAhpKl2bOMbC6UuMRQ9rLDB7nGhkpMynf6XQ5PO
	 EXcCoH3CAfrBy6UqPs+dN6uvH8SRSqX0lTE4+DK9jpw4ADzFpuNTwGAp/TzPBdkYO2ncy
	 D8h4tWyFIF/dbBfApXCC5pYOnllx4dCk+QNAbVdCZQEsvdmg3a4H0QBjdG/AgUoyzWUlh
	 kYNNgke6BDsyEH3isrpSDfYT0PCIGFonxIW6ozgX1grNlqf+cKFvs1R7BgrY4QoeHcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKoU2bwyqX/jdyuTgFqXXpLtfn/Us1sNY+hieeNvZCY=;
	b=MXeaZjVpt4XGS6+iuDazRNys9clkcafRb+o/hrmsLBx69KlKfF37h0AZ5F1oCJ+JuH6b
	 Njfn66YIULj6reF/A1slUhVW6yo4b3r7OZ2D+AlaNjcw5PDrOjPA4ibUH/7X0YZ/W47EZ
	 0sTYIUx/V4ouJW+9cA27X2qGd7S+vezffjwaORDmezAWlkkMfF5EOwyPSPDWYkGhxy1nD
	 r2FIgXpwjVrI7EQir+6rEM1j3QTlJ0a1WLkU5s1b1OG/SN4+oUWEjIKOrXEfC58FRYh35
	 9Z53zG97iEZEjYiwbZLcg5RKN9WrP42kA7qAlqxZKkTjXV3nIuiuhapkrF8uW8IiGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yFMadbwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA324606A33F;
	Fri,  4 Dec 2026 11:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yFMadbwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90721F000C2;
	Fri,  4 Dec 2026 11:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383453;
	bh=DKoU2bwyqX/jdyuTgFqXXpLtfn/Us1sNY+hieeNvZCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yFMadbwzx8lWtWK/xmCingNOX6zp+PCB2WzdeBNedm2AuNceoR/CdsHe4FhtZ1GCZ
	 lXhwOggbXOQl+nfuBG0uCqHfQjyDi2xULCl/E+jWTKYy+apsu3v69JnQwL+HcGclWV
	 UWi5lMxlpDvD4+eSV7W3Y2vqxfgg2p02HuvAC1u4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 182/555] s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
Date: Fri,  4 Dec 2026 19:03:45 +0900
Message-ID: <20261204100615.113518257@linuxfoundation.org>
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

[ Upstream commit aa7ee9e9cf17fcc7b0af55424aba6f0abd065fa7 ]

get_user_session_keyring() drops the reference of the looked up keyring
before returning it. Callers therefore use the keyring without holding a
reference.

Return the keyring with the reference and let callers drop the reference.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index b81338e530e94..638095367c8bc 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -307,7 +307,6 @@ static struct key *get_user_session_keyring(void)
 			   PTR_ERR(us_keyring_ref));
 		return ERR_PTR(-ENOKEY);
 	}
-	key_ref_put(us_keyring_ref);
 	return key_ref_to_ptr(us_keyring_ref);
 }
 
@@ -363,6 +362,7 @@ static struct key *find_cs_keyring(void)
 						&key_type_keyring,
 						CERT_STORE_KEYRING_NAME,
 						false);
+		key_put(us_keyring);
 		if (!IS_ERR(cs_keyring_ref))
 			return key_ref_to_ptr(cs_keyring_ref);
 	}
@@ -392,8 +392,10 @@ static void cleanup_cs_keys(void)
 	keyring_clear(cs_keyring);
 	key_invalidate(cs_keyring);
 	us_keyring = get_user_session_keyring();
-	if (!IS_ERR(us_keyring))
+	if (!IS_ERR(us_keyring)) {
 		key_unlink(us_keyring, cs_keyring);
+		key_put(us_keyring);
+	}
 	key_put(cs_keyring);
 }
 
@@ -411,6 +413,7 @@ static struct key *create_cs_keyring(void)
 				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
 				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
 				   NULL, us_keyring);
+	key_put(us_keyring);
 	if (IS_ERR(cs_keyring)) {
 		pr_dbf_msg("Can't allocate cert_store keyring");
 		return NULL;
-- 
2.53.0



