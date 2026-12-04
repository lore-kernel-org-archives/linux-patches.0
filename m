Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381450;
	b=nsNbmwB+Q/Am53tDuflvsilsOj7hmdS0/xvYFOLBCZJh+0XbwjHK+WLPycyREYlllxRt
	 tLGWMSdA7ikRhc19sDystGaqRevCArEvGWYHgu8PyQAFLxkCtE3ifXLefwxcsPtuBRUCm
	 XV/8ZwPqdgT20iHtjcRxyFeZM0J9L2zTCMRxrSuXmD5gWSOpvAXeg5z0EWh9kTUHpmHEt
	 lzjc4jff5F7FcEYkvo/A3CwXnrbTIXSPLZo1SRPhOXoY1yXNA5kyllO+hVwObL+nl7dBH
	 csFQ8XbbdPgoOIAd/Z+XqgpzsDGPPf2SLjfIrpxhWrUKwK+AbvXPc75stH9iiFgJfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yE8+NQpHX70uspQkB3O4dGYHb/adHbJuVT4bsEWwyNc=;
	b=IBX+0fhgSFzpiW0LjqVcfiui56Be1dZtZXZzP7VV844tz+ZkAIw7p7mgVJl7VGYne7WN
	 tHZh3mms7GppUbGI0UKRzS6z8hgBPi7Kt2nK58aOPrzuklMaAOSZqyvIOmZZNITR1a/UI
	 4pR6HYr3QHvoqBcJLJH7yHOlOSDT1Lp9hsiQPf4ebVVsDo7uxF639X98hO5SU0AAGilod
	 6xhdvQ7aMx4IURSebUivitZss2cel8+DZzTdXuVqnCNf1/VnQCgqCfcAZIMPIRS37FEq7
	 8R0iMF2/ZQ8TQ8vHfF/Y9XKMQmBUSviW7TfOU/brs1xmvUGT2TET/U5jNqOtnaIAttQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AEEgUvQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF9C606A32F;
	Fri,  4 Dec 2026 10:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AEEgUvQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FCB31F000CE;
	Fri,  4 Dec 2026 10:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381450;
	bh=yE8+NQpHX70uspQkB3O4dGYHb/adHbJuVT4bsEWwyNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AEEgUvQ7KgOYbQx5txV8rPO27r+kHjGVQocvGKZPM7NlLwVG8A4/uRUptVDv+xsni
	 Zrx/4BnxgofhaqVjgzblWXL7WkP6KSMHrNji6oUw/6skA+4mid7kQGXn7z4RdLSKya
	 c86ESHJEV+OZbTWF9z4IBe7pY2/EyCcEK8W1kKoQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 7.3 710/742] KEYS: trusted: Update static calls before init
Date: Fri,  4 Dec 2026 19:09:34 +0900
Message-ID: <20261204100653.936411955@linuxfoundation.org>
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
@@ -373,14 +373,19 @@ static int __init init_trusted(void)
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


