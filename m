Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911551;
	b=d1rQ/aDLEcBdoo7BlfRGvuf5LW+J6K1P35NrKO2qnNSm4z7HcM6fNJkIdlAh5Ngv1yFo
	 /N0naJUs/P7oGIcjYULzZ8GSAvD8KWPa+OrRsTH/LZgNg8Cs7noiT9qS7AgFPEJydF7Fi
	 QBum7o4aXKrl69mT2nbYsmGTJZjrYVVZxxfSHKS5J27AasZ2dhXSCRuPmXL/edrBnTFxe
	 dYwI0GIVaj3V/V+EqEtgJR2I5Zuc2Z7/L0kg0SPnlO9vGWWPEgW/donCFoAoEmJ0YyCgx
	 MH6M7oq+rP8LtgtjljF4RXqrpvPzfNl9ESposhLNj2rBuMzARYUeNeXAcvv1KUiLl+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t8GY0bJLllLtXQAH8DIvyu+tr69ny5nbXb9KFM2JTsk=;
	b=b+Gh7dB/7hpqL6tcJ3Rq1VXlctYM1nrf1ysofqxSZlTiYzwbU5w19BME6EVaJ3XZvf3u
	 ZGqhC9WqZhH4NUP3G2aGBr2NCyUdUgyCUP5p7RrjWgrsEpwnCNm+BwaT/UcCZ+NZ/IAmS
	 E/1dt4ZJBd79aAz2qtPdXbynvdps/kc6seTDua2/FCIGXSQ7WwkCcigY3983C/M5/SaNw
	 yrGJaFVKq5mrMjWeMc/cK9Zts0tFp8vMPsgs6sNQpCv54m2KgBmBvfE6kT94xvo6gtLop
	 WwskXVDFfX6eeSyj0FyxAFRRGzate7FpcB6w9F8VJvdDyMywWH4he7A3b2I5N7TytLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e8K6Iy68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A99606A68D;
	Thu, 10 Dec 2026 14:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e8K6Iy68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CCE71F00A13;
	Thu, 10 Dec 2026 14:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911551;
	bh=t8GY0bJLllLtXQAH8DIvyu+tr69ny5nbXb9KFM2JTsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8K6Iy68JhrbzUlkTvO42hm7iNDMXRh5idhwKhLX2y19VyuRzW2VldRrr7GQMNE+0
	 OVAft6TvItKkNzV2BA4bwv8i969bnQGGP4To+loztXb/ypKyAKvVwLTWvnv3q3/VKP
	 qI2rHT/QGoW2o0ALAjdnSMLPcllcqUE4c/jevOEo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 7.3 507/509] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Thu, 10 Dec 2026 14:40:54 +0100
Message-ID: <20261210134036.798789323@linuxfoundation.org>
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

From: Heikki Krogerus <heikki.krogerus@linux.intel.com>

commit b0baaf6cbb16bc773d0c76916aac17c44a6cd557 upstream.

On Dell XPS systems, the UCSI firmware incorrectly reports duplicate
or extra DisplayPort and Thunderbolt alternate mode entries with
conflicting and malformed VDOs when querying alternate mode details.
This causes the kernel to retain an invalid VDO descriptor, breaking
DisplayPort Alternate Mode functionality during hotplug events.

Work around this issue by clearing the UCSI_CAP_ALT_MODE_DETAILS
feature flag in a DMI quirk matching Dell XPS platforms so that the
driver does not attempt to register alternate modes on these systems.

Reported-by: Manuel Knitza <manuel.knitza@googlemail.com>
Cc: stable <stable@kernel.org>
Closes: https://lore.kernel.org/linux-usb/CAMRbua4xZfsQ0FXsrfq=SCbyZa1n=Aw5UrD3bEaU41d+J3KmXw@mail.gmail.com/
Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Tested-by: Manuel Knitza <manuel.knitza@googlemail.com>
Link: https://patch.msgid.link/20260911132850.1580669-1-heikki.krogerus@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c |   41 +++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -216,6 +216,39 @@ static const struct ucsi_operations ucsi
 	.async_control = ucsi_acpi_async_control
 };
 
+static int ucsi_dell_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
+				  void *val, size_t len, void *msg_out,
+				  size_t msg_out_size)
+{
+	int ret;
+
+	ret = ucsi_sync_control_common(ucsi, command, cci, val, len,
+				       msg_out, msg_out_size);
+	if (ret < 0)
+		return ret;
+
+	if (UCSI_COMMAND(command) == UCSI_GET_CAPABILITY && val) {
+		struct ucsi_capability *cap = val;
+
+		if (cap->features & UCSI_CAP_ALT_MODE_DETAILS) {
+			dev_warn(ucsi->dev,
+				 "Firmware bug: broken altmode details reporting, disabling\n");
+			cap->features &= ~UCSI_CAP_ALT_MODE_DETAILS;
+		}
+	}
+
+	return ret;
+}
+
+static const struct ucsi_operations ucsi_dell_ops = {
+	.read_version = ucsi_acpi_read_version,
+	.read_cci = ucsi_acpi_read_cci,
+	.poll_cci = ucsi_acpi_poll_cci,
+	.read_message_in = ucsi_acpi_read_message_in,
+	.sync_control = ucsi_dell_sync_control,
+	.async_control = ucsi_acpi_async_control
+};
+
 static const struct dmi_system_id ucsi_acpi_quirks[] = {
 	{
 		.matches = {
@@ -239,6 +272,14 @@ static const struct dmi_system_id ucsi_a
 		},
 		.driver_data = (void *)&ucsi_gram_ops,
 	},
+	{
+		.ident = "Dell XPS",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "XPS"),
+		},
+		.driver_data = (void *)&ucsi_dell_ops,
+	},
 	{ }
 };
 


