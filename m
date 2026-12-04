Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381484;
	b=e83fBqf6Aj36ITCWGjwiKCPC6uFUh3tKDB9X+2oGI11vlIQO49zDcbSbbjMrYV82ce0D
	 2TRECMncpny0G8lX5R3m+yPP5PNAwDkRunhbUOk7y2AxCsd/Q2ZI9N1UbW+hU1fzf1KKz
	 y4VxuLHtIiRXBFUCFiUUvSD/3BCh7HabT1VxvcscOgqmmRRu6O9EgVIL5NbzExZIwTvIS
	 C2wiemNgHWR9Rqw583Ebt5dj4WIeuTQhWvIsXjjbzK0nXb5w5ZYm/0PuD3Kq5cs0g85vH
	 9OleyYKP4HnJ0aeTXv71Dk549vNty+ga6/YTll3ZSbF3GDZ1nbQ2f6n/CrfG3xCnEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uiYiKHcvsL+WwvyNAMgqGWonlA00xWOe9DAPxL/irDA=;
	b=rAWn418lHZzkQEljMfkFvhGttzC8HUBimCGW7juLNlNI4KCj9ZH7MaZsBPfZXqXJUD+x
	 /a2+y0j2Qk8NXgdH315Sy00ZDsYo0CnmZXdMTLWCZxWHS1vs+VckRWFrWyzKkl/ouKyHU
	 l2WRW9MQ5x9JeDHwoG1EEi1KQbY58mGts1jsCc8FzGRwgDzd1bneW9ZF2BN9ymhE8echZ
	 g0IeYNXPg+FF2ifQx6s1SpUDeCDax6nL4DmyOIB6/612cItT4OJ/UDiSUAlVWncsTl4EC
	 rCZ6RKOP8KuUwuQZD47KcbQCE2VKsJb/7+Z7gFssaR7f3FWbdgrbv3XpWZm2kbS0DpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HoxLTwBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A57606A330;
	Fri,  4 Dec 2026 10:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HoxLTwBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985741F00897;
	Fri,  4 Dec 2026 10:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381484;
	bh=uiYiKHcvsL+WwvyNAMgqGWonlA00xWOe9DAPxL/irDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HoxLTwBbQ9B3C0dAtXWXF/r5FbJpFBQpc7NYTf2W0TZ169yRH4QWjN8KJpQ5aMgdt
	 sdNOlRby9NaTjVyWlV5/qQM8PwVIm/P3hTiiEefdy+uW0ocH2+kZ5s26yJNvJLThMY
	 KcrKx+acyKU4wiRbbPVmYmwqyggovfG5wPpyY9v8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yi Lai <yi1.lai@intel.com>,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 724/742] gpiolib: wait for pending label frees before cleaning up desc_srcu
Date: Fri,  4 Dec 2026 19:09:48 +0900
Message-ID: <20261204100654.313942312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

[ Upstream commit c901e8fddd3a23353bb12c9d93b9a5fc482ac8f5 ]

desc_set_label() frees the old label with call_srcu() on
gdev->desc_srcu, and gpiodev_release() calls synchronize_srcu() before
cleanup_srcu_struct(). synchronize_srcu() waits for a grace period, not
for queued callbacks. Once the srcu_struct uses per-CPU callback lists,
a label freed by gpiochip_free_hogs() can still be pending, and
cleanup_srcu_struct() warns:

  WARNING: kernel/rcu/srcutree.c:706 at cleanup_srcu_struct+0x239/0x330, CPU#0: init/1
  Call Trace:
   gpiodev_release
   device_release
   kobject_put
   devres_release_all
   device_release_driver_internal
   platform_device_unregister
   gpio_sim_device_deactivate

Use srcu_barrier(), which waits for them.

Reproduced with a hogged gpio-sim line, setting the chip live and back
on a 4-CPU guest with srcutree.convert_to_big=1: it warns within 60
cycles; with this change, 1000 cycles pass.

Fixes: a86d27693066 ("gpiolib: fix the speed of descriptor label setting with SRCU")
Cc: stable@vger.kernel.org
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Link: https://patch.msgid.link/20261124-gpiolib-chip-removal-v8-1-aambrozewicz@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index ef71c353e724e..4b0e7d066497b 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -898,7 +898,7 @@ static void gpiodev_release(struct device *dev)
 	struct gpio_device *gdev = to_gpio_device(dev);
 
 	/* Call pending kfree()s for descriptor labels. */
-	synchronize_srcu(&gdev->desc_srcu);
+	srcu_barrier(&gdev->desc_srcu);
 	cleanup_srcu_struct(&gdev->desc_srcu);
 
 	if (gdev->line_state_wq)
-- 
2.53.0



