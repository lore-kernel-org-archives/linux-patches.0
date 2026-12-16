Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443702;
	b=ogPM5jJxqd4XjYFwbnmjbESg/qn/JqZIhi9FIAuu1X1j0KLuvCAOY5z3xikp1PA81YYU
	 j8Ll7/Dn/XoWXBA4EjFk/iyPIp28Pwy5FmXRJKiXw1S2ButoCYiiu3Qp7h8ywrENSvbBr
	 ogtOVtRB0NnTqgNFRD7d/gQwnIlXKNgUsSLoATDvAM/XJ2UqFn1ZMPmdy4Dn+t1GLMxEZ
	 +VUI8VQeHfj5E5MAhJtRhl22RZyyJmtqCb+PEix/ZNmGN4+iCcoMI8XCCUlJ+k1HmwbTi
	 trCZsTgHJffr0u/vh34+qYN2LV4k7aqrb0FFeiaW93thqYQpp4Vnjkk4TiVB9r7SUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wW8tI/nc+RVdMUBVqXZu+g5IEkmkHWNLtKasIOXMxOo=;
	b=DbhSNkR8rFPCMy8tPVKyowXncUGidYu25eh1ic/UaneEy6pGhSLAZtOUAz8PAE90/HEO
	 zmU4AY4TXSD7+E+gUPSxfmBTg70A5lsMNhij+KWXs74f4+ftnYZB/dGtFFUqQfDRkTTC6
	 htmg6VG5QGJ5zcdIPzCQHlNiTcixW7NLvHKVnoBT+BuqbrCrhRMPlsvkwuDiIeu3fhRNy
	 aR1hGD8WOSgzcSum0w/bNna3FVnBRP+bsY2jXhstNMcEIpKdWhLTQo0wjRMRzlrHCEb7z
	 I3fbDLZ+r2q2XdMTpewrRWQ9QJSFUvXlb8gczxzqih3ngIbvimAKcfukAVM2zXUL89g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xz6rtoiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B49606A326;
	Wed, 16 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xz6rtoiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674041F01568;
	Wed, 16 Dec 2026 17:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443701;
	bh=wW8tI/nc+RVdMUBVqXZu+g5IEkmkHWNLtKasIOXMxOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xz6rtoiGsr+oFohTix7j1P2ZiAJ3L8Hi+ua+EgHzJfNY2q6bopx8akRRl/FciR7nt
	 VrBxlw8/0OGzHkX3fAz5gCEpHnBjPgllaU/QuzAY4nKKV9n5AUhvNNEs7/h6GL2In5
	 pWUvgQSkjx7nkDDap9FMuBW4zt/mOAiqTBd936cM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksei Berezin <8967858b87@gmail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 6.6 479/631] usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI
Date: Wed, 16 Dec 2026 15:50:55 +0100
Message-ID: <20261216145306.809185258@linuxfoundation.org>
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
@@ -258,6 +258,13 @@ static const struct dmi_system_id ucsi_a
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


