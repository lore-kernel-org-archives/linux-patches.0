Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385531;
	b=xyHYnM0kIuP+Cyx/ly/cFAScBmrQv/fQN2ARB5GMMYD1CrdHAXQLmk95Ur2bOd+qAral
	 8w/Q0jovue4U7ZYI1XHKMNM5hZBuipIODOaFdkINZx26RndPh89PzOUw9Tkncve16VRT4
	 cLVyGVoGlfKAOWf17Iz5g7OgEGaS9Swxqyh9zgxymVnH7MWS1nVO3vVLaVweksuyszXFB
	 4svrMg6kP7a/7Zj7ENwyblKZR8KFGckJ525LOY8TIByn6sPhjRYdnUlYQ7gFGmkNfbPOi
	 EvhtHK1jjxT7j3HH10JwuqKBXIm6I8fdbiStLI07tO3JrGwN2erXpWwIhcDC36VoGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=36GDXjq36PtnBjeOADHkrcpLYR/6f7HtSvJK9IhDsio=;
	b=nwoDiDqA8B/NHp1uuPpE2x02IMhQqYR84nU9mvtHnyL0AIgev6NF0fPKzZ+yoYa3y5vc
	 K7SA+ggaijiixPDOkKjD9XGZln5NPsGdGYM/TE6mPlkUHMF4eUBUbPesroUB7nlAeo9h/
	 7ARQX3iJhv9iKtU6yd0kMaWwKRXA2x7VTNWTt9aB5dyNjA/pffvO7nQ9oSaoDCfe4rfIn
	 iKfBIBLZqhxxs9Z52mwKpmLJ/fMwheywpoKjnX3rSPwjkUL9lFSXrfXVCYQkLAHex7Uum
	 V0R1rdyLpRgsj8QbMauzwkmbh5DMew7wh+gZa2+vJuVkXEq9/YpdVFIAZmYN/0hCUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bx23a1jZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34216606A32C;
	Fri,  4 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bx23a1jZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927351F000C2;
	Fri,  4 Dec 2026 11:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385531;
	bh=36GDXjq36PtnBjeOADHkrcpLYR/6f7HtSvJK9IhDsio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bx23a1jZGgp6GGh/xYzRlm8fXseLzFlwBvl93Ru/Ia+P4CxvpKqfhd/PHPQeNKC9D
	 I+BH9CiPE49+3x05sLC1pIDY7LA4nKpJ7IHD7/s1b8pj/wpdI2xi+Rr3gnXNmmZD8k
	 Veukh34PdbQdz9bP2SItHY6aTtHHXN2cCTEGENSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 0549/1167] tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path
Date: Fri,  4 Dec 2026 18:59:36 +0900
Message-ID: <20261204100716.356417651@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

commit 03fcb358249dc715124b3616f814ea0ecc6ec36c upstream.

When devm_add_action() returns an error, tpm_read_log_acpi() clears
log->bios_event_log unnecessarily to NULL before calling
tpm_bios_log_free(), and it would lead to a memory leak of the
allocated log buffer.

Fix it by simply jumping to the err.

Cc: stable@vger.kernel.org # v6.18+
Fixes: a3a860bc0fd6 ("tpm: Change to kvalloc() in eventlog/acpi.c")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261109173756.742248-1-tiwai@suse.de
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/char/tpm/eventlog/acpi.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

--- a/drivers/char/tpm/eventlog/acpi.c
+++ b/drivers/char/tpm/eventlog/acpi.c
@@ -168,10 +168,8 @@ int tpm_read_log_acpi(struct tpm_chip *c
 	}
 
 	ret = devm_add_action(&chip->dev, tpm_bios_log_free, log->bios_event_log);
-	if (ret) {
-		log->bios_event_log = NULL;
+	if (ret)
 		goto err;
-	}
 
 	return format;
 


