Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435076;
	b=LIde6+jqkbxqgVlZb+v4JU/xctVHHb6KtzSgPSXtj3wsahWTHxm6fIVTEij1lgiAhBlD
	 /46AdfkG4OlOiLBHms0mMI5lXFG8ZTEaOONQgL0IEhVfnxFOCiFQ4hQOMcZ5VnsYhWAW4
	 ddsmA0dN2WRMNrJua4/ryu/GGmyEBflmMlnI26ZrRoxhc0NA5qMh+ze5tr7Yf5+9kefkz
	 aADKzwHHLsSSlwD/o/Tpv7tphdqx4Cl5Feep2e+YADnXYf3Rm7ec0Pvy5UD0lAtrN7a3m
	 Y1xwGloFfEtTojRR0CsLrRZQEuedkhccNAtstcs6t/Cz3RpG+Rj5qyQfXRIVY5ic07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=69AxEaEK5cW6YmrriUm77cE67F89hPSM0T6mh+x4eLs=;
	b=Z7Ia17UMDJ1EWsecdlj0T2Ge3+1TKvwyIFPHqzNoMInVRb5DTtcKleqpUtV3iNnl2CJc
	 J8eAvpa8opTzgcwn6VqB+yTnE43+l0m9j/AKDTCbt0HSfml4oGvB3Y0HlNtVjVpQHMoSh
	 2swwJmKrinK9TPgl1AgmA02o7EPzZK42R5+cyeHSAf8iPhBuhp+5abok5elyidYZZQm39
	 0QgepkCUQ0VQFeKsJvumsew6ONiIaLt6rxxeyf7ptFbryI6lh5KtCwqhN1OtZKbRdTc91
	 8jZZhtXs4wxa+n9l1w91wuwsOUnOE8masN2UWo+o4DwFyscfwM6lK6j/ihIF29wPmUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDEKvyzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56597606A320;
	Wed, 16 Dec 2026 15:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDEKvyzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30FF1F00936;
	Wed, 16 Dec 2026 15:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435076;
	bh=69AxEaEK5cW6YmrriUm77cE67F89hPSM0T6mh+x4eLs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDEKvyzS7UYeO2+VkewuKzT+027gBFLQwtMX7YoBQr+7tEPc4UJjmydqKLu9G9cYs
	 Leo4/TsVROfzvzKzq2GGMMOiH1fbqhj1eIKIRKO/fT4006ZZN37TI6RyW4sk/3CZTn
	 WHZUjUV7rr1kGBqafxvrPGaYK3JoNviCUWwuPhI4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zhangchujun <zhangchujun@cmss.chinamobile.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 7.3 0570/1124] efivarfs: fix off-by-one in efivar_validate() variable name matching
Date: Wed, 16 Dec 2026 15:45:11 +0100
Message-ID: <20261216145356.827152508@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: zhangchujun <zhangchujun@cmss.chinamobile.com>

commit 044f27a852ba0658da793f9a45feb9474974674a upstream.

efivar_validate() passes utf8_size + 1 to variable_matches(),
including the terminating NUL in the name length. However,
variable_matches() expects the number of non-NUL characters.

As a result, exact-name entries in variable_validate[] fail to
match, causing some variables to use the wrong validator or
bypass their intended validation.

Fixes: 630ba0cc7a6d ("efi: Fix out-of-bounds read in variable_matches()")
Cc: stable@vger.kernel.org
Signed-off-by: zhangchujun <zhangchujun@cmss.chinamobile.com>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/efivarfs/vars.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/efivarfs/vars.c
+++ b/fs/efivarfs/vars.c
@@ -274,7 +274,7 @@ efivar_validate(efi_guid_t vendor, efi_c
 		if (efi_guidcmp(vendor, variable_validate[i].vendor))
 			continue;
 
-		if (variable_matches(utf8_name, utf8_size+1, name, &match)) {
+		if (variable_matches(utf8_name, utf8_size, name, &match)) {
 			if (variable_validate[i].validate == NULL)
 				break;
 			kfree(utf8_name);


