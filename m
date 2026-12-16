Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436717;
	b=jGzviVouKrg+j5VqBopPtopJoM4ckIVIK4wToEnA5NFuZi2b0IlMNfS/Ao5AnLUEPQra
	 JYS8fRaoLLidpiv0AXbCtTvklOTJRG6uVBuaMF/toT7qCm/HS4GraVv411uZSPQ/9SQfx
	 AgBjtm1mR6TGVfjPeHjbIdMltlvcEboy+uRg1/fdBaeYe+h0dSbHFnu4FL8E7neMaWX07
	 g9JlXdiqDfC/WbMU4Mp5poAwuqFu39y3f+uciz9dx233xQ6DpuWBA6rK99YrxVfc/lmtP
	 yzTX/zWTNVjCNs7FxHREjFqoCCOxZ3Et3v6wXGUI1CC3Ni6SDNn9i6Kd7FZffumtJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1l8gKPLtNNVL1QPEiVsLh9vmucY1jdFF4tDcM6y9ug=;
	b=BXnAvUQy88K+ut4PisDVVv93y6hntN4AXJmzdL+4JU+z1VU+1PcFbQ3ksBn0ncZCNUyx
	 jvYc5W8qQ/l5q3oZMJ+E2RNB2yw3IPedQSTlaXgnBaPGCa+5JXqNn/uT/oNhY6gEWkvo5
	 76iWDKgjkomwY9VshmF9wTyYXbQkjBHDszSLaGiaje5fMVfFpV7t3yikq7U16JlXkIup6
	 8VVrGD80Q/en0wd+aQ1A7lw1tlmBi3PjH+4CHGvIQD3RmZRVfivOfgJFJio3INSd6hAIf
	 TFoYYuj1VTTrX48rET1Vn4v99+w2S6juHL/N0BOeF5UBCvYWHk6aRLmnFVrmQVXa6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iGZ5T5+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53C1606A320;
	Wed, 16 Dec 2026 15:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iGZ5T5+A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076041F01565;
	Wed, 16 Dec 2026 15:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436717;
	bh=w1l8gKPLtNNVL1QPEiVsLh9vmucY1jdFF4tDcM6y9ug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iGZ5T5+ALLdc++QHDHWy7cWDJ2dy19QWZSSBix0yygqvgaAzDIXohH8WHM2hRgZtL
	 jM+y34OC5hor8Tpl+FNh22drJ6pf/tHWAsdNCMUtrJU68O+JslGdjD/07wEjOe3GS9
	 BbUIDmE0mSRIQVCPOAdLeq5+7JtDdBkQRdKPL5Q8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 6.18 034/986] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Wed, 16 Dec 2026 15:38:13 +0100
Message-ID: <20261216145330.344069752@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit b2fdb6d0bb146b84479262492cc94796b4d528a6 ]

dwc3_gadget_exit() destroys dwc->connect_mutex before calling
usb_del_gadget(), which unbinds the gadget driver and ends up in
dwc3_gadget_pullup() taking that already destroyed mutex. With
CONFIG_DEBUG_MUTEXES this triggers the following warning on reboot:

 DEBUG_LOCKS_WARN_ON(lock->magic != lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x4bc/0xb88, CPU#1: systemd-shutdow/1
 ...
 Call trace:
  __mutex_lock+0x4bc/0xb88 (P)
  mutex_lock_nested+0x24/0x30
  dwc3_gadget_pullup+0x88/0x150
  usb_gadget_disconnect_locked+0x44/0x1f0
  gadget_unbind_driver+0x48/0x124
  device_remove+0x4c/0x80
  device_release_driver_internal+0x1e0/0x23c
  device_release_driver+0x18/0x24
  bus_remove_device+0xe8/0x1a0
  device_del+0x14c/0x414
  usb_del_gadget+0x90/0xe8
  dwc3_gadget_exit+0x40/0x9c
  dwc3_drd_exit+0xe4/0x14c
  dwc3_core_remove+0x140/0x17c
  dwc3_qcom_remove+0x38/0x120
  platform_shutdown+0x24/0x34
  device_shutdown+0x158/0x260
  kernel_restart+0x44/0xa4
  __do_sys_reboot+0x118/0x24c
  ...

Fix this by initializing dwc->connect_mutex together with dwc->mutex in
dwc3_core_probe().

Fixes: 1ff77cbefe5a ("usb: dwc3: gadget: fix IRQ storm on invalid event buffer count")
Cc: stable <stable@kernel.org>
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20261001213905.3290308-1-m.szyprowski@samsung.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted the context in dwc3_gadget_init() for the existing kzalloc() call in place of kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/core.c   | 1 +
 drivers/usb/dwc3/gadget.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index f0a9bb5754a39..8ed81a05da124 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2302,6 +2302,7 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 
 	spin_lock_init(&dwc->lock);
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 96a9930a20d81..65dc47edd3b11 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4918,7 +4918,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc(sizeof(struct usb_gadget), GFP_KERNEL);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -5015,7 +5014,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
-- 
2.53.0



