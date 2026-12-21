Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869685;
	b=gLa3YSjCjvCf0lw2XqkpkecJQoJVIIjT7nHbBCISg2nxHNWvTij0tfqBY0lsZtdHMC8c
	 NeBY3JTcioZn9UpTZJW7u9R5kazfErKSUihzj361OfE94l4gZRN6fF+514sk4cbrLQka5
	 0krCAmNrv++0Vuyz30EvaPHtZAWBkVR+1p+IxWeZhksfOuhlWzel3EIbSpIU2XRS9elzx
	 VKvSWlWe2HVgFd3pUw8soBMgW7RrVHHd5nhsrdh3UlhCjrI5n1uSjRC/XxCedlzbCsUxK
	 V1FyNRDimDam/+clxKttRRk/EHuY2MbrwbbB5pADmt5bqydPwKz5BiL94gebTo/Nvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ihmQm5HxuwPkIklHHVmZLYYpGbXoRXJktetpa1G0R4Q=;
	b=zt1eTLNu7FnKtg6/C9Ac/oMsPKodDDu7qLvqh8jhDCNHaWSZNPkxiH8jmlTjtkwUJgJL
	 +Ohu4SXb+EVn66WFsLqiwCzinB1c/iDVW/mGmB/1zPHhGeIEurC/HCaHKVhoXzx6aXlHs
	 Hl9FAL6oaaaC4cYaT+DRo/mml20etD//6Zk4m97lGG/yGtgqT46EfDrXJSTYG4CZSYdgl
	 tMJcVh4CmMA94WnnLkyFvmjsbACswEtZS5GQ4Tn6+mjkJPt1YJ2Eu9IqlPCl8XkaMDkUr
	 V6Cs0oh9XhuhnNZ8OlJmnJOW16zkCUb/7wK89v9fjsKMBV37kAsWjGrjI7pk9ZrNP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k0zdwVJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B71E606A31A;
	Mon, 21 Dec 2026 16:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k0zdwVJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCF51F000D9;
	Mon, 21 Dec 2026 16:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869685;
	bh=ihmQm5HxuwPkIklHHVmZLYYpGbXoRXJktetpa1G0R4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k0zdwVJAUvCf5NOJC8IrY7fkza0x5zgYcsx1Z96jyPLvHkaKjdr65T1vyb7ccCbSW
	 Akg0V0y6fllDLAlweONd4TORkBhALDAdX2Cu7331+FOMqk5Y+jlcg7LLA3oIgd3ywc
	 /jL8i6dRqKqSQB6to+3LYhgpiVeqkl/S1gHUlrE4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 136/336] watchdog: booke_wdt: wait for the other CPUs to update the watchdog
Date: Mon, 21 Dec 2026 16:51:17 +0100
Message-ID: <20261221155106.498949332@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

commit 1e8695a6f621a287927d96c57d7a3d5677c7138b upstream.

The driver sets up, pings and stops the watchdog on all CPUs with
on_each_cpu(), but does not wait for the other CPUs. When the module is
unloaded, it can be freed while another CPU has yet to run the function
that stops the watchdog there, and start, stop and timeout changes can
return before every CPU has them.

All callers can sleep, so wait for all CPUs.

Fixes: f172ddc61ad7 ("[WATCHDOG] Fix booke_wdt.c on MPC85xx SMP system's")
Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Fixes: 6ae98ed186cb ("watchdog: Propagate Book E WDT period changes to all cores")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261212233710.415874-5-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/booke_wdt.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -127,7 +127,7 @@ static void __booke_wdt_set(void *data)
 
 static void booke_wdt_set(void *data)
 {
-	on_each_cpu(__booke_wdt_set, data, 0);
+	on_each_cpu(__booke_wdt_set, data, 1);
 }
 
 static void __booke_wdt_ping(void *data)
@@ -137,7 +137,7 @@ static void __booke_wdt_ping(void *data)
 
 static int booke_wdt_ping(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_ping, NULL, 0);
+	on_each_cpu(__booke_wdt_ping, NULL, 1);
 
 	return 0;
 }
@@ -179,7 +179,7 @@ static void __booke_wdt_disable(void *da
 
 static int booke_wdt_start(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_enable, wdog, 0);
+	on_each_cpu(__booke_wdt_enable, wdog, 1);
 	pr_debug("watchdog enabled (timeout = %u sec)\n", wdog->timeout);
 
 	return 0;
@@ -199,7 +199,7 @@ static int booke_wdt_stop(struct watchdo
 		return 0;
 	}
 
-	on_each_cpu(__booke_wdt_disable, NULL, 0);
+	on_each_cpu(__booke_wdt_disable, NULL, 1);
 	pr_debug("watchdog disabled\n");
 
 	return 0;


