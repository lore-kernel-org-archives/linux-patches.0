Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438929;
	b=Fy3y+hZBrcbX1Gt0me912okqqVLSoc1AbkFys1+uyCzzZhJnvdV2ngcdsinke1stFLbr
	 3UJZ+ipouI4ReQ40odJ4XY2DYO/bAXbzoFIT6hlQJ+B8vCJHTLeWRkCWr/UVOXHMY6qjg
	 S7/zT2jy3Zlektgisr1qv0IRFxMkog4KjIDy3hU70KHr/vHeJZoCy0mBCVAzc8I4ZnAsQ
	 oo12b/hEcPtwT8MHirWl5C+Rq3JbnDbUDZUGYvMf0ngijd9uN+ZW7PTIbIz3K+6RXT0PI
	 rr/H0JODW8/+HHvSwdcQrrjFA+mYKbp3K/zmp4Fmh/o2Tm58KcGrts+UiHCw83qb3pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wt8CuK4MycRc9bowY6dxBI6WaoXDUS35cfM26vikKk4=;
	b=KxvUixyFViWt7TPFR1PAQEFj+e6gfXmTY1EavcfgCpA+RxRQv7DVir1Gd+9HOQKro6Ea
	 j0YcoLbbUyI73aL+XP6F82VbXw2D2fS/cvIhMsIjIxeRHnf6c7j6Z7VtZVsLDiTX3XBid
	 bJeSBV6GnuA0/vDetk3pLZz7e47ce71d1s8MJ+zP1zTkFqYTY7aD0oUfh0ioejAXHAWpu
	 L+f4uLUgROUUpcrUO6eLwc8yexkFKEufnjqODAkptdlZshq7CHxXWMluHn2fZxH/X01Mm
	 Qm3XOXp7l94yLDExBhWQogDSucxXeYwqxDcuE2lcJ3fYH01lERoQiDVho8mMjmvIEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sqvSTGr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1282606A333;
	Wed, 16 Dec 2026 16:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sqvSTGr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA421F01567;
	Wed, 16 Dec 2026 16:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438929;
	bh=wt8CuK4MycRc9bowY6dxBI6WaoXDUS35cfM26vikKk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sqvSTGr6auOowW+0O8cHniPCDWGmA8aTDFFvIAe5v1Gm2WmUuQfc0t9WYjIS7Qf3q
	 5xAnntk63A1QzvL+gFD/Dk/+mSNJCfhWyiIEEBpJ19lQltR94tBkk6U5FXw9+OtAwB
	 O0EUBy+nOq9jW/fkh+Fge1CGCIkgWjYg9qltl0vY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.18 480/986] efi: Dont destroy runtime workqueue on efisubsys_init() failure
Date: Wed, 16 Dec 2026 15:45:39 +0100
Message-ID: <20261216145340.548590761@linuxfoundation.org>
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

commit 7fdccfe74edc8fed4d11bd9d8e23d6442df393a4 upstream.

Commit 98086df8b70c ("efi: add missed destroy_workqueue when
efisubsys_init fails") added a destroy_workqueue(efi_rts_wq) call to the
error cleanup path of efisubsys_init() without clearing
EFI_RUNTIME_SERVICES in efi.flags, leaving __efi_queue_work() passing a
freed workqueue pointer to queue_work() on any subsequent runtime
service call (for instance via the rtc-efi device registered right
before efi_kobj is created).

Furthermore, since commit 13c6da02e767 ("efi: Allocate runtime workqueue
before ACPI init"), efi_rts_wq is no longer allocated by
efisubsys_init() at all, as efipostcore_init() allocates it earlier for
consumers such as ACPI PRM that do not depend on /sys/firmware/efi.

Drop the bogus destroy_workqueue() cleanup from efisubsys_init().

Fixes: 98086df8b70c ("efi: add missed destroy_workqueue when efisubsys_init fails")
Fixes: 13c6da02e767 ("efi: Allocate runtime workqueue before ACPI init")
Cc: stable@vger.kernel.org
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firmware/efi/efi.c |    6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -442,8 +442,7 @@ static int __init efisubsys_init(void)
 	efi_kobj = kobject_create_and_add("efi", firmware_kobj);
 	if (!efi_kobj) {
 		pr_err("efi: Firmware registration failed.\n");
-		error = -ENOMEM;
-		goto err_destroy_wq;
+		return -ENOMEM;
 	}
 
 	if (efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE |
@@ -496,9 +495,6 @@ err_unregister:
 err_put:
 	kobject_put(efi_kobj);
 	efi_kobj = NULL;
-err_destroy_wq:
-	if (efi_rts_wq)
-		destroy_workqueue(efi_rts_wq);
 
 	return error;
 }


