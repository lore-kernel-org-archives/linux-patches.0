Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435672;
	b=kcw0wVDEISZpHcHaxqWvgSFadFaUznOFYiBwyX51frdcAwRrEOhGS8Iy5npbKsR0joh8
	 luNjIbB7iPOdhFkay1Cc5at7RQeJJR4GsEQZ/uFnPeKxPFLbGuMrByqj2pqxrEVSY8khz
	 7OQJG2Ryr+ireuvdN4qTs5q6ddwdaQwA/N5+aBDubohzdB9ZH+uD6++PHW6ySL8rh4GZm
	 c7Aq1kVELzFAYk3hF+KNSNMq5o6cfwaIqOcobSNJM4pyW1tcz8vJXNsA7bTj42ExdiAc8
	 0DeGIwx9DrnuLh6BmH0xrOqLKJwIeE9ng3zqFJSQ3lSkSuufs8QvvdfAw+dVhFsbikQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KYw5cm37XYznb26H/0xchSynz99VsAOScfxQhK6BKs=;
	b=I5V4alLVvkBNMqYxOqxMsP06IY3omUWiZiiEjGpEOIfIQQZnPK2GVoy9x4mn4KJifi6U
	 1H1plwOxo8ALoOfFARQyLI+VkUBhHVFyY61XSARDC8sZRdGn9S/dSzLcmgOm/2tXpb4qW
	 5NYtnCaWgh4oRiE6HEPbQk4RLz9GIaDud52SbpYyqfNalkV2XwUFV7bzeU3iazB6disjb
	 nnaqmPI7P7lwSlPEKn68Z5TqN3+IYWc72EkRfhQaAqaTAXPFlIW6ImYpCaF57kpP8azRk
	 oTXdJJGJSfN0QIifegsMKPEWh45KFs9wTBBifJWPmwZnOU1vqQJNYDTUTGoJlxFf6zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrkcqQSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1EA606A31D;
	Wed, 16 Dec 2026 15:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrkcqQSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDD61F00936;
	Wed, 16 Dec 2026 15:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435672;
	bh=9KYw5cm37XYznb26H/0xchSynz99VsAOScfxQhK6BKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wrkcqQSAgmDTWtXZE288Rwq1SoqJFOM2oCtMS2vTBvBl/tFhhrYbz9I8onZqY5i5o
	 3KjUbmiRbDShPuK09baMDSkklnJymkFbIPWkTgM3Idy4neDnPyCQE2/XL+x7hk/3u3
	 oAeu8A+pWEbMpUQZN/nIOG5/JvL+1tgPRcJAya+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksei Berezin <8967858b87@gmail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 7.3 0745/1124] usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI
Date: Wed, 16 Dec 2026 15:48:06 +0100
Message-ID: <20261216145401.446959854@linuxfoundation.org>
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

From: Aleksei Berezin <8967858b87@gmail.com>

commit 4edb1f316c7a1eb56e0ede5bf01360ee7e670231 upstream.

On the ASUS ROG Zephyrus Duo 16 (GX650PI, BIOS GX650PI.314) the firmware
loads the EC-based variant of the AMD CPM UCSI SSDT ("CPMUCSI"). Its _DSM
read function only copies MESSAGE_IN and CCI from the EC into the shared
mailbox and never fills in the VERSION field. The only code that sets the
version (M31F) lives in the "UCSIPLT" SSDT of the I2C-based variant, which
is present in the firmware image but not loaded on this machine.

As a result ucsi_register() reads a zero version and the probe fails
silently with -ENODEV, so neither Type-C port is registered and no
typec, usb_power_delivery or ucsi-source-psy devices are created.

Reuse the existing zero-version workaround from the Acer Nitro ANV15-41
quirk and assume UCSI 1.2 on this machine. With this change both ports,
the PD partner and the UCSI power supplies are registered and report the
connected USB PD charger correctly.

Assisted-by: Claude Opus 5.5 iasl
Signed-off-by: Aleksei Berezin <8967858b87@gmail.com>
Cc: stable <stable@kernel.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Link: https://patch.msgid.link/20261009-usb-next-v1-1-95a2288ad9b2@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -259,6 +259,13 @@ static const struct dmi_system_id ucsi_a
 	},
 	{
 		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_BOARD_NAME, "GX650PI"),
+		},
+		.driver_data = (void *)&ucsi_acer_ops,
+	},
+	{
+		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
 			DMI_MATCH(DMI_BOARD_NAME, "8ED9"),
 		},


