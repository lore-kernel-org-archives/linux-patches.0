Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439546;
	b=cv4bfYoBJssqID1uENXz6FYEFHuWVG29Yr6LRgL36P6PzWCM5AHwFvOwpPhXT+FMrOLc
	 wj7JF+hsmLqlk03Cq3JPnUS35VLkHlgq6kcmCrMTE4AMIW11bNh5tTMuXLhL+/aXXT3TB
	 zvgs7Y4lnakJxvshePTaoBQCJz7GybyGUiqxiobuf1uH5aB3TltQ8T6e/cY4cCtoF+iXC
	 WFBucFgdh+AXURxCtGJCsuKliOdjTBAcE626gUfEG2RdReFIN2x+GCcgXwR8eyKlJOcic
	 Pdb7bX+u01h+l2bwxPYvh5AawNEfNpA3PDPUJHKWfSYkLQDa0pplIrrSfM3W52TxgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0mbO6nTbpRREgkKAGmJ/bFqDyjIx+CPN1lQHhMJIsks=;
	b=TH2MRjHDzXaXW2z3oI9lYr7fyHSA4DTCkswADxr0atcpv/s8VvQCGGm/iSAmFesnuFay
	 or93uWx1eMSsW8uUvnA/src9r4uoLyQetZCkKcUr9+2FL1D7um9WAwmu5iK93hVyFuTwx
	 Q0bbztEzi4R4lgO96dwG5c5WewBsBDYGyX9HnY8hB6J9V81VV+a/IvE4o05/eAWaYfxIu
	 CRUBHvISXcSDGxttvoC8txJqeizn6yULEApXLs0sZdpO7AcM9s+O1V9PGcofh+bQLWF34
	 r9hxqemaMhWzBw0gTZBhRsVzU8UechF4ncmUqNbpLJvRH1SZvhSNNeqockN1Czy3SDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Chy28DnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29778606A320;
	Wed, 16 Dec 2026 16:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Chy28DnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29EA11F00936;
	Wed, 16 Dec 2026 16:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439545;
	bh=0mbO6nTbpRREgkKAGmJ/bFqDyjIx+CPN1lQHhMJIsks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Chy28DnIeUqeTG8qwZWkHWNEfHWFHgNDegxxYfwDdSLnEC9IbhQNSlIyQ5rkgTlNR
	 GmIEa8UyLtSSYtWONwAGHm0xExdQQt2ofSFp1g205Iha5cVBwPlNi4IXGt4zQZ9sNe
	 gvG9JERZaeGvq32WZSkt9E2HefQOQ0xO53aMnwtk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eason <jaojame6@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 735/986] Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026
Date: Wed, 16 Dec 2026 15:49:54 +0100
Message-ID: <20261216145346.534755722@linuxfoundation.org>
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
 


