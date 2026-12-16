Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441494;
	b=oa5l54WiwP6/U0+NmQL9kLWe3UgoqTDKOJYsXlOWKE0eJAUrMfd0B70mZL1khuK9zyXo
	 waY1CzJIA1I4jd4EUyw7Dwa9tXW8OGsgR3+Xt7IakuWfFUmQpPw38Wwfr8TD6FtcOKp9N
	 Q3i9BAqFmpipq/m2+yX3Sv5pZ/SKh+qRoJZH86B5uq8Yil+aEvslOP9A6T5GwidvAXbF3
	 6g2i2+knREzsePo2xDBrUnwMT4IjrIojcl2fBn1/MBWtsuy2vCsKdc5HgiDiaWtauxUrc
	 EY68gK0VceAocZhNeN5tgpqnIOut7khCkOFnMru976Zo5nNHFQ9sWvMIc0+l8c6hrMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ndzsDb8FZwBQ5MabNPgwMjyNuLkGUABd+2HXpZxlF1A=;
	b=aitP7W5jXK+RPxIzCcJ+0VOjMIANBUjPRbk7q8YvbHMoHpA9FfuYqDRCKeYv+zi5h1E+
	 MzZFdSuwPrGfAsHditPKMQ8Q9WdCaTGh1oifqRLIOCdmNaoDv/qIbsoN7jW0zGJGOuwG1
	 EcyzSSgO++U4lgT4Tv3qt4+5tV2SBDwZSy6XBp6ddNXEDfWPG/R7cmLw3bX5AnXOzbbQp
	 2uGwRRm/fdWJJf8VEQSKtK3VhOkM5lRC1qpfadIlFFfFPDfWBcCYpYgmyaUX0Ord7iQ2u
	 0rLBplmg0Z+s25g1W2uisaHTvRF3h1J4R8zRNYdMN9UwdvXCQpRpqrxVq2/f8r8Xi5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f6QeaSBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA94606A31D;
	Wed, 16 Dec 2026 17:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f6QeaSBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575191F01562;
	Wed, 16 Dec 2026 17:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441493;
	bh=ndzsDb8FZwBQ5MabNPgwMjyNuLkGUABd+2HXpZxlF1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f6QeaSBTGzarfbq0Y2w4Qr6CSWyPrsugqLPcLaBBJ7lyDpPNB40sywSX3fQlRIvwV
	 QG/LhART2i0grh6IpzgsqrQgaY08kQ5n5bP7qxjcEmKvokwlLbth8r12BPMyBNgMUc
	 6Byp1Cx2smOAnzVf5GM5vewvdXVzc0JDQv0sZKJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.12 427/747] efi: efivars: Dont dereference NULL __efivars in efivar_lock()
Date: Wed, 16 Dec 2026 15:48:17 +0100
Message-ID: <20261216145317.572206248@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


