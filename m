Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868854;
	b=5j1TdZQAWNq5i5kHwo5Ihao45ClwsPLdnV0y3kgKy07K6Vf/MQhAH59PYM9OyIe7BQ3K
	 EpUzRo0wHkge2Nma0eOglbjQK8K/mpd/nbTZOwRjlwpNe4zmg+iCqIdz7bO4gcxAyd2JJ
	 X4ExXiASHg1TnA7zx45cX63t5Jf83tI9UoKhsBswDxlchbo1kX4BEtzGPcnwrTz31nwnH
	 R79bm300aMhF5MRu2SmMDDaN7s0M7I+WMyMdI3clHkNqSZQJCjulwC+4996WIewKQORuH
	 d5qqVTd1IQ6m9XQ5SX06PdweNTN/KuQ+tmRLtvREMGB9NWBY2XoHFIUaZfe2iqyk1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KZu9edoxYnpd/cXCP/PTwJEqHe6peouWAK01mjqS9W8=;
	b=DOgSnxc4WP8H5zUvpRzFwCeSSUNsZLV6NeqkxZiwP+kep7Y0rBpTdK5e3w5Qo7bicdtC
	 smc743uVoRWjxcnjIVXFzg/BePADlTEO3acWA91270tSqPH5uPXL+f+S+1P5n06uPAMg1
	 uq0LhgTYCIxPyDL5NdJFSyuwtIN+mjPhqs4vlhvgkK/4tuCb56yUYAlvkjvlsTaOZIw4i
	 1KMnx574CpJ8VcB+tTY4ry2BgLknQNxt98bCR5Us81p524LjOzQtzAjmireM3b+vunlER
	 KU8QdJcTZ/CzVML6QE0mm8EkqtY5eC0MR54roQm9VChIoqpKQi95pmAR5P0vJmjh3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tilsJOAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DD3606A31A;
	Mon, 21 Dec 2026 16:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tilsJOAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EABB1F000D9;
	Mon, 21 Dec 2026 16:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868853;
	bh=KZu9edoxYnpd/cXCP/PTwJEqHe6peouWAK01mjqS9W8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tilsJOAtOtDOMZMiaa/myLIvvvnV5ybXTbjBxT/skHoAjfny/+d34hfvM8j+2ooSZ
	 zvtbIpZTsN3CpsRgPou59ApdhiNJ29tqeoPGVWORhv+6eECSZg2ex5MAGmD6WrGo7s
	 P9rUo8FS/l9jMJVRvMdSS+SRnWmw5xWOR9wj0Bx0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 126/359] watchdog: booke_wdt: wait for the other CPUs to update the watchdog
Date: Mon, 21 Dec 2026 16:50:26 +0100
Message-ID: <20261221155109.002703217@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -180,7 +180,7 @@ static void __booke_wdt_disable(void *da
 
 static int booke_wdt_start(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_enable, wdog, 0);
+	on_each_cpu(__booke_wdt_enable, wdog, 1);
 	pr_debug("watchdog enabled (timeout = %u sec)\n", wdog->timeout);
 
 	return 0;
@@ -200,7 +200,7 @@ static int booke_wdt_stop(struct watchdo
 		return 0;
 	}
 
-	on_each_cpu(__booke_wdt_disable, NULL, 0);
+	on_each_cpu(__booke_wdt_disable, NULL, 1);
 	pr_debug("watchdog disabled\n");
 
 	return 0;


