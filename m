Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911481;
	b=tnnflUdWj17SFY/0qMKB0P05SzDxCCnaDInNL/FW5RaAQemNthpo+qo75g9BLXiNx00l
	 6kSTKE6gBO+3YwAvAyQ1vCKaKW0k4TPK9hpdyfDdncMiohxJoahETnbHeTGBy3XggOjbA
	 K0lDRe82ZaxbfTqmOFL+y635bvqwSr1MHK3pSHNjfrNMrcyFf53uppkbJPC+Aq3qdclm8
	 irBOgjB1tnrXaEiTJqSSyGkbTgjCDH78tljoqu6PS019e/Rqg2WGMni8qwxWa6quUvDTd
	 ts34ACNnyj4a4exTAQplAIpM2STQE16rm1D8hgUUN8M2UEnWOTveB0Gc06Ib6XWm8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QcBkJDWjqcBL+g0r9sVWgxcyh8HtKNp+iRayolwOnBY=;
	b=d3a0P0UM3uHiwPRwAWufXWiuxaDU9iXOzNcEZcbJhDzUNhf3b0OUtw8u9iHkvALx8Cfh
	 aVRL50ut2hHrNdvuQkuTUjewJ0Ajwy2u4hy/7KwoB96Wo2pt0UZdjDmqXKwbAKaE7Ujse
	 dT4gn2vonc+Ysbq7sEQ5dHvApwZlPkvcRPwGM8uo/U52KmaDTv0UB+wvvip8a54oYNggC
	 bm72JzlWOFB3isdExWWsLfey/xFBNCtn9922d6enUNlrCpsii77+TitYOK4PT6/fMPERo
	 QvNUAaQxCkFWOz0kT7H9ZC4i35eGHNzBlxrHVr4yzbhH0/+446TqgjQjwtIZNmB6Dig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ieHAidGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D667A606A68C;
	Thu, 10 Dec 2026 14:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ieHAidGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379991F00A13;
	Thu, 10 Dec 2026 14:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911481;
	bh=QcBkJDWjqcBL+g0r9sVWgxcyh8HtKNp+iRayolwOnBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ieHAidGKaq+BH4jxPF6JyKG8uYAsewLQwMjsBPF7h3EGTTqVWdfQrPES3/khPMT13
	 tlF+5qsQGZVhJ95xhlFZFfiOLzFhgjVAwkfB9bjAUra+p8otox9Fh/7Wex5aAQccEM
	 Wksq5yjn+c0Axb2mhm/6qqU0edmrRCgaZm2i9bb4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 7.3 480/509] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Thu, 10 Dec 2026 14:40:27 +0100
Message-ID: <20261210134036.093162536@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

commit b2fdb6d0bb146b84479262492cc94796b4d528a6 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/core.c   |    1 +
 drivers/usb/dwc3/gadget.c |    2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2373,6 +2373,7 @@ int dwc3_core_probe(const struct dwc3_pr
 	}
 
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4929,7 +4929,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc_obj(struct usb_gadget);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -5027,7 +5026,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);


