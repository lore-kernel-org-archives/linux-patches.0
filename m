Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445552;
	b=gbhNQB2VD8AYZJBmd+OwuEprw/7XTlgL67nSPSFJGDwZ03ZWylQCbu/QYN+VGOlnk4ns
	 SEspDw1P2OUCFTMhUbzYq0Y+uj2k6La17sITcZJFRhxG86lwplj5zBJSnx/cs95Q99YTc
	 slkOZ60iNLnEMcrTdBjoz+b+HsQ/D+Kyf2Y/8Mdo2Lhu5iG1vllwbxD5utXFrr6gH44Jp
	 FkEliZS2n/p9MJ/YpMUrC9fSUQLoA30LB54uBKJkjMVRKYDm2gPecbnpMYGSLBGCn3stV
	 Ch/VOC8DEmMib9+C1vbW6s5BPV2jnMds00+arwZvMBp4+n7fQxvNPfNF67IfynVbCIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSdXlzQvYOANSlQoyMWXkL1OKCL+xboWaGxxyfT73UY=;
	b=HSoCbK/7I7n2sqYOH2l6slVcUDDiMK03p9WfqAb4Pyuy4dAylgWZ4rQYAvzqTFED1CXT
	 UkrVC4bOTlvjfKurrIzeBCpABrd+OpGeayzbNia+/tvkr/MwjUkRj3eH4PfgzFTvuLgSA
	 WY/OyD0UUly9EK444mLDxMami+uG14LEVgwarvdR7idyE3AEfNTeKJ02Isn9Oi+IE5f66
	 kqWT8rlKXvFEzMgaRcWs6UHneqoy9pzwGtdUR7hahiehHUj56Z1aLUEIk/ySLBseH0bs3
	 OMUtdD4+jwkIWxDl7ComrhC39YCX1rQT/SWxo/80QNbDRQOLAcasFYe0NZgWDIcPpvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UE0RevHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114AF606A31D;
	Wed, 16 Dec 2026 18:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UE0RevHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B781F00936;
	Wed, 16 Dec 2026 18:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445551;
	bh=tSdXlzQvYOANSlQoyMWXkL1OKCL+xboWaGxxyfT73UY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UE0RevHYfq+/8E8Y5UfRMjui31qvw8OUUZhC/irJHVULtef9qktoJ1BhdWbKsnJbr
	 napoib+X1ISszFNm+BRGqzbnjwqfCQhr2HvZkYUFeBSpXDJ9PyTm3Dxp95vajngU6a
	 zSbiKbpbizp3u8ho+aoO9HQU++5bVdUoGxO2sSyo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luka Gejak <luka.gejak@linux.dev>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 502/540] mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion
Date: Wed, 16 Dec 2026 15:52:39 +0100
Message-ID: <20261216145300.076900610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

commit dfbdcb06fcece552909e9f24e1827ddefad627fe upstream.

Many MMC host drivers call pm_suspend_ignore_children() which allows
to keep MMC cards and SDIO-functions on while the host is suspended.

For SDIO functions which are in the ACPI power-domain this causes a race
where the host may end up runtime-suspended before the driver for a SDIO
function loads and probes it. When the probe() loses this race this causes
the pm_runtime_get_sync() in sdio_bus_probe() to fail in the ACPI pm-domain
code with e.g. the following error:

 ACPI: \_SB_.SDHB.WLAN: Cannot transition to D0 for parent in D3hot

Busses using pm_suspend_ignore_children() for their children should set
acpi_device.power.flags.ignore_parent on the ACPI companion device of
their children to avoid this.

This is safe to do because drivers for sdio_func devices should always
call sdio_claim_host() before doing any IO and that runtime-resumes
the host.

Add the missing setting of the acpi_device.power.flags.ignore_parent flag
to fix probing of SDIO functions sometimes failing on ACPI systems with
the error mentioned above.

This brings the SDIO func handling in line with the SPI and I2C handling
of ACPI fwnodes which both also call pm_suspend_ignore_children().

Also add a sdio_acpi_clear_handle() function to undo this, since the ACPI
companion device will stay around after removing the sdio_func device.
This re-does the ACPI handle lookup because acpi_device_notify_remove()
runs on some device_add() errors and from device_del() clearing func->dev's
fwnode pointer.

Fixes: eed222aca8d0 ("mmc: sdio: bind acpi with sdio function device")
Cc: stable@vger.kernel.org
Closes: https://github.com/MocLG/rtw/issues/2/
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/sdio_bus.c |   24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

--- a/drivers/mmc/core/sdio_bus.c
+++ b/drivers/mmc/core/sdio_bus.c
@@ -348,11 +348,32 @@ static void sdio_acpi_set_handle(struct
 {
 	struct mmc_host *host = func->card->host;
 	u64 addr = ((u64)host->slotno << 16) | func->num;
+	struct acpi_device *adev;
 
-	acpi_preset_companion(&func->dev, ACPI_COMPANION(host->parent), addr);
+	adev = acpi_find_child_device(ACPI_COMPANION(host->parent), addr, false);
+	if (adev) {
+		adev->power.flags.ignore_parent = true;
+		ACPI_COMPANION_SET(&func->dev, adev);
+	}
+}
+
+static void sdio_acpi_clear_handle(struct sdio_func *func)
+{
+	struct mmc_host *host = func->card->host;
+	u64 addr = ((u64)host->slotno << 16) | func->num;
+	struct acpi_device *adev;
+
+	/*
+	 * Re-lookup adev because acpi_device_notify_remove() runs first and
+	 * clears the fwnode pointer of func->dev.
+	 */
+	adev = acpi_find_child_device(ACPI_COMPANION(host->parent), addr, false);
+	if (adev)
+		adev->power.flags.ignore_parent = false;
 }
 #else
 static inline void sdio_acpi_set_handle(struct sdio_func *func) {}
+static inline void sdio_acpi_clear_handle(struct sdio_func *func) {}
 #endif
 
 static void sdio_set_of_node(struct sdio_func *func)
@@ -392,6 +413,7 @@ void sdio_remove_func(struct sdio_func *
 	if (sdio_func_present(func))
 		device_del(&func->dev);
 
+	sdio_acpi_clear_handle(func);
 	of_node_put(func->dev.of_node);
 	put_device(&func->dev);
 }


