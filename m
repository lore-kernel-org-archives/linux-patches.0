Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435067;
	b=wLsJsty9xrL7MEFRRspJywPsgbKrAxqVnlY8mS1DZCf4tHI/yKXJdOevSAwXqnCeGrTB
	 2afYr6mPzX5FpfcYULcyDBKFLfcSKt5EGPoF3wqdZz45EatxsMe8mdxiCTN5zHGhPa5cI
	 Rhh7I8nSUIfZd3irr9NUateptIxf595AuBkqfLt4K4wH6HrvvPaG1IxzG81lKx8jBLV2F
	 G+a+xaHJKMlcMxzQEOrJ/wfGw/aN7ePf7eUCvg4aSC+AmdSdk7NtOp0bMg7Dv3UVUTMmL
	 H7Gz68xZzYmYP/h5eyFfA+ECITD44oS2ixGj7t/5HhlWvTbIt6DX0Q/u4aAPEdvLHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLhB5GMKrXTl0l7H6JkUwJ3wgA6rBR4k0AqE5j2vk6I=;
	b=YOpA9N2PLUimCCILcDcpPuL3KNiEmgT86Zl/mXgE+RdwQMTf3uyP/IG1hAcKURN6TbIr
	 u7liKZ+3xU37AncvSznLalJvA/dLsKdDmtg4IO3x4+vPPW5pdoAe37VBExiZ92Gos1VJl
	 awycdWF9KN1zn+ILpgcOJWipoR2LwBBmjkh25hcUigLA2MYzHMEHcN+51bB3ynie/QNWr
	 sQbHNi6YhbOfnngboW9pA9KglaZTpYG+4xB/kQiWFT4I3RUo02w0k5MPabtyOe0Dgn3ng
	 NgBmvjyS5mjK2JY3C5zdrR0CP4zbH+nvp0mRcH4yJ9biRqX20fUjEN0ADzyUDpZKK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xM11kjYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA498606A320;
	Wed, 16 Dec 2026 15:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xM11kjYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BB41F00936;
	Wed, 16 Dec 2026 15:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435067;
	bh=OLhB5GMKrXTl0l7H6JkUwJ3wgA6rBR4k0AqE5j2vk6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xM11kjYXUN78w6xF6FEto88o9DYj7avD0UoBckRcnprC0QgMhSveN2oWP8ltpLH8C
	 C4vTCQN1rSPmNrjuo25t1xLLELx+gpXgy4KBbbRTq7GXAMQb8cQyINp7eoeYLN3p5O
	 F/qFW8+x214bSWah6Xsdl+6blbx/OHtXBB1Fzkl0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 7.3 0567/1124] efi: Dont destroy runtime workqueue on efisubsys_init() failure
Date: Wed, 16 Dec 2026 15:45:08 +0100
Message-ID: <20261216145356.749502182@linuxfoundation.org>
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


