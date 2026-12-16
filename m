Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441613;
	b=dVxREEAFeXICNJBqBEeWGsiyWZQ6jdwM2g7i00EdJTz6MklFkjwM8Z9MOYNFmUUByAc1
	 19QfCtlvIQJm7yG70WtC+z6mGp+8z7gzv0KuV5pzJ5uTi7pf1ihMwLWXnMEEGGo2gVLhz
	 KovN3M2E3jVGXId4wgk13VPKewTqb95f6ClLludRU4PX+zDQouhLONT32Kl/Z4H75x+Fy
	 nUoTlLsV+bpgt1CA/MjMu1+xnXjC64DB0E4RYPWyD/+giUZBZOrWPn98LbeOoV9iHJ/WY
	 TKFZ6K/0UJUbXUWR50LMylUnfzkHDq0UNLh2up99yW16COrKrDKqELjf3JmZAvWoF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wtyjofe9DlvOvp6TPxx7uOc5NjqOOulAteoueR9suC8=;
	b=NxcG4KnDaZ7RSloy5cTlA1WgmyLhBs2HAsJBDf957UWjvNRU54DcQxH5unD52SfhWRrJ
	 a/6Z+ldcRbLDgsxIj7BBMLCpst5/JeJdqa3nrGuR5dtkg6RI5EAdZXCL7DMbcbvA8qjgw
	 CvYNFU5W/sP4L/XfYVfVLuxHEBM8rDrsRjgr6CCr72OCyOVg1lgV/Lae5FqfPkaYFvCbZ
	 P7Gtp/vBxNjf7g+L3Q25nWOKMovB098DTblR0/AIqyDO74wPIRDWsLisLYRlfm8d/Myd7
	 evoTJt9avJlPZnfk+z+usY2df0evIvxyWZudC45hKkv6bUVUcGO6fQfxK5kQ/cM4gNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btTaRZxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2CE606A31D;
	Wed, 16 Dec 2026 17:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btTaRZxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800C61F00936;
	Wed, 16 Dec 2026 17:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441613;
	bh=wtyjofe9DlvOvp6TPxx7uOc5NjqOOulAteoueR9suC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=btTaRZxdEN7TseigUs08mCSUDegm/3TSfNSlEzRWgCZ1wIUAx3Tf3rj3HWTB3dkKc
	 9pvWHofh4/iXVF3ODRpyLNrkrQi4xIRtLUAH9Vpud9o60Zz+YZvn7W3rbkj208BSg6
	 F1QDwdgdUZMnJ0NelGT48XKN6ZKD+sTvFCQ2rCFo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 486/747] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Wed, 16 Dec 2026 15:49:16 +0100
Message-ID: <20261216145319.112402049@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Moved the quirk to ucsi_acpi_read_message_in() because the two-argument ucsi_sync_control_common() does not expose the reply buffer. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 399a55c7d524e..5ea06c722b5a5 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -77,12 +77,35 @@ static int ucsi_acpi_poll_cci(struct ucsi *ucsi, u32 *cci)
 	return ucsi_acpi_read_cci(ucsi, cci);
 }
 
+static const struct dmi_system_id ucsi_acpi_dell_xps[] = {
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
 static int ucsi_acpi_read_message_in(struct ucsi *ucsi, void *val, size_t val_len)
 {
 	struct ucsi_acpi *ua = ucsi_get_drvdata(ucsi);
 
 	memcpy(val, ua->base + UCSI_MESSAGE_IN, val_len);
 
+	if (UCSI_COMMAND(ua->cmd) == UCSI_GET_CAPABILITY &&
+	    val_len >= offsetofend(struct ucsi_capability, features) &&
+	    dmi_first_match(ucsi_acpi_dell_xps)) {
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



