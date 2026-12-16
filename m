Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441812;
	b=VlcZ7DG7T+opxG7YIhpsLC8K3taVTGB5ENbRZnx+adIQ7AzFhfuCjUe6hLyIMIhXpUAa
	 6g+hrPKzI39H0yndn6tZ63yTetfc5u5SYX9sbyPfOQA72K4DqWHIcouF5EP6348jbT0fJ
	 ODmsAxnQcQWYc2i3B3McvEDcPZBnR/QAligxcGZOTs9C84cWU4BviAmwnN2OvptRL2PFC
	 SiPYP9EKUTxWfjjnNZulpyv0JCjQD+5OWkGFxc8XGQ90z9XXIr206plb9zIKmTzVp02rL
	 c2TzmEN+uhxhQTVd1/kEy+ohlxbcJQi2m6GMt9rxOD9s86dV7FNlqv0RIxJHgTkolgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2oZHaRvsLqe4qu0d6dmLJGJ+MT/4Rmh+b0aXrT7ZKbQ=;
	b=Wdp0cZ2vmHImi766vR8eat4ovkuEhd+uYWXKHU60byfIg1wNbwOeLtyd+zH3qsrG5dve
	 4+h1OlQywsrNjt63rOl6aQLyab+QtIWpGfwL+9gQz+9Jc6b0UUc+yDiUETNniIs7QK6KR
	 ypt7/m0xsfgaLR6U0rvZFfwvMZUzhvoYNdYy5l8JpjSxGi3H80VJIK9pRWzmw4VAozdJ+
	 Pfs9ZlUAxtHuvsx+OA4WKLsyGse3p/eVbaDYQ/r+OyicxzxC0bWy2nnWCVnKUbAKnTsUL
	 9zRIiI/8bwbDtXKXKXqIMPl4FRiZk78U3YRXLrXhQMCzkqdPT53UZE1i2fkUCQ8YC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mb+DcZOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C78606A320;
	Wed, 16 Dec 2026 17:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mb+DcZOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D76A1F01565;
	Wed, 16 Dec 2026 17:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441812;
	bh=2oZHaRvsLqe4qu0d6dmLJGJ+MT/4Rmh+b0aXrT7ZKbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mb+DcZOFwe6qF2FpzvnV6i6USlToCSqSRRFqS8JIu/Lql964kIm2N/9u0nos2R0BB
	 GMiXz39zXr5V8JoOYclKwn+huVkx+VmPhAv2RFh/5dBJFxYn2+qOVHk4LBHzBOMfr5
	 3sWI1XF054r55IuxZkTeKAHwf6+A1ycBWxnoiWVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksei Berezin <8967858b87@gmail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 6.12 559/747] usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI
Date: Wed, 16 Dec 2026 15:50:29 +0100
Message-ID: <20261216145320.825347234@linuxfoundation.org>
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
@@ -243,6 +243,13 @@ static const struct dmi_system_id ucsi_a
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


