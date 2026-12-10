Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911454;
	b=ZX4PFnUFzjbjH4v0zxHSkzslJgKk2tXoLTxrTMVkOYt6QkYcpzC/gB1G0GVYCMz512xG
	 Fl7yuY8DzkPeOCqoIJ+JQeqB+/8coyoz/BemihdomhHi4n2CzvITcg/5Dduh2L+jfYkKI
	 S81ebbvIJw4GO0F6zxn0zLkJfw0by4+9Hxb6PH981M42VuKJPra6L1aByqasR3oypqBEg
	 rLAyFWd0p07C08CMKXCsiHjKcIVkFhMvnTX3ZryFlmVKX/LlFFjvZVV+q85Qf20IpjwAE
	 lgoRjxIWorQS9T7syaoUrjuHYuLgOygv58NqXnixuENXPz56923EAoT9CRPxHaqqQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N4oGUcXCvfAgTvynSc+uAsLZ6Lu4RNXVmZREhemuMHk=;
	b=NRPp60YY2FdQirPGRPb5x3TvSgHij57aqE7uaRe0M1JOHX1AJKrmbxwO22g3AFz/jBow
	 MW5cAKUhB0ct7UVAEaMhg5xR+DwSRJfVn+8SNC2JzZdMBFvfSSlkHRaeS35eTUzZlMWNT
	 Jnsdn9G/XpLnMaOnEbDUKI2bOTslog/F2aJuRzZMDMft7i2g5cVTyA8MnpQsJw8euz1u9
	 4b3IjZjf6spIs2vdtue8eJfRjG38p1WoKT7oGyFmgM16tNw/obdQTZFhUqclagMDBihqT
	 CcG2bqQaCUeHN0XPOLg+O63V6/ncNu50X3TitqRjwtJkM95j17z8R90wNoqlZxQilCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L4ZUrLN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAC1606A68F;
	Thu, 10 Dec 2026 14:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L4ZUrLN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBF91F00A15;
	Thu, 10 Dec 2026 14:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911453;
	bh=N4oGUcXCvfAgTvynSc+uAsLZ6Lu4RNXVmZREhemuMHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L4ZUrLN3SQWeZ8PeXhxD4pW+E/gxA8MH/fNJeAaJXfKizQAM0mosNlL6T16MVoRPU
	 9EXUmV1haKPTKt7Epi8tvsISYvNvJ3cQIucHMkYg6nYGkeoruolZvitcQNii3qSfnN
	 oouvQgImUyxMlc8tZI6wFbNc1LlAnMTQ2ZNQH5l4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>,
	Nhat Tran <nhat.tranminhk2@gmail.com>
Subject: [PATCH 7.3 471/509] watchdog: core: Dont report time left for a stopped watchdog
Date: Thu, 10 Dec 2026 14:40:18 +0100
Message-ID: <20261210134035.844641091@linuxfoundation.org>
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

From: Nhat Tran <nhat.tranminhk2@gmail.com>

commit 7ad760b1be330ae39e67fa0f405bb6518f82c861 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/watchdog_dev.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -430,6 +430,9 @@ static void watchdog_get_timeleft(struct
 {
 	*timeleft = 0;
 
+	if (!watchdog_active(wdd) && !watchdog_hw_running(wdd))
+		return;
+
 	if (wdd->ops->get_timeleft) {
 		*timeleft = wdd->ops->get_timeleft(wdd);
 	} else {


