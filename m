Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380069;
	b=tEICxG3+hDzCuauQ23kbbBlQbPHd3yhDPTAt0ZcZTX2ooPOcdgEBuCgcQvotBX6SpZ/d
	 9tWAN9kSRdJelJP8H2A4GNCpwtBLfc7L/xaxC6Ow2+d3LDh6hXvqabF7KLnVKGqFb0W/M
	 ZjkD1vZAJbktwlzxTVxK7FtIKSs2RmTA1Dbl6ergmryd/Zr9W6JudoGqdNbD+xpTA7UxF
	 brmsddBNxwVqGKbuxl7QE2Z9X+7Pgi+HLJZ6vQuDW6YnYzuxlEKlNrgXBzHgGl6qSgE84
	 6EqtgJ41U3O+YsEzQE3BhSrKTpbGR29HT2CpZc3xOF4T3ENvUSScaK8+leu5EuflSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oyW9lROaUOZTrUE+Pb1jfmt/Y+GpC3EA+chlFJewAyY=;
	b=0OvAAbA7zybnzoR6XeiAqvIvMPOTsypMXU/aYdd8BdGzAPgELR6az72AXYs2eO+lYXEd
	 wfTPrhNk9jnOZAYsqLlNJvCXoHkfd71CYqa/cKm8heGmZMtTZ4efzvzgq+bsDg/iuknB8
	 W32u8Jfgfb1XvE1ZvDAZeoRqRbgplu2IQh/nrvvSjdZuIttuU3aXl32IvSuuKIwGp5mDJ
	 XQHlxKe31NutOFpk6L9ZDN0Z4G6hl4bn0BmTL2RU+2KnvHU0l4GFDoVH994b4e+VJy87y
	 oLPd2pxcPwd35kfW+n9WkKgW+LliB8iBj7kNoAE7eeLcsa4Z29Pa9eoCHP3Xvj/W6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wv+VRfqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586BF606A322;
	Fri,  4 Dec 2026 10:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wv+VRfqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4781F000CE;
	Fri,  4 Dec 2026 10:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380069;
	bh=oyW9lROaUOZTrUE+Pb1jfmt/Y+GpC3EA+chlFJewAyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wv+VRfqEat5IaHADWCuPbpSu52fNMO5NYvu2EGaIrkgWwy/w3i1cQwxfG/0m3Sycf
	 QQZ9jN8Mgfbz1tW/llQWAiSbYtGTWknNk80WDdmeweNzFnSNJiMgIwMV0vrFt71oRD
	 VjWT5t2Egh2CX5x01S2F/2gAbWMSrCKxzkjz6yUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 113/742] s390/cert_store: Do not search the process keyrings for the cert_store keyring
Date: Fri,  4 Dec 2026 18:59:37 +0900
Message-ID: <20261204100638.135218618@linuxfoundation.org>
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

[ Upstream commit 5ac71bb84e34337d7be280d2c06ff9cae77b7bcf ]

find_cs_keyring() first searches the user session keyring for the
cert_store keyring, and falls back to request_key(), which searches the
thread, process and session keyrings of the calling task. Any keyring
named "cert_store" found this way is accepted.

cleanup_cs_keys() then invalidates and unlinks all of its keys, and
clears and invalidates the keyring itself, without checking permissions.
If the refresh is triggered by a task which inherited a session keyring
that contains a keyring named "cert_store" not created by this code, this
keyring and its keys are destroyed.

create_cs_keyring() always links the keyring into the user session
keyring, so the first search is sufficient. Remove the request_key()
fallback.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 789edf58fa2cb..1014f62b82a0a 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -360,7 +360,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 
 static struct key *find_cs_keyring(void)
 {
-	struct key *cs_keyring, *us_keyring;
+	struct key *us_keyring;
 	key_ref_t cs_keyring_ref;
 
 	us_keyring = get_user_session_keyring();
@@ -373,11 +373,7 @@ static struct key *find_cs_keyring(void)
 		if (!IS_ERR(cs_keyring_ref))
 			return key_ref_to_ptr(cs_keyring_ref);
 	}
-	/* Search default locations: thread, process, session keyrings */
-	cs_keyring = request_key(&key_type_keyring, CERT_STORE_KEYRING_NAME, NULL);
-	if (IS_ERR(cs_keyring))
-		return NULL;
-	return cs_keyring;
+	return NULL;
 }
 
 static void cleanup_cs_keys(void)
-- 
2.53.0



