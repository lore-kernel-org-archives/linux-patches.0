Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441463;
	b=Nu5RvRbZOwIvdOqi5aGwPyjLhnpITnJcY8nH9Zvch7NGSWvP28QQidVthMey82sw2UEa
	 WSW4UINubkDRsGaqiMoHxNGX1DkjV6qxP+tY7mC3GXuv/LGCpiU3nDTvcTHGK3Uezn6AT
	 IhUdvZUHqeKDTDpx4H3uChoCZem1a7+FhkF4ndHcKavS3ForuUr+R4j9KuWEystB45zQ3
	 U7gX/4fcDZDG4EVUoG4hdgy9UK1TxlajyHkQLI7lbHs6zY/rF7uhvUx3S4OwFh+6tibw1
	 bp3AkYtqxW1Rsio03Tj5wCY8+4jcDVpjeAF1iW4JL8Nd7czYNjG+vkhkoHMhegmAJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f0caQOvnZ4hKRCI0rZaU24tATDlxJHmZ7XUWKaqtO6E=;
	b=zAgNbCFec8OxuTVuvcluXTm1ai0Nmt9QV7vO7FS0M7WQeLMqBlhonG5Dpuk5xbrSbh8S
	 MZB3aloQZ4NtJ7T+3EgBsjYMDDkQ9SC9YwOLUrXuH8g5aAKA0FyYyMaUixmr3s0FYxHs8
	 XXFfM+Go02RX29qzGy+/HAXlTnKkhpo7ck1w7qDRa25YJHkl3wlDkGVcW0uk9773/66TF
	 DXqT+IywW2L+bnGoIOaakyQteQJZmoDfpokdQ1xyVKzjHvFSZwX0n+zTJC9SxVwePR8O8
	 PwvVFLzCXUduMkuh40a9pwbMp2LuZVkqRfeWuxvHhwTlVFh06GZXwHUbAjwZmuC2oGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bulBrzB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E17F606A324;
	Wed, 16 Dec 2026 17:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bulBrzB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E574E1F01568;
	Wed, 16 Dec 2026 17:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441463;
	bh=f0caQOvnZ4hKRCI0rZaU24tATDlxJHmZ7XUWKaqtO6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bulBrzB+vrVzCCZCEO/J6V5vEU2yiLYTHv5l6+XXokpIhRu/jMySiTez1QtCK51/L
	 NnWUVjOrLdTdB40oo2l3EPLbGHVJZDUdKA9StqK11DoCBpHp6Pd5FV///Y5Rpa4NYT
	 UPQQBrKF1yWPDb2c4/WZMfXpBIA2D2Rc6vMsAsk4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.12 426/747] efi: Dont destroy runtime workqueue on efisubsys_init() failure
Date: Wed, 16 Dec 2026 15:48:16 +0100
Message-ID: <20261216145317.545322366@linuxfoundation.org>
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
@@ -425,8 +425,7 @@ static int __init efisubsys_init(void)
 	efi_kobj = kobject_create_and_add("efi", firmware_kobj);
 	if (!efi_kobj) {
 		pr_err("efi: Firmware registration failed.\n");
-		error = -ENOMEM;
-		goto err_destroy_wq;
+		return -ENOMEM;
 	}
 
 	if (efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE |
@@ -473,9 +472,6 @@ err_unregister:
 err_put:
 	kobject_put(efi_kobj);
 	efi_kobj = NULL;
-err_destroy_wq:
-	if (efi_rts_wq)
-		destroy_workqueue(efi_rts_wq);
 
 	return error;
 }


