Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436808;
	b=xSQyKUj8VLJBpInYZh3mwI1zw5GLVB156EQnyl9pSRc1aP+OQri4oTczyJt6WbI/2ZXn
	 gu7UnwX4udLBr5FT16wpRSGYrOgW7h9MrF/oyqc7R6ZYunytlaGz+HswJXI/BIrclQ6Fl
	 L8v/y91zZE+hZp1LdciDjaw6xmomgQRTh3TZ3IGtnp40Jsz4glF7DBbs0EGgYr6aHq/mu
	 Waunyu4R5F2EfYsx0Rq1CYPBAJ+5GyoXvGlc3/r2klLS4nuo8DKc0F04vrRqSn6s8wDs0
	 uA+2mRJ3QXbgjEezXvciengsRck+B4iTuPyKKA7CW454/q7MeMA/iUezreFAI3uSL0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aDikSnMTiSldavNxDR6/CKW5IUqam0jDGwGfodHUNwc=;
	b=B00SRDjRbbXwes2xN7+tLj2zYI6/4vnRKUjfQXE74G/1xYJZY++vvNtVEISs8etORXpP
	 0JFFeUjUY2+jtYtTqm4PjBq29L2YfoDNAwQfEleRyV1zk6D6NwE5dkirX3rlAaiUXmv49
	 AjaxZ5+4t2A/g9tNQL/MXPSk5yL4b2Qgqh2yBjFI2TDgk4Exr1NLKubEv78jJbB/+3sjk
	 E6NZ1ttfpjAyvaA880WtZi4B66CRidgq876Pt5/ZKpndAc2FZmqJoB8jjrp2RKtTve3O6
	 po4WN9Sx3xxaFP2D0SwvLvbYRX+tp3tMJMGEl55GJe8nx2ZwKAbalTS5DceuewfMnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yGhtxgyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3166606A321;
	Wed, 16 Dec 2026 16:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yGhtxgyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7551F01562;
	Wed, 16 Dec 2026 16:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436808;
	bh=aDikSnMTiSldavNxDR6/CKW5IUqam0jDGwGfodHUNwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yGhtxgyIfCii3+eZMIkiXdPhhQg/2XmM5jE8S9eykTwJSp73zVFyqrPQFOQFVsEe9
	 eeVNmW98u6uZc88N0R16mSo8vNF+rTQ9kuv9ovIsHMl0F/slFs5bDcXZawrxwF5bIG
	 nI4h8kpcHe9d5xswH3KQE4ih5d/fCmdvnKPpE5Qk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>,
	Nhat Tran <nhat.tranminhk2@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 017/986] watchdog: core: Dont report time left for a stopped watchdog
Date: Wed, 16 Dec 2026 15:37:56 +0100
Message-ID: <20261216145329.819592627@linuxfoundation.org>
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

From: Nhat Tran <nhat.tranminhk2@gmail.com>

[ Upstream commit 7ad760b1be330ae39e67fa0f405bb6518f82c861 ]

watchdog_get_timeleft() calls the driver's ->get_timeleft() regardless
of whether the watchdog is running. It is reachable through the sysfs
timeleft attribute, which is world readable with CONFIG_WATCHDOG_SYSFS=y,
and through WDIOC_GETTIMELEFT, also after the watchdog was stopped with
WDIOS_DISABLECARD while the device is still open.

Drivers may not be able to access the hardware while the watchdog is
stopped. omap_wdt only holds a runtime PM reference while the watchdog
is running, so on a BeagleBone Black (AM335x) reading the counter of a
stopped watchdog triggers an external abort. Any unprivileged user can
hit it through sysfs:

  $ cat /sys/class/watchdog/watchdog0/timeleft
  Unhandled fault: external abort on non-linefetch (0x1028) at 0xf9e35028
  Internal error: : 1028 [#1] SMP ARM
  PC is at omap_wdt_get_timeleft+0x4/0x14
  LR is at watchdog_get_timeleft+0x24/0x130
  Call trace:
   omap_wdt_get_timeleft from watchdog_get_timeleft+0x24/0x130
   watchdog_get_timeleft from timeleft_show+0x3c/0x80
   timeleft_show from dev_attr_show+0x18/0x4c
   dev_attr_show from sysfs_kf_seq_show+0xa0/0x138
   ...

and the same happens with WDIOS_DISABLECARD followed by
WDIOC_GETTIMELEFT on the open device, once the module has idled:

  Call trace:
   omap_wdt_get_timeleft from watchdog_get_timeleft+0x24/0x130
   watchdog_get_timeleft from watchdog_ioctl+0x494/0x668
   watchdog_ioctl from sys_ioctl+0x128/0xbcc
   sys_ioctl from ret_fast_syscall+0x0/0x54

If the ioctl comes before the module has idled, the read succeeds but
reports 59 seconds left for a watchdog that is stopped.

A stopped watchdog will not reboot the system, so report 0 time left
when neither WDOG_ACTIVE nor WDOG_HW_RUNNING is set, without calling
into the driver. This matches the software fallback for drivers without
->get_timeleft(), which already decays to 0 once the watchdog is no
longer pinged.

Tested on a BeagleBone Black: with the watchdog stopped, both the sysfs
attribute and WDIOC_GETTIMELEFT after WDIOS_DISABLECARD return 0; with
the watchdog started through /dev/watchdog0, timeleft counts down as
before (59, then 56 three seconds later).

Fixes: 452fafed839e ("watchdog: omap_wdt: implement get_timeleft")
Cc: stable@vger.kernel.org
Suggested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Nhat Tran <nhat.tranminhk2@gmail.com>
Link: https://patch.msgid.link/20261121052950.287506-1-nhat.tranminhk2@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Changed the bare return in watchdog_get_timeleft() to return 0 because the helper still returns an integer status. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/watchdog_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index 8369fd94fc1a6..91103cedda6b5 100644
--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -432,6 +432,9 @@ static int watchdog_get_timeleft(struct watchdog_device *wdd,
 {
 	*timeleft = 0;
 
+	if (!watchdog_active(wdd) && !watchdog_hw_running(wdd))
+		return 0;
+
 	if (!wdd->ops->get_timeleft)
 		return -EOPNOTSUPP;
 
-- 
2.53.0



