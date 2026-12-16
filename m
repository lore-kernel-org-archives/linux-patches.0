Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441743;
	b=ssZe1nQw4nTOpLzlQIbYtCzMxw1kRUFg0ZS17N/57vut0GQhDshBTwEUQ6JRjv28KlMY
	 T/vGKaElSEGiw85fRVce/AbItqCxRzt9uO9ZHlFlgNMCnBCL/vkCftRvWelMSJvHGjyK0
	 qhXBhC96ONif4kmK/aS3Y+/PpqzIMICxdMWrHXiuDCwRzVrrq0fcUY5oJ8qh8BVpp1sPA
	 AbNiSAjRPnd/etoW+0kCU2RN+WDqXklzwM3q0zKRMHcOOi79a2I6VkRwCEw6duhXK71UJ
	 PsfYWeYIQGoZBdDd9+WZ8EsOomnmOEY/2TOBMrw3Bc+Uc/ewtRfn7JpF9COHKQ/SXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KnK02uaqxvnw8cU27BTzZBcKjYJ/idV7aN2FWBtWV8U=;
	b=q5xrYCFMo8xU7dARvvy+jOAix6ZG2RL56/JIPeGlEs7c8wb6ZUWMOFjCbvWkcn8L1FK6
	 e+yGVhE0LMhWtLwvmSKdNlWnY+1bOqPXPC3NreBL0uoh5Az6TZqZ+2b7vDmWUxSXz8AvP
	 x/HAUPk/GDzuQAGWFKA0TuxOIFIL7t9VPldGtP3vEjDTXIqq3D1ZS1DSJj32jaktkYAK8
	 XUqcEZlDKItHQ9NprcrW3inXJN0Nkvq6p07dcR5Zbixibj7fVGfg0VqaSiCSXGPUz/jN8
	 PQ4VLpjCILHSgDmd1WdK6bei04F4MDPg8vSFTm+tL0YAcduvpJfua6x8josVF3/ny1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7rbtXCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61282606A31D;
	Wed, 16 Dec 2026 17:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7rbtXCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9B61F01562;
	Wed, 16 Dec 2026 17:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441743;
	bh=KnK02uaqxvnw8cU27BTzZBcKjYJ/idV7aN2FWBtWV8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7rbtXCRp6mixqAxphNMD66zX7+N7jYehMbd9lnnbtkdfJZNODBBL/jqXgYLB3eH5
	 KrBMTieIAVnwswxzJsE1qP0nsQv+rv8pCcs7r5jSo2c/3QXgAlFrzCTo2FBX6Gd3q4
	 8MzwWGTz72/IFuP6Bm+54uN4Fal9d67xIiYwIxmc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.12 533/747] usb: musb: dsps: free the VBUS interrupt before the child teardown
Date: Wed, 16 Dec 2026 15:50:03 +0100
Message-ID: <20261216145320.221428879@linuxfoundation.org>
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

From: Chengyu Liu <lui2012qwq@gmail.com>

commit 689f6a638d2e0dd977ac1fe0986a9399ba242504 upstream.

dsps_remove() unregisters the musb child, which deletes
musb->dev_timer and frees the structure, while the glue's VBUS
interrupt is devm-managed and only freed after dsps_remove() returns.
dsps_vbus_threaded_irq() re-arms the timer via dsps_mod_timer(), so
a VBUS event in between re-arms dev_timer past its deletion and
otg_timer() runs on freed memory.

Free the VBUS interrupt first, which also waits for any in-flight
handler, so nothing can re-arm the timer once the child teardown
runs.

Found by static analysis.

Fixes: 369469a92393 ("usb: musb: Add support for optional VBUS irq to dsps glue layer")
Cc: stable@vger.kernel.org
Reviewed-by: Neill Kapron <nkapron@google.com>
Signed-off-by: Chengyu Liu <lui2012qwq@gmail.com>
Link: https://patch.msgid.link/20261113063409.47485-3-lui2012qwq@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/musb/musb_dsps.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/usb/musb/musb_dsps.c
+++ b/drivers/usb/musb/musb_dsps.c
@@ -917,6 +917,17 @@ static void dsps_remove(struct platform_
 {
 	struct dsps_glue *glue = platform_get_drvdata(pdev);
 
+	/*
+	 * The VBUS interrupt handler re-arms musb->dev_timer via
+	 * dsps_mod_timer(); the IRQ is devm-managed and would only be
+	 * freed after this function returns, while the child teardown
+	 * below deletes the timer and frees the musb structure.  Free
+	 * the interrupt first so no VBUS event can re-arm the timer
+	 * past that point.
+	 */
+	if (glue->vbus_irq)
+		devm_free_irq(glue->dev, glue->vbus_irq, glue);
+
 	platform_device_unregister(glue->musb);
 
 	pm_runtime_disable(&pdev->dev);


