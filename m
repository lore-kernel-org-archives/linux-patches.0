Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436015;
	b=3OCiI7ZmUetRsZTovNj3sihb524U9EVDYl7SXhTFyXFQEnJjCCimUuxknckjXaMBESwB
	 Owqek5FZ+651awCAeQ8WEW6/GYNzZUdqvnY0lnJ/0zBmivaTZp8te904aLGTDgf0EgQBA
	 v7hH8fRvIwDNzOLbtUY/aGxBLUAcaCM3CYxZwsj9chs46QZJ4XkDD7FFvwyJpISRthmEZ
	 Q9MHeU7tLiUdVLLEPUarzU9Jlrw1svXb1+NQlgE2SHXhbE4E3kWwiwfbg8l4ubLzIUCS8
	 Aya/oeWAfJmexsPfJyBm1Zpv3WdFuXTbLFDGkEp2YhndP2nz4DmqMkU7AamTL1DcGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NJw2Aie/d6dVB59SvaD0GNmg79msUgjMex5ZLt1Nvfc=;
	b=O+sIH+B66Ca74Fb7y3QBa6BzbeTdZ1JMJGo9VHY1VXAAc4FPu/h+DYBPDsNDrdMZKitP
	 ej5+0KackFyxNxy1CvsF2bjUf8XildinDqvsl1SzevIM8o5xv7w+6+om194JVEW4ZMiXx
	 A78u65EeALzZf54emtF7BzY632ruVvD2TjL2k4RWyBPOhMQTvuLetd+ThAqbTJ5Bc6sZb
	 PuBH1j+UMlj+7EWyiS+rVpUlo1Imw4zW3MTudPwD2H91efrzV3yt+kheENrXoo9PJDlhl
	 muC6MX6/OdEQtgHBeMoBI7DfufK1WD9EyVEMlAS/9wcofXqx/C49IYsr1mJVmdiNl2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ddlHj4au;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61291606A320;
	Wed, 16 Dec 2026 15:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ddlHj4au
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B540A1F00936;
	Wed, 16 Dec 2026 15:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436015;
	bh=NJw2Aie/d6dVB59SvaD0GNmg79msUgjMex5ZLt1Nvfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ddlHj4aufTUF0U+dyWxy1tUmWQM5hVk22ThGDeVTnBN19ko4W/lLsGdx+iGghrICa
	 pt8vvrIo949Q+fgqlBsGwDJGnuLJlkeTs1EBIHWQOtUSbA9ZslxKQslVGIZ/G5UAfG
	 cs2pph7rqwpHbafxnsgcd/s8uox3rm7/QtR0xjwE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eason <jaojame6@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0867/1124] Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026
Date: Wed, 16 Dec 2026 15:50:08 +0100
Message-ID: <20261216145404.553846195@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1962,6 +1962,14 @@ static const struct dmi_system_id atkbd_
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
 


