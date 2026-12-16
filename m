Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445143;
	b=WT/rXN9PWGoaNujI55KWcf+83vsAzYNFKeYHooz6rJgd4odmruJpE2ojox90MlX6p/hb
	 FPzeRnOrAv4L/XwvkDmXpykmPuu2mJ2fkbBSDsMX7LDFwXAQigoEUkVcMtJqdzTbA/NDA
	 rYVJYcaspHayTTWTBSorcXImDLytoyUUfav05nJRJIKYLehq2HUOv3r4tuzvck4N3yl+/
	 PZ/WTJsILVunCk4U1mctcIW61NWG9H4vHMYCFMLlEWW72U4kZKIQ7g9+8z+Gn1oOYg8ME
	 QUkTkR3ua0zcjr28pNFcGH+QsDdKCqjau04T+sJmHmFCYIqOabdcka29+VOcy9PGTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=02pZPhxs9q9ydbRk1LVprdHhEve6ZUaxI2WqS8zHhx0=;
	b=Yrh4NhbE/aucAy30iqC8Cemm6GwCYqQU7zwBWB0mkz1NuXthuLdbE1kFbjo2YUakNByH
	 941PY9qddth1zw/PDvSuGNGPk5zt9hoiDYCffNELgYnupnA3t+JtgF8nuWwW/p8KqHYjQ
	 8Xpo5uLNnePhtGQ1WegKSA4NNzr2iNnAJVcnIClo4ZCGKyVmFbo8fvuJ321qDwLuvmAyX
	 VaO7uB1I2GyN7QuclUCv2WSMTXhVRRrJZB750g17wEi+Y2TJrXjwqHUQDuTEzzoBo6gJu
	 u9sNcfIGY6AIEvi7nlt4LAJPv9MS58IXLR9t8F+X59DYCoSL59BafKMrND4ZrdN/aMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jf37lBK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C708F606A31D;
	Wed, 16 Dec 2026 18:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jf37lBK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264DE1F00936;
	Wed, 16 Dec 2026 18:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445143;
	bh=02pZPhxs9q9ydbRk1LVprdHhEve6ZUaxI2WqS8zHhx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jf37lBK4FAVY//gIMZlJRDgqDBl19VPPG66i29hC5VZIo/Rk3Mi8L04Nfp1sjexzO
	 ZDglfc70vz6THHf2PefIy3ISH2KztFkAF8wDRyru1geA8uU5Aas5mpELsmw3giCbox
	 Ag7JSG0dVn6LsSCaTu4ESW490Rg6DhAHi3UJEDtU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.1 306/540] efi: efivars: Dont dereference NULL __efivars in efivar_lock()
Date: Wed, 16 Dec 2026 15:49:23 +0100
Message-ID: <20261216145254.715808984@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -140,7 +140,7 @@ int efivar_lock(void)
 {
 	if (down_interruptible(&efivars_lock))
 		return -EINTR;
-	if (!__efivars->ops) {
+	if (!__efivars || !__efivars->ops) {
 		up(&efivars_lock);
 		return -ENODEV;
 	}
@@ -156,7 +156,7 @@ int efivar_trylock(void)
 {
 	if (down_trylock(&efivars_lock))
 		 return -EBUSY;
-	if (!__efivars->ops) {
+	if (!__efivars || !__efivars->ops) {
 		up(&efivars_lock);
 		return -ENODEV;
 	}


