Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443543;
	b=BWyQrGlKP75d4y1jh+0LHMwDEgIVNKJK6UZ7lvNWm/GTcHyCLW/GWgreDszlRcj/qUr7
	 r0f6B46tTDqg96KJtRZNu+OS23f8zDfC1i8yPwJ1EbHrqg1AqptaqaxIGdNIo7MqNRRa0
	 x+la8wDJpzH7BGR91IU8nFz7zYd8zLoRgfanB6xw3hFVLzCOGwVNmAPi/eMaqv/NJnkdN
	 Zk3Y7PjJY2MbuiHrDOvLCYSLgWpdMn/ZAaUMyspFniMisPGXm0rbnvTbOPtUZYUdVBbgj
	 agbfUbEJavjxhmRkwrcMW2d6pHl+HNWI7Qlfkviqq/vVmWYgF5/dznPLU+549iNfxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=noyrPQ0i12RL2PtAULxeBqoLkU0Qy1sNCFaXkkDnmlw=;
	b=kXYPF6LdUuc9vnfBNvpFE7vPCPjgGFBS87kIrmpAUdEHdj3emXoO99l8CMi347N5DoDQ
	 6P5sDQJmDI5EnGFVD02uYo0tvz3fpgXdXOIFDBgfKc6M1M350l89r0BmcnEbyp5YQDi7u
	 x9ohvCDqEVtfASJRRVslkP/ewHvogQMFAnlD8QeA/zw6JAjiGAKaNNkww7u/84/aI4RnB
	 1qLF1EFCdSOfH2kXuSh7CXFDwOmYF+Y3TOlRGhaUzNHAsOC+63WwCY0UIz6y1DjYJ3EMP
	 WuayRK6woM3qtLNSsM5NmFnpFzRZfkvb23GOB/iPI2u7lfG9kFaeE3ZJaB+m4xWy0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vSKzU2m+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8217C606A321;
	Wed, 16 Dec 2026 17:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vSKzU2m+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D059B1F01562;
	Wed, 16 Dec 2026 17:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443543;
	bh=noyrPQ0i12RL2PtAULxeBqoLkU0Qy1sNCFaXkkDnmlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vSKzU2m+AFryW5SvQz5a7DwieEi0u2F4zZsRX9jO5PjDG+QCXx+NxxXiQwViBYIH4
	 vHwrpwdGPcQParSIoMh9+gej3a2JclCrWtRskmx1htrF5dTtV+YHn3U6+jzpmJAFW3
	 Yc6cD+0jnTfiXfB4ZfklJMb+OgVIJ2Jse5bVKaZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 423/631] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Wed, 16 Dec 2026 15:49:59 +0100
Message-ID: <20261216145305.246770225@linuxfoundation.org>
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
[ sashal: Adapted the Dell XPS quirk to use ucsi_acpi_read() because the newer UCSI callbacks are unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 2da6c14e34a5d..000794387095b 100644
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



