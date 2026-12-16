Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439827;
	b=VPvZvH8cRQYcz0xjTboUk5kB5ZuBm2kl46kLdn9H2zk1xsVBaEz9naowzwFChLSTNZtc
	 IM+yLyIc6mw7WQlm0cIXeI/xkN/heO/gW1GqFWRGXMJuw4oPRVQ0ZMTKPwSCUlk82vgd1
	 On8Mh6D12eD9fFFEseC+jHWxJj1VWRrTefpXUEobnfSzWm6ktb3NPlCoN1Kp6pTK6jE2+
	 BW+iKfHiZ9jj+y4yH3pt5AW2ptvysWEqH0GBKyXK7ZlU5ocwd5f8g8xUIJV1eEGFUwrYC
	 EFzdThVIEIOJM8RuzoyTsivrG4N8FEO2OVI/ysaIIqzvU68HXjhbACpy8OshbQPlN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E2LAX7A0RJHBYzE2FVaXsGKFglaOWJpgs35AoYJgkRA=;
	b=uzmrSoD4J0/8IHknei7Or2kGGEVaVy13mU6yDM5HLO6oxzCnoi6TNoSQ3oro2caRAHMj
	 KSTn5LvIr4UU9ai0gLZbYCQ+tAvpy4vtOo/IXJJItm5E/VK9cgCvgp8ER0ntKKP6ytY6e
	 jBySHpzEDKyGxQfUrbbidWJYyEAqajkjJhE+WBdnmc1A6Nn1M2079G05cTO/yxUnM3rIV
	 C3BXtxXR/eUc7KJIgVW4eeE0dX+vYhZFQpEhSjoYYN6Wh4GC9AFNl8LiWSUIgoiW5zGVM
	 Au2ntql+F8jTN/mU95JgJWzxQUhIL5+Kx7ntDmKddyExkeXFioCZkaa5sBfD0TkebjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sxa6wW18;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92865606A31D;
	Wed, 16 Dec 2026 16:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sxa6wW18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53EF1F00936;
	Wed, 16 Dec 2026 16:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439827;
	bh=E2LAX7A0RJHBYzE2FVaXsGKFglaOWJpgs35AoYJgkRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sxa6wW18QSU3xAOiVq7H9lgJo9IHV3DyRVQynrROliswkMG7Eyc8JY52G46ypsxMC
	 eI0O6jeqXmTll+fzNrr+FJWeEWis40YF/j4Qkx/z/IInUcuCk675kgiycX9RKSE7D/
	 C5UhjCSdyepP23Lajf2Dh2lx1gIOEuQ38DCyzMFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jan=20Sebastian=20G=C3=B6tte?= <linux@jaseg.de>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 834/986] pmdomain: core: Wait for device link removals before dropping genpd->dev
Date: Wed, 16 Dec 2026 15:51:33 +0100
Message-ID: <20261216145348.912356627@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jan Sebastian Götte <linux@jaseg.de>

commit e279833a5362089b65aa512299782fccfc66e1ea upstream.

genpd->dev is embedded in struct generic_pm_domain and its release
function is empty, so providers free the containing genpd with a plain
kfree() once of_genpd_remove_last() returns, ignoring its refcount.

Since genpd->dev is registered on the genpd provider bus, fw_devlink
creates device links to it, and those are torn down asynchronously.
Nothing made genpd_remove() wait for those teardowns, so the provider
could free the memory backing genpd->dev while the queued workers still
used it.

This is reachable at boot on qrb2210, where the firmware rejects PC mode
and psci_cpuidle_domain_probe() removes all the CPU PM domains before
returning -EPROBE_DEFER. The bug is asymptomatic on defconfig, but shows
up when enabling KASAN or INIT_ON_FREE_DEFAULT_ON. In some builds, it
causes the kernel to crash a few hundred ms into the boot.

Call device_link_wait_removal() before dropping the final reference. All
link removal work is queued from device_del(), via
device_links_driver_cleanup() and device_links_purge(), which precedes
genpd_free_data(), and flush_workqueue() waits for it to complete.

Fixes: 18a3a510ecfd ("pmdomain: core: Add the genpd->dev to the genpd provider bus")
Cc: stable@vger.kernel.org
Signed-off-by: Jan Sebastian Götte <linux@jaseg.de>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/core.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2339,6 +2339,9 @@ free:
 
 static void genpd_free_data(struct generic_pm_domain *genpd)
 {
+	/* Pending device link removals still reference genpd->dev. */
+	device_link_wait_removal();
+
 	put_device(&genpd->dev);
 	if (genpd->device_id != -ENXIO)
 		ida_free(&genpd_ida, genpd->device_id);


