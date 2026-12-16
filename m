Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436263;
	b=qQ9DT8Kz1zD9PvpbOVAXqI+D25KNcVEQdmhEGkmrNAJ2Zj+M+Fo5rYWOJPtm/CF+f7Il
	 NECxEXPKcmDKZR0YFbK46PNFuwXU/jdaJJl4bdW6g+CHKnpYoO4g0qHJpQtWGa+odmdb4
	 KvI8ZM4gVbRBo/OU5/JLssjm7Bto3Tyw5e2DHMFYEG4yzvFVjbg6NY5XP5ojd1U7I03n/
	 sCee1x9ny/eDkPS1FeroYO3MvhmDAeyMaX3vcXUblLn9lltTKY8KDTEMTbj/p9HoQOOPu
	 TpURyWwnWJolPfjd7jBemCvVm+rj9la8r7rHH1Fx7g6H4Wq7Cy9KwulibMZ0dvtKojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B3Cv8EQG4CMPrp0/L0uIk8cN79EmP05xRGy1eOciCMk=;
	b=yB2FQnuRX4aq8VPgFrhvWzWFV7veHbXg8wItLTHm82EszIbGUnQC/+UhmNgKRfJ9fnBa
	 1UEHqHbfjoybD1vy1Mdjf84sxAGfmHtqFldgC7KL79nIrBbeTtjhmiRaF08+YpHoFaU3V
	 HSgtOFR6dptQ12gLhauW4RjvzMnBcjEsO6R1mfuljY7Dezp/y7sd0LqVmGsQr8CAnYZO0
	 WKlyx0kLonC5EBuXD3/3Tf7xtQNIZ4AfVNDdr+9DYLvtD51cwt9ySvvGA+DYpDv2lUqFx
	 z02+sqBO/ZDtu/zvZ6otzC26WpWppJqnC+Wop+KtaYzxl+/7bX/1MbYPoVv9ARBYRrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N66K1jPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9EB606A681;
	Wed, 16 Dec 2026 15:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N66K1jPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE511F00936;
	Wed, 16 Dec 2026 15:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436263;
	bh=B3Cv8EQG4CMPrp0/L0uIk8cN79EmP05xRGy1eOciCMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N66K1jPhbl6erwvPtLQUJu/szIIA/uOnAhAUNdFjdOoOkUIXYmbrx46NrZME2/dCM
	 fxkSRflSNgs4wPinnuJdrMCIuq0MNm66s9HeOsNWLDps1bfwUliJZQ4FRBNRQZKTQH
	 tBV1inza/xWOgZI39dmebxZDyk7dm2nqLRcgMG2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jan=20Sebastian=20G=C3=B6tte?= <linux@jaseg.de>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0994/1124] pmdomain: core: Wait for device link removals before dropping genpd->dev
Date: Wed, 16 Dec 2026 15:52:15 +0100
Message-ID: <20261216145407.685626912@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2348,6 +2348,9 @@ free:
 
 static void genpd_free_data(struct generic_pm_domain *genpd)
 {
+	/* Pending device link removals still reference genpd->dev. */
+	device_link_wait_removal();
+
 	put_device(&genpd->dev);
 	if (genpd->device_id != -ENXIO)
 		ida_free(&genpd_ida, genpd->device_id);


