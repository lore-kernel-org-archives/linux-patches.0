Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915305;
	b=1PfD8/8BOvbyikdZmLPacjx+otd22H1KeQd9sqPSnpHIs5FFvtC6ovxEOQz95SRtwMms
	 sJwTc8GN+qaTn3sTIz+a9w0J5wYSmkyKPmV6v1FxA2KH9yI4YTo+d85r7wawRqnTTMpH/
	 mCBXbCUvSF9f6POAC32/FYGpoE9YiCWz055HvAhiz9XlI3UnLkyih9QSnYslnJFpO+EJi
	 sppOzBkhQBj92DyGI5twBW7UTKEkBk/tM10a5X3BmbxQrV8SQ3WxL2A9OW1yuFGlSy6Sf
	 7SuRnThP5qDhW1LbA/5WrXSGsRcRMrdrP2+mB4JZ4/O26z0J8CfiCotNw9e3dg3tm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZ8MSof75T6bON+/8uxvEQFNDvcETRZsQ8bkhX8IycQ=;
	b=HWPn+lrdfz5aE+XN6GI8LrLIUIjiW+uqSI75FYTdw6L8qyOwqApAF3RwB/31+Ak8W6d6
	 Dx15wWsLCbUvlQiKIq0DahI6uBKbZ477AVV4MCMgh1fAvRRHEgeaFOMwwHw9kYRYvFMuc
	 N/gPd4gBqY7O4FPuKrz45DezO3UBi50E9UMZ9GyMeafQKTDu+FGaTov271TC7EPLkvwRX
	 6UoRdnwzprRcUnAg8P8sxRazDGk0B7unENzi8uCHubO5UQP/dCZCntIsbsiwXuk2ftCsX
	 VpBQ+LywbD2urxHjAldv+1ROgzOp+FtoAsRV1lDxuGiXTr29HX2FIyOS/wDbNnLu79w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ImtlbWtE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66050606A31D;
	Thu, 10 Dec 2026 15:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ImtlbWtE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBBD11F0092B;
	Thu, 10 Dec 2026 15:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915305;
	bh=zZ8MSof75T6bON+/8uxvEQFNDvcETRZsQ8bkhX8IycQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ImtlbWtEfrrvq9j/etDJS5VQp+nHpMT2kmt5LFk85U7/sVkYnsYbU7wnDViEBPUG2
	 UiRuix1ZxbuCSf3ZwfTBchaGrFKBDX4L7yDcHpKkvuWE5AcEG3CWVs+QVRtzEH0yzK
	 1k1sNQ8IlF4CeoaxW1vL32lPA+zAdYYwHe4ty02g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.12 576/592] usb-storage: onetouch: Fix potential use-after-free on input failure
Date: Thu, 10 Dec 2026 14:40:47 +0100
Message-ID: <20261210134046.734172312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

commit d3edf3c408198df8c8acd8dd3fe6a7a85881ec4e upstream.

If input_register_device() fails, onetouch_connect_input() frees the
onetouch state but leaves it installed in ss->extra. USB-storage cleanup
then calls onetouch_release_input() on the freed state.

Install the extra state and callbacks only after input registration
succeeds.

This issue was found by our static analysis tool under development.

Fixes: 17efe155253e ("USB: onetouch - handle errors from input_register_device()")
Cc: stable <stable@kernel.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261111-e5624093d6-usb-storage@mail.sdu.edu.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/storage/onetouch.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/usb/storage/onetouch.c
+++ b/drivers/usb/storage/onetouch.c
@@ -237,16 +237,16 @@ static int onetouch_connect_input(struct
 	onetouch->irq->transfer_dma = onetouch->data_dma;
 	onetouch->irq->transfer_flags |= URB_NO_TRANSFER_DMA_MAP;
 
+	error = input_register_device(onetouch->dev);
+	if (error)
+		goto fail3;
+
 	ss->extra_destructor = onetouch_release_input;
 	ss->extra = onetouch;
 #ifdef CONFIG_PM
 	ss->suspend_resume_hook = usb_onetouch_pm_hook;
 #endif
 
-	error = input_register_device(onetouch->dev);
-	if (error)
-		goto fail3;
-
 	return 0;
 
  fail3:	usb_free_urb(onetouch->irq);


