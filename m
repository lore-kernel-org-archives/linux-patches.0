Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438823;
	b=a1+7oKnwPEXTTbVUxdja6zH0BjaqJDhOCwC4y4UiX5w3tBlBgPyJsioyGw9u+Uk/1BsK
	 lSh4h1o5Lnpyf7nupzMpd+PxEk5P8++UuN5KX4HzRnpvFhifdsMdhfYM/lFSOmhKVxrRY
	 IIgJRoM980kua6nbU3IGLL5OLXW+dJ/nVCokWGRCicWaPw5GxspmlIgGNXZ+nld5OiZEZ
	 O3n3D6tRUMCR2EOhVBovZ2m5+7PDnkp68Y+BA/NyFCEgaOeI7MHMYUAl7PtOMV+5GwjwS
	 7oaKgNiEvibhd3hMwl9NpIUxHJbdlgwUclI1c/m+YVLh4ORCzLhbSlG3nBqmpv6j66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WRu8rNvQYY+CUoi3pOYVN/0J3RJplAlCKlfNU5YrIYQ=;
	b=UUS8+Fhcc2ua9eNR7j4ujThrA1LwGZXSwA6ubFO1QkbkSc209YB+lc7iEDGV61OV42V6
	 xX+TKHAqZcRZI25gedlo3xXV1Xd71A72ckmCE7vJvSaDpxHr+ieB2caeQBya1Qvl/RoD6
	 qCRdEix47M8p9dE16/xvb6r7tw58Oh0PBpwOyZnn8WZW60E8NsrdgqWIwZZmCmuYcPHRC
	 vqr1E5cR/32hGJm+MHG47ANZbFP81bP7y5jbbBy3SSj64ICks5QfOFRL1fybgrnINl/p8
	 CY+LpWD3jCT57FFBFgBGS6CX/jtlWHlg+i4xKk/7sziPH3h7jyYVJslH5Z4RjaGXRxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EfLXHiAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8029606A31D;
	Wed, 16 Dec 2026 16:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EfLXHiAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04ADE1F01562;
	Wed, 16 Dec 2026 16:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438823;
	bh=WRu8rNvQYY+CUoi3pOYVN/0J3RJplAlCKlfNU5YrIYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EfLXHiAKKGo1Zso0D2wxJilEgkUJz+oEAKx49q+V3xSN299qlRihKUCJPOY31Hh+p
	 yVye41S//GUfeR7ZCdebjauhSsXTbW6vhbvozV5zEXsWjSZvXSpb3Kgh3tFWJ5zyGB
	 Q1C/Ep9CbXqICUy+KKbR/p/PFuMOHJmG+O+0fdZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.18 481/986] efi: efivars: Dont dereference NULL __efivars in efivar_lock()
Date: Wed, 16 Dec 2026 15:45:40 +0100
Message-ID: <20261216145340.570313124@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


