Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445205;
	b=5eKmcNZolEF0Pj5dvWPSYmi7uelWImJAHotLPTIl++jBdNWu4GUCD62qBdv4kHBQ7oev
	 WSj7fSr7iIDGg6+v/K+qvVWgj3gmAEtRJCZSFw0oNa/0y5o8i6EBi/XrWLmeyMac+e857
	 HmL9IKCQGNNhz76W9asEA5ZTIEXTHPNK1mLvWdamWpCUR8b46oH3AKBhZVPk0WB4hM7VF
	 95+fhaO5bSRHAS+trp5+xS2Ajp+5NddDHOvHrxtAUhD5HRMbYSeZupS+XaR+TrThjuxgt
	 Jvs9xCaH+qjetgsMg5jFFKSOevyCW5VqcuQboEp1my1JjGdylaaL2PrYG0H2pvVO3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gc60D+4cmKFaAtyCwjIcyAp64EkQINVsdMxtMMF7xfY=;
	b=oADkXrfFCbEr7D1bss9B1Wa2VQSmVSog4hZg3Eu0ZL9nNtL3SW8nmPIVsAAujHVp8K4x
	 7n3+/FR4K53Qazxi6KP1L/CxGisTdb9d3j6ZqJMisgjFFFQ+vp+KP8wpj/KDKKAKwhcE9
	 +RZ6ll/qjSYTiY5BV2IwLfjcBbDDVOyCxfipu5sh38wcoqGUGiUdzLowRDceVF/CV//tC
	 uuGBn0K4ZXEAA3IaLySjBJfwF/355Ar12MOEpRtiNA3iPCxL2upSaTTpUSC3GjAKksaQR
	 e0pVABLRrHDfbN8KoLpKtHlUXljZUh492NvVWzoAPGgcYcYeOeASZ8wE0ZNSGC8SUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RF8a1des;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F79F606A31D;
	Wed, 16 Dec 2026 18:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RF8a1des
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F071F01562;
	Wed, 16 Dec 2026 18:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445205;
	bh=gc60D+4cmKFaAtyCwjIcyAp64EkQINVsdMxtMMF7xfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RF8a1desjIngA/nD4mHEQ/5GhgP/bzhHvt3BdX1OuJLemlG7biyoMhdYs2MdVwjLB
	 N7iIbFXQKIk4DBMZjqMywTebevwmvbzdFRIC7NJFYfT4ScnAXoANSzj24F5xBGcjL9
	 ja1HrgpVtKxD2a3Bsu2/EyQwzlmFBUyomwNwgFuE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 378/540] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Wed, 16 Dec 2026 15:50:35 +0100
Message-ID: <20261216145256.760549350@linuxfoundation.org>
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
[ sashal: Moved capability response handling into ucsi_acpi_read() because the sync_control callback is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 47630be780ebb..9014b02bf0ebe 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -46,6 +46,17 @@ static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
 	return 0;
 }
 
+static const struct dmi_system_id ucsi_dell_xps[] = {
+	{
+		.ident = "Dell XPS",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "XPS"),
+		},
+	},
+	{ }
+};
+
 static int ucsi_acpi_read(struct ucsi *ucsi, unsigned int offset,
 			  void *val, size_t val_len)
 {
@@ -58,6 +69,19 @@ static int ucsi_acpi_read(struct ucsi *ucsi, unsigned int offset,
 
 	memcpy(val, ua->base + offset, val_len);
 
+	if (offset == UCSI_MESSAGE_IN &&
+	    UCSI_COMMAND(ua->cmd) == UCSI_GET_CAPABILITY &&
+	    val_len >= sizeof(struct ucsi_capability) &&
+	    dmi_first_match(ucsi_dell_xps)) {
+		struct ucsi_capability *cap = val;
+
+		if (cap->features & UCSI_CAP_ALT_MODE_DETAILS) {
+			dev_warn(ucsi->dev,
+				 "Firmware bug: broken altmode details reporting, disabling\n");
+			cap->features &= ~UCSI_CAP_ALT_MODE_DETAILS;
+		}
+	}
+
 	return 0;
 }
 
-- 
2.53.0



