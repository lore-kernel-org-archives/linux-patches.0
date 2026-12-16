Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443318;
	b=MnqzpCKWja+Tawg65k+vwlQmfgFMt6Chxc43iTirAAS1WL57jSvPwu0IuniZ+0h9Qmfu
	 1EX9nFXDXtjKUNkxf9Cl5gv5/VtKj2+tFqdkzmzC1tEOJotpfBz3+7Mm3VTBahhYexKmy
	 USm2S5X/2x6Rt568TtnTeMJ2NGopmx9S7irzs4J1uD4cfow42wRJGSfKnBtLaUCn25qRO
	 0uh/DTQIN3EZiTBAVZS++v1bIAihIExVa6tKEm/kppqf1b0lCixOPhswhnRws1JcVnH7x
	 ZGoW/pY2cvWRZEB9em79nncypnj+8yqqHue6kD0VOR9F73e4yIkI0T22PpijruCpf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LG48gTsEkOUrRtZkMrfVfjO56uJ75qsUT9Rm/VJ5JH4=;
	b=hdZg3lA4bzPp1SQkzQxYUN/zD2QeAOvfE1S5vWVowEKtFghqKp15mh7t8x89US3doLuk
	 65Mk9escX42MNEQ9YlUVJFVsj+1s68iAGCUgFJU2FZy+Rjt1A1Ly0SKIThiYAbBX2/7t8
	 841x5bMShj1XnRw2XyMjT0v7HhY56hUhTDSLWAd+Tp31uBiNHRD44cyxKFVgTWGb8uJGw
	 2czCslIwNtADMhIMvZZGMcygG02Gp+0Kab8oXSEMVCWmJr4a8ja6rZznihQXt7DRo2ha3
	 ZcEW9EAqImd+xpomZVbHrt+7BDaDA9qFM/CEZ/zANRWDy4eGglTuR1dP4wuNT4ZaKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F3pqAYxE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8364606A320;
	Wed, 16 Dec 2026 17:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F3pqAYxE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C1B1F00936;
	Wed, 16 Dec 2026 17:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443318;
	bh=LG48gTsEkOUrRtZkMrfVfjO56uJ75qsUT9Rm/VJ5JH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F3pqAYxEkzdaBRUHwWK6aCUa6MMRd9SOd32H7dnwaErWIXXrk+qfDUaGIV5u4y8/L
	 1p0ONu44zbrfIPGh2+6he1LtzfdjbbbUUQUYbvbJebnExVbKKtb3whVSN/bKMchQuq
	 J2zNP/X8nHFSh6vWB9uAmI+VjyLnc+Y0JkkNFzT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.6 343/631] efi: Dont destroy runtime workqueue on efisubsys_init() failure
Date: Wed, 16 Dec 2026 15:48:39 +0100
Message-ID: <20261216145303.226913779@linuxfoundation.org>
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
@@ -412,8 +412,7 @@ static int __init efisubsys_init(void)
 	efi_kobj = kobject_create_and_add("efi", firmware_kobj);
 	if (!efi_kobj) {
 		pr_err("efi: Firmware registration failed.\n");
-		error = -ENOMEM;
-		goto err_destroy_wq;
+		return -ENOMEM;
 	}
 
 	if (efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE |
@@ -458,9 +457,6 @@ err_unregister:
 err_put:
 	kobject_put(efi_kobj);
 	efi_kobj = NULL;
-err_destroy_wq:
-	if (efi_rts_wq)
-		destroy_workqueue(efi_rts_wq);
 
 	return error;
 }


