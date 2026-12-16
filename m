Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439261;
	b=D03XxT5mEJzGoNOKgHxwmiFgTsGX/uAOaabrpAntR3NzjPfu6fnsSOmw/0qd68SMDZLF
	 sNR7UbAtS6pL0k1BsDTAMzfd5T6TTMoIsab1Is9fRDJf7R8R28Ux5kv5yiFiDuZLPOrhl
	 1FspT8oXajA34D43IlXgmKOsnc5DxW1hr2/dtq2Yr539XmQ8trh+hVfGGCLc36EAxC7fT
	 xKayt9FI54Id9z1e/qjqqGQsBiYWz51wnXvBw8tbPdabBOfTflj1VdU2y6vNlKBHMA7b2
	 Polui+x6HquI5CaUnFhzJTGHb+NHiiVBDUIXOpiej/SIlyb3I2MfwXzlYuTj+qPqOSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S4tQCi/XBX2FPjfbmJN3UeitC8UbVsH9XzIQioisOfA=;
	b=m1dPHDNdEvUUa8Wod0bIN9+TghR1WJEHFNSfvmO723lB7DpNsWh/2U+jkNZQdelLdTuG
	 z+fj2Y6AQBKq5GVPEgvdyQ7YQR8S+K3pGxKy2h/0TFFQr79xDSCgS0Z8jFtw7b+y8DOko
	 FyIT56OyVYci3viTXrj7gyVbQxJVEHkqbJiRqByAdE8Sb8wopEI+jymt43OyQhzpSDXeE
	 pw3zasQm/7HOX/eOMefUtOjPEJ0mUf7Ev5z83CveGQ/7toDzbQhEoYAeiFwWlZYU8zB2I
	 DK5l+KjKHBBUC68HtgQ2+6KmtuWTS5wcD3E4AaeIu392sGth8TYQn1wHOW9sD2aPHww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nf2Dclfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A359A606A320;
	Wed, 16 Dec 2026 16:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nf2Dclfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96A61F00936;
	Wed, 16 Dec 2026 16:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439261;
	bh=S4tQCi/XBX2FPjfbmJN3UeitC8UbVsH9XzIQioisOfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nf2DclfaYEFlRXL3UXY0uB2aCPNuyJKmwdhmkUBvaJNC9PSty3v0UQy5HzicPY719
	 6D+/VCdjKNBYnbzbEUshGEFBlHPuFdeEGHPTAHCuXZ0R+cFJpUXEJ0OseWXE62J13L
	 lcImA4IRGhjj/tNHeRl4RqSpxgD1sQRRyQ2FysoY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksei Berezin <8967858b87@gmail.com>,
	stable <stable@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 6.18 632/986] usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI
Date: Wed, 16 Dec 2026 15:48:11 +0100
Message-ID: <20261216145344.050159857@linuxfoundation.org>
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
@@ -237,6 +237,13 @@ static const struct dmi_system_id ucsi_a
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


