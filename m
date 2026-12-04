Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386889;
	b=R1K6i9VTCCU3nQX9O2ozsrmUiw4Mr2LrYagRUuvyLpy9UvpLzuKJ+6+r2YhsniAaNAFC
	 gSpeQITEHs5q2HLGSBTRBm/N6t74l53G8AF84+axb6MN1HJaCoChl6GwfIAWdf/G2shjx
	 cW18UTARM+a7pB5G5jwFKg57shOlOIHSeXDhhiZaAociwGPNc5M5igoMtU2CF3Lw/gXNr
	 PMQc3aPZ8hZf7uporN4nSfp9OWaxUDLEAyIWfPvRgvngITK8kUHGDI9vKGpTPS1NBKV88
	 pp7kL14zJbkzFbt0dGlvE9T53HSMbhz/1rdkl5UU5MJ5Xk7Var4Yb/RUZIooXmSUKag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q75e6mWDar0Nisyc+6tTaawsWYiH3Ms5RG7q/KcLVEw=;
	b=p2mZHIeaBlSXQmf9p9KeEusex2vfDqeGcoKOoLhhnQZsfnaA7eyGhICEUb0LBaDTceNk
	 9yrIhOaLwTpkQLBT577/w7luU1wDvS9sytwKb7sJcm4FXNFBY4HkgCDm4VxI3IJEtc7KT
	 Rr7XsRtejZ55MLfqF4bYSb4MtKBbqumGJvLswACzYwHCOf+RgfAyoWhyTYMJlw7fYmQUQ
	 3E9r9RPTtdeFlVDoAn/dmCQvD3DREQ8WptxM4MLjjLXVKjwUqwzXRZVBIn5B/trRpNlte
	 9+EHkyxp++VnOXMmi8O9fFeJx65OfwQW7fbihdLM4R4ewSohoWzPW7Lpy8YH9qBqGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VbbfyFWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5321C606A330;
	Fri,  4 Dec 2026 12:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VbbfyFWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C293F1F00937;
	Fri,  4 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386889;
	bh=q75e6mWDar0Nisyc+6tTaawsWYiH3Ms5RG7q/KcLVEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VbbfyFWFO0BY8ltMHHNhKHNgszlBgAwbJDARClU9Or4jajIGpYjtOE2L7Mlv6RgT1
	 vMQerdHZ/34MyCneFBDAvljCgF/0jKRYeqgvg87TkMVVoMRS7pYmTOnnQzG0qUGIhg
	 FdVXPyKA8yxsU37WwT2pJoIA5RI1CyjwiZN+tLmA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 1154/1167] KEYS: trusted: Update static calls before init
Date: Fri,  4 Dec 2026 19:09:41 +0900
Message-ID: <20261204100732.246932661@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

commit f8b462c497549e9991299156ed0e019eae8524f1 upstream.

Given that the static calls are updated only after ->init() returns, an
added trusted key can race with the callback initializations. This can
ultimately lead into null dereference as static_call() is used unchecked.

Address the bug by updating the static calls before invoking ->init(), and
roll back on failure.

Cc: stable@vger.kernel.org # v5.15+
Fixes: 31de287345f4 ("KEYS: trusted: Rollback init_trusted() consistently")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/trusted-keys/trusted_core.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -358,14 +358,19 @@ static int __init init_trusted(void)
 		if (!get_random)
 			get_random = kernel_get_random;
 
+		static_call_update(trusted_key_seal, trusted_key_sources[i].ops->seal);
+		static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
+		static_call_update(trusted_key_get_random, get_random);
+		migratable = trusted_key_sources[i].ops->migratable;
+
 		ret = trusted_key_sources[i].ops->init();
 		if (!ret) {
-			static_call_update(trusted_key_seal, trusted_key_sources[i].ops->seal);
-			static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
-			static_call_update(trusted_key_get_random, get_random);
-
 			trusted_key_exit = trusted_key_sources[i].ops->exit;
-			migratable = trusted_key_sources[i].ops->migratable;
+		} else {
+			static_call_update(trusted_key_seal, NULL);
+			static_call_update(trusted_key_unseal, NULL);
+			static_call_update(trusted_key_get_random, NULL);
+			migratable = 0;
 		}
 
 		if (!ret || ret != -ENODEV)


