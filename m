Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445330;
	b=nUvw7KCeFssCcKTgTxPcPgWNs1TVzX/PSw27mP6xTWfSWUWNwpu6k50HUVnjDaE6YkcM
	 cSdbt/rsmYPm4QMyylGLxFU+BLee6cb8m0XeJP2Y2yMhLCUEOPvwrh2rdQcSsqcgzR8Bv
	 7VVwfRXV2+85Pl3PcWqAUlCn9WYVzFVDxBJ+NC1xmVv6TJWXxzBzWQIN+nnSCsd8maIZ6
	 oAD00U9DWJBc/PuA1aBHwOYBYGeVC4TIZoTGaaJ+iCy/vaHOJcrQ/EIDn5FD7enpQcNUH
	 2jf3C5pMm/agrdm3pci1jT+XBU57BUFmC4p3YZZs6MNUMPqvx32jJjHz5FTHp2i5g/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=51A6HmVPZVBJ+3cYi+14bNs/QVHV5mVUrBFA9c/FLqg=;
	b=MMZaQHPPZ6EOnXJjvYIj+UwLOKTw5u2+WNby0B6AtgpgwUvkNvNnyXJ+t1jYhRNg2g6h
	 7dkAkyj6JxSpky+V9OgvkPpY7gDKvaMwX6uSndEPifzdXQ71aGSKhBFqclOfg3CCDLMDO
	 6TcAkH0J0CrmWIdnoqi6A//qyja1Boh2hUfmDABpAkQ9X3fAo4OSdldX9QsT2t77hhsoH
	 XKQt2UG45gvFtXsHNCX4Yf3C5TNaXRjNQu+wQ13rAiZ9j5oPCNnkZmkk28ksp3/qFYMbY
	 hFkbRZ//D8MUVh53ZEVhSPJDIaQiCThGx3FFOMwSP3JsuolCs82ahFxtCaIN+MQfZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e3LDbQbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44362606A320;
	Wed, 16 Dec 2026 18:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e3LDbQbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95E011F00936;
	Wed, 16 Dec 2026 18:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445330;
	bh=51A6HmVPZVBJ+3cYi+14bNs/QVHV5mVUrBFA9c/FLqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e3LDbQbDr3i8O3zI78+ob15KZ30zE7EJlqpvmWbmvBMHQId2pypk454XHDyZ2FS3r
	 pmNEyLQ9MFm/1XXFoM5Vd0yulU+i4OxDJtR3fwUhoWZMpnEjfo0WAopHs79WQ6hgrE
	 +5cgivQwV+ajVExUH51t7W3wh7AsW/Aii4sNPFcA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksei Berezin <8967858b87@gmail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 6.1 423/540] usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI
Date: Wed, 16 Dec 2026 15:51:20 +0100
Message-ID: <20261216145258.000854390@linuxfoundation.org>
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
@@ -257,6 +257,13 @@ static const struct dmi_system_id ucsi_a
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


