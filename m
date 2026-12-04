Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386216;
	b=1VffzsoOHZVjzFMQm4WF+WxAVJdKetamSPyg+6xhqGPcHLG9Q4Z/Lh+R8+2qi5Kz/GgF
	 A0wG1CMHYTrGzW66Bg3txDibxp0Xq0N7/Jdc1OFTG+h4dnDc0l9Few5w3yii2m95MFL7y
	 Rv1+byyHgBGaZHiXh+a193FocBRg9n2T1VRGGohxDPXoEC4qzTm4KSdZzSxqbLvuK0dqM
	 BRMYZ/zragw5GI93xoF4w00D/JH4g6RxkGlFKiuW4VN6MpD0rCAPss09Wggmf5mJS2Ygn
	 iagW0nzTe/C7HetQ4Ye8ZwOKBHvvll1m4XW+EnJTFkgeZsvmuZLZJHYlAwmi8xbg8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Okr2AepNwZnbtAseSC88bx/DQ2voZLijur7BZZY6VE=;
	b=eonnt3ywq6xceXofzbtL+zq2pdmBRNfwY1Mv/OxKnEWZMlpu+cc5I7uTOrStgusc/H9E
	 6zUPwPIBr1J+/qBllxAzHPkd1RaPNq1kCfLCw/d7t+RY2kEMDnSiafoVzj++NqROQvNJ3
	 NzMiSx3wCJC3yuJ4IoocG3JcfuX5pyzvSLEm0nsi8GuJAgOGqLdg7cSfNceZeaernAesf
	 oyOUT7Qs6Pj0cB/MfOdAPmZTgaCz4R+jiVBOrnScmzUbbjNtctHV82ldzP8kVhLrqrBQk
	 +xjDtA/PIkz0dChKuzNG882dB/PclHk9RpdN914f7jbjieHWub6ylXbi6RbN7WG1DRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+qtzYh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA4E606A32C;
	Fri,  4 Dec 2026 12:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+qtzYh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F47A1F00897;
	Fri,  4 Dec 2026 12:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386216;
	bh=/Okr2AepNwZnbtAseSC88bx/DQ2voZLijur7BZZY6VE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d+qtzYh6P3/P2besZjVvIc2MNq9YJ2oJedA3cJ0OcZZLCtw0EOXzpxKQrHq5LDOQp
	 hOEwTWrL+UW/bXSSt/54f9trjQDaMGz313QsJMOtCyMkVcdxRP1NwSJGx1HQyzwTvt
	 T5yIFBZ41L1MFdAbrd3FCs2UXCvd8ibTH9BeLZ70=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0874/1167] s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
Date: Fri,  4 Dec 2026 19:05:01 +0900
Message-ID: <20261204100724.921528628@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 92d377a611766f6ab7b9a63a530aa7bbd434abbb ]

find_cs_keyring() drops the refcount of cs_keyring before returning it.
Which means that callers operate on potentially already freed memory.

Let find_cs_keyring() return cs_keyring with a reference. Since
cleanup_cs_keys() now performs a balanced put via find_cs_keyring(),
remove the separate cleanup_cs_keyring error label in fill_cs_keyring()
and drop the reference unconditionally instead.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index ae5510780f9bf..bd8ca51bc478b 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -359,17 +359,13 @@ static struct key *find_cs_keyring(void)
 	cs_keyring_ref = keyring_search(make_key_ref(get_user_session_keyring(), true),
 					&key_type_keyring, CERT_STORE_KEYRING_NAME,
 					false);
-	if (!IS_ERR(cs_keyring_ref)) {
-		cs_keyring = key_ref_to_ptr(cs_keyring_ref);
-		key_ref_put(cs_keyring_ref);
-		goto found;
-	}
+	if (!IS_ERR(cs_keyring_ref))
+		return key_ref_to_ptr(cs_keyring_ref);
+
 	/* Search default locations: thread, process, session keyrings */
 	cs_keyring = request_key(&key_type_keyring, CERT_STORE_KEYRING_NAME, NULL);
 	if (IS_ERR(cs_keyring))
 		return NULL;
-	key_put(cs_keyring);
-found:
 	return cs_keyring;
 }
 
@@ -712,14 +708,12 @@ static int fill_cs_keyring(void)
 		goto cleanup_keys;
 
 	rc = add_certificates_to_keyring(vcssb, cs_keyring);
+	key_put(cs_keyring);
 	if (rc)
-		goto cleanup_cs_keyring;
+		goto cleanup_keys;
 
-	key_put(cs_keyring);
 	goto out;
 
-cleanup_cs_keyring:
-	key_put(cs_keyring);
 cleanup_keys:
 	cleanup_cs_keys();
 out:
-- 
2.53.0



