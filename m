Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444072;
	b=EFIm1MPqPc0OlwDRjAStIw6BP6N7lA2PKD8uYUYThUtybAnWqWDyPLIKo2YKNZ1+uBkw
	 Ly7+GiSJQ+CL2bfaS9yYrzI+BVVixTfC5JpVQegrydx2gZc1+LKgYhqBv8cEouaPM/Po0
	 GJF3E9iaUdXKctNJay1p3zJFMC9L7t794XQOBP5f2sn3OFNDrR3aPNjOoUD9sRwuxZ1bd
	 NSU8+3KaumnM5x4U67LH4WddwKFMFq2a7PJp5rmDc9xFATAhLD2QMFpMxJPEcvrG1LU+e
	 2WviDznn4Y8Y5F4wlsYwPj/wwvY2SLvACWEG2Gu23LfrswqA0DUak1E2S1+IFttUUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KxEJrlfyVrPlP7nvwv/oSkX9ugFzyrmzM2/WNGxdstc=;
	b=vb2gCa9ElUtGGFymsTWFkyGw3vfcuUWUATg0kpja1ZcEz0BwVTNmaEHw1DqmjZqUNAKS
	 FLO3lNBrTCFhoADr3i9P9TkOzYkfpSrKjIYtuY+A7UsPqWUmXFKUOHRyL/atwaQEq8ERm
	 r/7i91DrwCNSKkwhx16pIPJxP5b0UNW90OQNKjwKhJwYTO9rFvofXV7S/cTKO1dfrW7vO
	 du9ORDJUvaGq2ePRbK/Cg64U2mFAV+1Bz68veXxx5S1ORGbe5lXX18n2GnAIOSVev45za
	 lsHku+zD5/Hsdch9f3305epNo7z16bl3uA7gsFDMh2y7gfJhhSvJBVrqguVNrqdCiog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IrRTMQ9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E13606A33A;
	Wed, 16 Dec 2026 18:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IrRTMQ9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A1A1F00936;
	Wed, 16 Dec 2026 18:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444071;
	bh=KxEJrlfyVrPlP7nvwv/oSkX9ugFzyrmzM2/WNGxdstc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IrRTMQ9YtZB9PC/s0HNFGpvK0JwshiJ7B9M48+k6+CtGoBBgcROJVblyr5/XNJMP/
	 ItV6hANkaxSqD2qBkZ4Vs/VW0fAPXycX4Hkxlq69WsjJuKG8kgi1D6Qj65RAbqPDEz
	 31S5Oc2Et2rC+caGO+mupRXFP0Z4iohSeB71xMZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luka Gejak <luka.gejak@linux.dev>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 573/631] mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion
Date: Wed, 16 Dec 2026 15:52:29 +0100
Message-ID: <20261216145309.441900540@linuxfoundation.org>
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


