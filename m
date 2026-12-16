Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443321;
	b=hHGAxWX8LoxzNRmfZfiauMGfkCwcOHLaEzIdze0QVLU+b2P2g8MmhW0PtOVgZybIE2bk
	 7PWnp5eFB5Ddo93GXFiF7lNC8Zi4EocAs2/S+tvGFJJwLjtPe6Gx/rucCLv9ZlZ9qU/mp
	 EH/uJTY8b12EqMzWzsQoGpzgophoYnXZfUZtH3c5eXdWoJ2ItfyyHTRM9Z9Sg6+ar9dQY
	 nrIpjPrE84nXlQ2aFTH+9CS8V+lHk2iPt0rvUeneNRK4kk3/DOUWEWmHC2GwKYauArKP0
	 QaHQaqPN/v9N3bum8tN46qrbDyMS7195+VnwCrtslJnVx3sWkt/ksz1fGT/NZuRSIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K+ZQf/6/XKAYPSvCSmyCr2yQIHgv5rgJX9x/6Lv5Cis=;
	b=Lo4Dwtno6fcB1WL5dxVP8WJ2EXd7vDxP8zEnZb2YX4NgRJTci/gBBvSrzK67wMClxkk+
	 mRPxKV//H001eBZYCbYSXcCogh0C10DOQPwW4oKijZPNJTABFAeI7PTG5f36vXT4gmXSG
	 syp/N2EG2ZJpQ/8QFVTKn3pOq2EZ/WgINFUFn90at1hmZ8wFcLnMYKOK+0VZZCa07PyN6
	 CZ9GLxa5WcCDnhWgr5IwRXivZPO/cKI0dZujCbba/MjRaojzGbHwR4DXA/E6NYRfm09qW
	 5I0TyrjOXq/fS/FPQMSHl9F8KAuUE1wr/i9mhs787CfdNJYvlRjur45RD0/Qe6POrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IsfkcTh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716F3606A31D;
	Wed, 16 Dec 2026 17:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IsfkcTh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B621F00936;
	Wed, 16 Dec 2026 17:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443321;
	bh=K+ZQf/6/XKAYPSvCSmyCr2yQIHgv5rgJX9x/6Lv5Cis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IsfkcTh3H8eb3YfGQtX2Ik4TDAJMqB3Yz9dJs91Yrm57rIbbNl/n6cospgtyGnKWE
	 qWo0iBjrB0xxcWFtbwjk7ZJDCh0rT3V+6INt4989f/3Ys7W9mszHszqaRuNEOmlN5m
	 lY8wcf2rL+WilDjcZJnI/r+u0nNjrTy7dcwNDcX0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.6 344/631] efi: efivars: Dont dereference NULL __efivars in efivar_lock()
Date: Wed, 16 Dec 2026 15:48:40 +0100
Message-ID: <20261216145303.251034438@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Ard Biesheuvel <ardb@kernel.org>

commit 8f8dc0d419fba286722611dae31119c48280c319 upstream.

efivar_lock() and efivar_trylock() check __efivars->ops after taking
efivars_lock, but __efivars itself is NULL whenever no efivars
implementation is registered.

That happens at runtime, not only before efivars is set up. For example,
tee_stmm_efi_probe() unregisters the generic efivars ops before
registering its own, and qcom_uefisecapp_remove() and gsmi_exit()
unregister efivars outright. A concurrent or subsequent efivarfs
access, or a write from a pstore backend that is still registered, then
dereferences a NULL pointer instead of failing with -ENODEV.

Check __efivars itself as well as __efivars->ops.

Fixes: 472831d4c4b2 ("efi: vars: Add thin wrapper around EFI get/set variable interface")
Cc: stable@vger.kernel.org
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firmware/efi/vars.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/firmware/efi/vars.c
+++ b/drivers/firmware/efi/vars.c
@@ -135,7 +135,7 @@ int efivar_lock(void)
 {
 	if (down_interruptible(&efivars_lock))
 		return -EINTR;
-	if (!__efivars->ops) {
+	if (!__efivars || !__efivars->ops) {
 		up(&efivars_lock);
 		return -ENODEV;
 	}
@@ -151,7 +151,7 @@ int efivar_trylock(void)
 {
 	if (down_trylock(&efivars_lock))
 		 return -EBUSY;
-	if (!__efivars->ops) {
+	if (!__efivars || !__efivars->ops) {
 		up(&efivars_lock);
 		return -ENODEV;
 	}


