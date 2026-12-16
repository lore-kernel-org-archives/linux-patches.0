Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442140;
	b=ZNQyiK9MLv6rGmy1tfzo105oQJHcFChU4G0IS3T1W5cVq/9OHc503quDgZcrvXgnkKhW
	 lSCls0TBtHVK2BQzaGerC4WMNNVrzXIEVPC2TTl9dfNTC2rJmBw5SWyLP4n9ZdDyfjVCn
	 EpoMLNByL195TiKW4KYTwT9UYC/xQdRv/y5Sex5/GlYS+zChFKX5YUOPX1+xb0rP0WPIA
	 aSrhockY7kRssg01AOBOel8m61+N87lZwLLrSUeEFD8KEWfluGHWXiMeErXmmSy8Hdk1f
	 nFFlA3Hty7y0qOMGJf1NLTa7VC9uiPxu8hGC2X7CSvYIpjI9S9WuMOf8pig+MFl77MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5GSIjtgs/HhHFYLHd33nfLlZkGT2B/Q6PEKG1o11hXw=;
	b=LpdsRcJ5R7A3qTQIAbfmZ1saWh1FIpkLtEdV2AJ3lXQLftt4aUdzQOtpVcLrazpl/Y0M
	 ePAi/SdNSmRdmGg2yk1KdvKi278dPYgE4mERtD7jx1N9Q3Jlx1ZVexQhlgAYiiIVYa9GB
	 68loYclc4r5tXi++TO4z7Q0kTQ3yWEC8voE6Y0+eKV7SVQdVo1jGvE4PCX6kwx6fs03+C
	 s46Pu4z0xZpRTfQu3IHqbQ2OeSJceY0Q5udHvgbfiYFKDBXANGSXcEYBWwamwVbP4s2LS
	 eVKI1cBuRIwSDx3JWpsejPkErEryfoGcVEUtW0FZOOnLgwXmVSJSVsV4qYgMuofpNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e5A5NlSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD30B606A31D;
	Wed, 16 Dec 2026 17:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e5A5NlSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E01E1F01565;
	Wed, 16 Dec 2026 17:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442140;
	bh=5GSIjtgs/HhHFYLHd33nfLlZkGT2B/Q6PEKG1o11hXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e5A5NlSJAkfkBg4T/+CC3xcikOgORyEJkmtarEFIKaOWkwIobLgBu4YANUdj+4wmU
	 xU7YHbD3ErarFtbfruTDbjtF1bUpnylEUoGcoM0KBS4JEZzdFWJaqgBpRQuJVmLyP1
	 RNHmF2y1hRDfGiQRjNuVvxob2jjOXNgUGw2zpmgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eason <jaojame6@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 636/747] Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026
Date: Wed, 16 Dec 2026 15:51:46 +0100
Message-ID: <20261216145322.656253379@linuxfoundation.org>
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

From: Eason <jaojame6@gmail.com>

commit d9d5a6e06fb3d048e7facfade1b1180320b3701a upstream.

The built-in keyboard of the Xiaomi Redmi Book Pro 14 2026 (board TM2426)
types in GRUB but stops delivering keystrokes once the kernel has booted.
The same failure mode is already handled for the sibling machines
"Xiaomi Book Pro 14" (TM2424) and "REDMI Book Pro 16 2026" (TM2425) by
skipping ATKBD_CMD_RESET_DIS in atkbd_probe(), which the embedded
controller that emulates the PS/2 keyboard does not survive.

Add the TM2426 DMI entry with the same callback.  Testing without
i8042.dumbkbd=1 on this machine, the built-in keyboard delivers key
events again, and the driver now registers the LED class devices that
dumbkbd used to remove (input3::capslock, input3::numlock,
input3::scrolllock).  Writing input3::capslock/brightness round-trips and
the Caps Lock lamp follows the key again.

Tested-by: Eason <jaojame6@gmail.com>
Signed-off-by: Eason <jaojame6@gmail.com>
Link: https://patch.msgid.link/CAN52AYs19_b749avEjT-1ZaNZs6qp+3YyTHJgxRiAJTLyhJedg@mail.gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/atkbd.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1991,6 +1991,14 @@ static const struct dmi_system_id atkbd_
 		},
 		.callback = atkbd_deactivate_fixup,
 	},
+	{
+		/* Xiaomi Redmi Book Pro 14 2026 (TM2426) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "XIAOMI"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "REDMI Book Pro 14 2026"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
 	{ }
 };
 


