Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436762;
	b=zJzvVm23zCcEfUEZibp3zA4jfLroEW4nuNecXcRKJcb6tryu2X6mNGRXw92CaEeVIUN7
	 op1gYZfK/Wv1qzyvhzHMCmagnthS7ZPUs4YSbQreiGmVqg6mloI3wX2y0CniKqiHOz8oP
	 ZOTCn8H+Nh3Y1c6H755Bf0KzCNNnafBDTrnHn25pcnoQ3ArgL93YiGKkvcOJmyQL47LCE
	 Xb86dpyYNuHIDbVPProHYU85tLHfu3VLozMeeQmTgFDs30zBBAJO8pwxbNembpRQbYCQK
	 ThBM6AOOTQDpEGx07IS52/oqrcNOfqP/OgSzSzcrtF2w7CZjrGKzMsp+dazFFidnI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qBZRPSYldEHljQSJxfk2NAMWIwMbQgrnRXFNmW0RSfI=;
	b=EtW2vR4LL4nyQpUnMDSC4Q6BcnHVDEqhpIorNMIqT0zkUtwgeepLUWZFyhXUneW5SLKD
	 vjkEqkqBh9hc1zwGoCS38TAEFEZVe0o/QZlwvrzF70VR9mWH225sJ1OJuFdreIFan9j1H
	 nIAfQvrPN1FY2m2C0f9Thiy7EXLqCzC7aeupLZUXYf4d/XhA8Hw57jQnzHf29OOJfrYWy
	 uKe8lmaoGN6TIhV27Dasxeu3yi0WMGq2cYm4kARe6y9bauKzxbI5PyBjQtx24g0AZrKR5
	 d6prxZNvChCX4UZBU8iiz1rr9+IiMNkLaBWlzopdDNrDEit6pWNbgvlp2cFW1w8g6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LwrIjPeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A366C606A320;
	Wed, 16 Dec 2026 15:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LwrIjPeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002841F00936;
	Wed, 16 Dec 2026 15:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436762;
	bh=qBZRPSYldEHljQSJxfk2NAMWIwMbQgrnRXFNmW0RSfI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LwrIjPeAJQRDkfE5TYoC3ssCXHakartKd+IelHS98lbJUQY/7VLPrT+q4cFHvM1rx
	 LfdIHMqbATZy1LDvo688J06/T2XmsrQ89qE7xAPibRi9uPcm6PiG/jL7DIkHVw8ZgR
	 dguWPSBohD4HfZTOZgHfpR6iCrZZwIN3NpUHlXN4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 048/986] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Wed, 16 Dec 2026 15:38:27 +0100
Message-ID: <20261216145330.717437581@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Heikki Krogerus <heikki.krogerus@linux.intel.com>

[ Upstream commit b0baaf6cbb16bc773d0c76916aac17c44a6cd557 ]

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
[ sashal: Removed msg_out and msg_out_size from the Dell sync_control callback signature and its call to ucsi_sync_control_common() to match the five-argument interface. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c |   39 +++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -196,6 +196,37 @@ static const struct ucsi_operations ucsi
 	.async_control = ucsi_acpi_async_control
 };
 
+static int ucsi_dell_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
+				  void *val, size_t len)
+{
+	int ret;
+
+	ret = ucsi_sync_control_common(ucsi, command, cci, val, len);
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
@@ -219,6 +250,14 @@ static const struct dmi_system_id ucsi_a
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
 


