Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913644;
	b=2nQ2TTw2PTVxaOH8FL6CxN/pl1pSLlpMqOA8PCtPD8knv1BilZ53wXTYlcn6V4aMQmlA
	 mKmD+yIVkWKn89jxZdDIGmpZLTnehlaGoxHooPfKmsZpCLZSamPmPOL7ELU1UH0kCgU1T
	 oTMCV0KiN5jwS2QC8/DHEChV45kcqWAG4lVgcicPOqbYJHXOj3Tz3oj91/yp4MpQr4iX3
	 V6D91RgfuPcjAnjkIKbbOtB/LD84ffObkeUi7BtoiWaG9zOHZgBQs563rgTeQo4U+tigS
	 J1yk1bqvLJ/g5soowRRXNfH3fHTTL2+6vBu6QLRwcalx9gyqFQAtfNvpRXGgQIX4gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wz2XOT96LevdHyYhj5olKB9nll9z/8tnC6HbhfP+bFc=;
	b=b8niLhfdyNCWXTW/0LsfKJAfDylCbvMDEQJK+kIqncutiTj6qgbWyjJCCgCWessLrA49
	 3t5Vh13kKDOyBp56U9Q8Q5mvKltXUKG/jaRGCg6lrzMefJPXrIwTrlJLIEU4y8gSypYV7
	 v3A10CJ9MR93b3P5HwDnNdTOTDaUyE/9LMYpgmjtlgQBqIRN3ylm4Y5RgTVMSOX7o2v9F
	 3vcYJTDbTpkryxe/vt3O6qNgnGKHpzt1Hn0Q0LVDnma09Eu1y8U2lZgkBREs1Pe9NU4jW
	 nTKzq4rWhnQpIcm4a8k8E2DnGHnef+6lhjAXUTqHKQTPq67x6gfDWHvyG4HUi5un/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JuONsIBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B816606A31A;
	Thu, 10 Dec 2026 14:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JuONsIBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C47F1F0092B;
	Thu, 10 Dec 2026 14:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913643;
	bh=wz2XOT96LevdHyYhj5olKB9nll9z/8tnC6HbhfP+bFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JuONsIBb429sdA2XNmfgx+3xp6syUi/wacGfyqhZleMVKzDokqTqXSgzIfcPxoAiE
	 NfyKc+l0XkjlQFhE7/Iq3doDwpKjCL6e68lH3y1iwrX/lPwVluX4/K2AYWzs5c5yf9
	 1Al7g/P6dRfUu+4NGvytXUyQOoDmxV1lwpcwXIoU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.18 571/588] usb-storage: onetouch: Fix potential use-after-free on input failure
Date: Thu, 10 Dec 2026 14:40:43 +0100
Message-ID: <20261210134046.353389195@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


