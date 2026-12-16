Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436062;
	b=FtT/PbeOvkarKa1DI7GYw8OZ3jtTRgozdBJDgeOd/H0j/DzTBiaV42Yi6DVUm9U4SV1R
	 LMp4sHABsNThMrkUK0RJK3rivgAkuGpSBsrMKrBgFkUMVjBXwJ+2GB5u9EHTMxYGZixhS
	 Y6CMb7fhLD0QaUsnBuKAmMs0rz5h6UcgexhxeQjWob9Br47wZp8+025KP8gNezlpPj5Gs
	 IDV4BH4deV2HP4tQSvRn7gOhenrGvt9PMqHixWDFBrzQwvCcFXdfO1xyjuQL+tkKdgxRd
	 NMU6AloUAumFTQhzUaH4AWL4aBZaK7EYI0Rv+zdA8RliCuQujG8gee4s08c7TFw19KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z0KnqHRYhN/uh/nz3bzo+gog5SuRuQXEpDfisPtYDRY=;
	b=mPAM90ovkftHCHtHEhK6yw5NDaZ7CWNiGaZ+g7VjYMteE4AU4RcGwkY+fHgR1B9iXMSZ
	 a/J8tBblcF1PdAULqYgRF0fAz55gExeA9meymbhUIgYVdbdglr6AsoULDIWALbZL28vAj
	 X1IikKGpP9lXWCllmTlRauWo64miqhPco0eWEhZFoEmLgbP2StI2Az+LpB+egMoPoVIVV
	 QLt++IBtmgBQl/UWuDx0An92qzp1RNQIJR1fzdIeO+J1gD9JZOyFZZkKGNOCdxKXZfHKb
	 mWA1J0VL8gj+Td2x9b+AAewqgnYylhxhS34Zl+3NKMZeaCVdzUcjSUDjG4DjHfxlcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZOXMapIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAEC606A320;
	Wed, 16 Dec 2026 15:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZOXMapIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED141F01562;
	Wed, 16 Dec 2026 15:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436062;
	bh=z0KnqHRYhN/uh/nz3bzo+gog5SuRuQXEpDfisPtYDRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZOXMapIppdE4hrZHcdI72iPk8Yt15wBUPnaIafD2fojSGXWyvgJUE3qn1yDZAAZOS
	 5iBbdoPj9Slysv0SzPyx7HNlnxfhSPb3VMCXlbcuPcq8JNeBK/en1BWGGkuzIBSb2D
	 UA9hvXOK+TZSkQsVaivnSf4pSEvTHvCIsCMCr1/E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luka Gejak <luka.gejak@linux.dev>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0922/1124] mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion
Date: Wed, 16 Dec 2026 15:51:03 +0100
Message-ID: <20261216145405.891649289@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -373,11 +373,32 @@ static void sdio_acpi_set_handle(struct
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
@@ -417,6 +438,7 @@ void sdio_remove_func(struct sdio_func *
 	if (sdio_func_present(func))
 		device_del(&func->dev);
 
+	sdio_acpi_clear_handle(func);
 	of_node_put(func->dev.of_node);
 	put_device(&func->dev);
 }


