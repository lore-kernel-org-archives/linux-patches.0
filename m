Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435070;
	b=xv+8C6jcQZEstCyHovtWWMYtyZ9l0Aox11+Z58pbP+z6pnft362ByJgnpQDGFxj2m6Kb
	 bh2CkwHRjoalzq/EoXfZeep1HvGdj5KfONDGsbUJYluHv+vvAy1Cps+Z2en5kTL++Tjfv
	 BkQnA66AeqqLSUF5gQqhvn/+KdKuW5UlxcvO79ZA0hNpgWXTsVAT66ctuk3Pp6SEmhFiS
	 DjDprGWN1v+ZLH7ONAnYScBURx5ZHKLNGJ/s/K5OoA8LMTAWuPTimFqLwTJXaM/gTXjZX
	 YyEoMTvDXSoj+spJj+1TYGH1lR9lUikROcdAglec3bpb1m2rLjcNXQ93zV8cF55vZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qMX7N+dXrPRy0e80PrL4Hk34ulCDnsShtIXniMC2Ynw=;
	b=3/1ebljlYtc7inDwwCJF/bpPaN7mn8lAfVD5J6SkeuVuMXPA+djbltUhATw5PJ9pGVyE
	 BPrBHxf1GhJSRVT8NceFLHkO+EYAlwQVayV4IVhZWJ69vn3QPeDIMF9F55B9btMv6xPbu
	 VQDeCQX/P83I8M0VjydklTknzBf4SPEW4hgqT3vQ5ppOn8WzGXCz6Eituu/kciU5qN8EC
	 5FWalC8OdkdUYi/Ae6MM0mXVYxu2wLp4VvuIWoBk0RDXXNzRv9od5lMno7Om/87q+9ia7
	 9/vmpDCoSL/THd9F3UVMxCx7YM/fdmuDjr+9le+E8pPBSg1ml6TpjZlmwPvWiBt1LOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MBlugUN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A10C606A31D;
	Wed, 16 Dec 2026 15:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MBlugUN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3821F01562;
	Wed, 16 Dec 2026 15:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435070;
	bh=qMX7N+dXrPRy0e80PrL4Hk34ulCDnsShtIXniMC2Ynw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MBlugUN9OZFdjrN7iq1h+dFxnrztu0uv6xrvoivIMx3uhcaJkwG1QE3qEHC460mWG
	 GNW4VAXJ+mMDPJZ3NRX1Oeh0uaQH63Pnivb6mMkImRMtZ2k2IuTsN6N/RI2QJVvPqt
	 kCkL1FSJqTtYPvMGNW1+e1CDjwndOIBTOwiTp0Yg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 7.3 0568/1124] efi: efivars: Dont dereference NULL __efivars in efivar_lock()
Date: Wed, 16 Dec 2026 15:45:09 +0100
Message-ID: <20261216145356.774778794@linuxfoundation.org>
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
@@ -143,7 +143,7 @@ int efivar_lock(void)
 {
 	if (down_interruptible(&efivars_lock))
 		return -EINTR;
-	if (!__efivars->ops) {
+	if (!__efivars || !__efivars->ops) {
 		up(&efivars_lock);
 		return -ENODEV;
 	}
@@ -159,7 +159,7 @@ int efivar_trylock(void)
 {
 	if (down_trylock(&efivars_lock))
 		 return -EBUSY;
-	if (!__efivars->ops) {
+	if (!__efivars || !__efivars->ops) {
 		up(&efivars_lock);
 		return -ENODEV;
 	}


