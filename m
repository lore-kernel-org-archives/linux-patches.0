Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445484;
	b=LCuwAX/Q7Yyf2CK9FoHFqe7ezmLfkitOAQAgjizkWu6v7XwaeijPIAPasEL5ZpJevw/T
	 9Vzm29sHL6PdzM8ApiYxEg7/v1VarARQSoYf1Y0sijfuqM+VXppVZHK080BMYDuo59Xqb
	 Xio+w32famsWWSp5N6zQKcBlZXNkph2nTJtSIdVtlyZaufYyAvMHoJMPVvlnlWhOald1H
	 Gyv+aiDbkIslMkawBetksKkk/R8x0smJN0ruzlPMwnaZ8zWiiaz2tLEQ0IiI7Dq2xDUft
	 WBICBy3hQaXBKlDwZNqYa/YFkMIQs4fJhNUWc8OaKeuAOJnRd5UBMmO7WDU1vYAkDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Af24ueXHfNxgERxihrmdHTWPbeYD/ZSRlQyYJ+H6uHk=;
	b=jontMgS0tD3V96x695JGlsdQ3sHpIkElHXYOAQWDtJ9f3AYbn34AclCbbVQ8fhkEItA7
	 n42sRhvtuBXZZTnATsRK4ddGulELlg6eMEV7PrmQige3wgzrs7EbNcMtjnF+HmNZV/Jc+
	 kHMblznnp+csmeurU6wsHBNYc4vaa+zSMUr6Hm9aght/oC912JxBpQz14vXtepwq1QRYn
	 ndwUI+0x0qNJDXLO/A9Az48GkU0jCHL3tzs2IsuvUC69Hh//AafxX867Z3AgGMS2kXYUL
	 bJIWWf/tzuieY9UqhX7KecyvIlk+rGp4D8W4rRMsaBVuevA7CrIM3GuPY+4rx+t1B6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j2lSw6jz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71123606A31D;
	Wed, 16 Dec 2026 18:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j2lSw6jz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA491F00936;
	Wed, 16 Dec 2026 18:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445484;
	bh=Af24ueXHfNxgERxihrmdHTWPbeYD/ZSRlQyYJ+H6uHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2lSw6jz22YZbGx2ScfWB1sx0wVCBB1JpmQ1hvSPhREaIm5SYB4AGmblHjbkuptGs
	 2d9LbwZVAfwdjbATS1N6qctJcURiDi99tCVLCw6LdNhc5BLsNf63nOTNMc1j4EGPms
	 2eO5hc5y69jkVEXNMkbfxcM4OQIVbBbUl2pmpXA0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eason <jaojame6@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 477/540] Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026
Date: Wed, 16 Dec 2026 15:52:14 +0100
Message-ID: <20261216145259.427351816@linuxfoundation.org>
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
@@ -1978,6 +1978,14 @@ static const struct dmi_system_id atkbd_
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
 


