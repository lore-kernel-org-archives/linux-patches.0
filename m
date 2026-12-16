Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443870;
	b=WaHc1PCXzivB7DbNxaqfQy7scOgxIW+sE2ng5BBu+vjjG29NpbppO8rwY8pGO25zciRw
	 uZ7/1IQQ7/9DtrCQiibcXvtpxfGWb2UI3/odaT1P1Gy4VLKvyi1Qn3P/wL3Jh5KDSqDbv
	 mDPoh7O3KgdvkOP18QjxDJzoxYac1/upd8wrhfdT5i1uvmTj/zMxkVBxU3l2lbluhk28j
	 ITqjXYLUyKCH5+8k5nvWjF8rHdzmINyu8+QYskbaxEIA4sgV0/4xd+BRy5Ser43l3oNBl
	 hXDYdRCwIUVVlmqmFZBbN6hxDfZ1WhLtKaOU7KsY5+E8Y78CT2lhBsCTtAUWgJz3BsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/s8eY03r+ePbXfEVidgEqVriAm4cfx9fa9YFLI6BPk=;
	b=ipJFA++ieNTssZzvR63wiAmk7Q4wvLbvNEFt1UMmH9JFK8uWZxAbPMPSqGZcTWE9bK1U
	 aaTnY2jjHj2cNU/7rKl/AmkKYPtbNlAPKWbKxC+ZiZCz3FUuB2oYv6bxLIvY19XdQ+Lm7
	 82hqE4r0uHMdD9sZxKIS6iSZ2DpM5H7v3IYp8s9zFuLHVaQRC0ot83OHpOHXA4CcHlxdq
	 SCeAOiPqRfcAwMusyMuQr1kco74Qwv6RM6cWw7guglMaqxdG3b3HUv/MTYS9AEw2q/JS5
	 qEqdboKvGzx11UuLUcxEWIyTd+Lr/0Xe1roOXWRpU763essnB1j7I+1JmKZ3xtL5P1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iX0aUIut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B80606A339;
	Wed, 16 Dec 2026 17:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iX0aUIut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8B411F01562;
	Wed, 16 Dec 2026 17:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443870;
	bh=A/s8eY03r+ePbXfEVidgEqVriAm4cfx9fa9YFLI6BPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iX0aUIutpW8Fsyz+cp8nkCTJThFIfhJGObicDrsNlQcKW2n5vlgr5JopC8O2LsKtR
	 j1WQqr/mv3SrphvZJnXP6zlyA8ojpghv7Lb21OR181AW3kYjXbYkhjkv7ytzh7zUzg
	 W1aBCpsyuJieq+4Ll1RCCIMLFB7QubEHRkVvHJhM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eason <jaojame6@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 541/631] Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026
Date: Wed, 16 Dec 2026 15:51:57 +0100
Message-ID: <20261216145308.580307147@linuxfoundation.org>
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
@@ -1998,6 +1998,14 @@ static const struct dmi_system_id atkbd_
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
 


