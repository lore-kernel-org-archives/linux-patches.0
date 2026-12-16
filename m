Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442497;
	b=rxXvRLdzmZmwNYkwCazfoJu13R9CCrC21mlYYxbZ2y7u+1KKQUP9xc0OhHTXEQaBPLGw
	 LOkiICuDsm3S15IjmpqdCTnSvgQ8ZRt6T3eILDyb098iDkDW2ynCAZb8G3LlZFDviNMfj
	 KzdOwP5sRBqiFKdcW969ygXS9eN0ws81BQ5nJajKY9/TKFfO8FYxGJWTwOPEYmSLdvwyL
	 sHHaKCi6zXlDxid0nyjjH9Nxv6uYKgTuJ3h7tsl41dKgC8RWL1CWPK+acP2shf8nFoO+p
	 oB8DwmKv+6EQCqC9Cok8x8QZAizkUF693gK6sAGCjK57N6dSSqcOS18QB41hCSeR7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YB9xK0+PpNnLvdTVnPqkJ7ZSTBurepIN10NJ0e03T8s=;
	b=jZqaUV/W+eaSljrAjZ9TplbjgrfZVGpEMufViYFpnV97/js8nq8ndd5EvTVEmijIDVrk
	 e3Rp8jmCZ4PM27aw5O9nzdA4Dwybc1yDh8z25xIUZx0uVH1pgsm1Cu1ZgQWAGcPiH+BC4
	 bEjhlqRNYmuDkzO/DYpTL38oP6bI99HjwgcJvNJOa0zFGAXFx9cBr99tY6InpsRlBlZGE
	 BjPgdiHbAGcftUiPLL/GPR6E2cg/MNQec4VYQQMfFTAfyqrXS997yDjd5tahe96pHfgTN
	 KTW1Mg09lX/UkL0zdv3H4q01WpxsuFIA0h53LWy3hu0JmExkS25279iyqmvdL0SsH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lIuuPWRc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C44606A31D;
	Wed, 16 Dec 2026 17:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lIuuPWRc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793E71F00936;
	Wed, 16 Dec 2026 17:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442497;
	bh=YB9xK0+PpNnLvdTVnPqkJ7ZSTBurepIN10NJ0e03T8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lIuuPWRcv2bQpAyDMO8JU3Qak/BGWqKuXQasgojm71cGoTMofBcqx2aE3nfsKmwzS
	 PKwkYwN9g4sUTJyqfCmDQ6dJWplSs9+WlohWWKAX7Sq5xm4gv7Q+KT2f2dkceyUZjv
	 iPHYFrt0ktANp1S2WEFDRXYHVmSIfzrg0aHyHbtM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>,
	Nhat Tran <nhat.tranminhk2@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 057/631] watchdog: core: Dont report time left for a stopped watchdog
Date: Wed, 16 Dec 2026 15:43:53 +0100
Message-ID: <20261216145255.536150041@linuxfoundation.org>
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
[ sashal: Changed the bare return in watchdog_get_timeleft() to return 0 because the function returns int. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/watchdog_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index e2bd266b1b5b3..d093b01cd4788 100644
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



