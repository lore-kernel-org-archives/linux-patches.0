Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440449;
	b=VwZA0e/RTty3ZF2FXAaNiMt7rdzd1yJASF7+FG7kyLsrXl/FutB04KIkEF7wiafrKtBw
	 1WhLMVEkpwH3OKDQf2Rpuy8ACNnlHudv0jK1g+TIzhWKtMCQeVGgn9NcsQ9J1WMDQ0SiG
	 ZIBw4OShtSytFMV6olhusQLElk0IYloBo5EwVedqzq2xt9lKAwjl/M5ZEMkJG+762PXBk
	 8DQqcSM0Z2T1S5SP+mTSYYI4/JGOj/Z6ZUjOg7hjWvVmFk0e8bKbyuk9d5dJRSBOU82WO
	 GmaJlVlXmYZI719bOxH0yb2hdml85NMzgkxVDaWxZls68+5vGRJCHJFhPigf86zKyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZX+v+zJF/2T9yZI/86UAoRqq0m8nX2GXR9KbpAUVHbY=;
	b=thnHt5KsZXxpGwZIQYQ/IWGjbxH8ABN3jbZeKGPHbbW6E2k4nHz4BuSdrdKhvJ3VPCZR
	 liU5e/ZgIeD4464nTqnVg7o4EuRrL2WG4OZIxmr416c1/7ivbebxSBiAiF3K1a5OyYEAS
	 /jc+K98As3gXcqscw8uteqGNruA6nTvnx5EpC1m9GkHQjQO6yjgslvxZ9kk7d8jexF/+O
	 U46jtQ3LJgiNygwvXKa1RWRMbSPKb6VzsgzuzO61pBqoW5mIuoHkgS527TvgIuRLojHOJ
	 kDf7aTQDOftIsQHKCr0NGoiFCKsXE890074WAAUPDkTE1h6wgRJxYT2wAaK/c9JMKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tK3SitKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC08606A326;
	Wed, 16 Dec 2026 17:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tK3SitKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7084A1F00936;
	Wed, 16 Dec 2026 17:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440449;
	bh=ZX+v+zJF/2T9yZI/86UAoRqq0m8nX2GXR9KbpAUVHbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tK3SitKzpBNyCuCZQLxSxagjG8FB6kZeZ5nvQMzVVhaGrkx+4IOHD4KhYJ/ziD+14
	 lHHZUl7U/p53GqFFGvUCneXIXwwiggO1XUrpV5yX4+9saCiYInneeesqSZHZeXdBGr
	 NCJ3CeQCyFoeFTg9ZS2JZGiABczr/b4cJ4BqiXlo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 6.12 073/747] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Wed, 16 Dec 2026 15:42:23 +0100
Message-ID: <20261216145307.643953960@linuxfoundation.org>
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
[ sashal: Initialized connect_mutex in dwc3_probe() instead of dwc3_core_probe(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/core.c   | 1 +
 drivers/usb/dwc3/gadget.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 2cdb073aff724..b371cccfe0688 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2252,6 +2252,7 @@ static int dwc3_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dwc->lock);
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index e43071e188115..73f4f8e24bbd9 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4891,7 +4891,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc(sizeof(struct usb_gadget), GFP_KERNEL);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -4988,7 +4987,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
-- 
2.53.0



