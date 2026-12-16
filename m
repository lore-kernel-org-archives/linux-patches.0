Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435968;
	b=MXBglSlcIGBMY3Jwy18w8UAjhwueGI4paToxDgWzqxrIClGuXp9P6ilRR4WUolR5YHow
	 SCacK//OxubNbaEJp0oiNsiY8SY1+vNlqKB0vy69kNfTyLTRdrpLDMSPHSROVdHdBaMIr
	 495U/N1cs+3UnL9mzKYuyP8Xs92wSEGX/Vnug8mGjYlLWhmHaDVW7X9D3/gEvMP7o26HP
	 Zk/02GnUpYE0OgzbZuoXftbPOvffz1NARd6P0S/UvyrY992RARMov//D9w4jZhVXmc9wy
	 QSYp3ybnlNDXYdjzfZnTpmrMUukLOBYWRvD7U70tDd8n6Onko4OlRHTUAOJXrsoPYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+9Y6LScUZ/izZ/OVZ/r1kpnDk5s7Q76YU5D8/47ytV0=;
	b=YOmXh8w4lqlqbRiZ5CMtiH+dFjLyMQTkVZUQB7FuPE031u+o6NzrmI+EgG+L5nWTXWr7
	 RTPp0D1tk4VTiUgJw9Y0w2IHPIaopsOhv+XdwWbIOc+gD7YW8qQNqmFJh/5GJmkCweOpL
	 d6l9W9i/Y0o8/JKlkWtkzzYR5QYWOrZ/XF08et3XgD3QEIZeFzCJ5kD1obguzsYifgFU3
	 Uetxj6tk/gsqSm6n83ue9KIHwqqqPUfbHFPVT2mPB3gMBbdxZ0ysjsissR4XZZhHdkHVD
	 bBiwViTuPGzbBCxh85wPcHiUnNDM2x2pHXMmRX6Uj/X5ltTovsca+ZVf+Vac/jD4gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JDu2zxsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2D6606A31D;
	Wed, 16 Dec 2026 15:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JDu2zxsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5943C1F01562;
	Wed, 16 Dec 2026 15:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435967;
	bh=+9Y6LScUZ/izZ/OVZ/r1kpnDk5s7Q76YU5D8/47ytV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JDu2zxsYatHHfCsi79F+fxZuHT0H4xCrtXxecDYAxCmn0lEYlJIcXj7cQQ22iUCnL
	 Kamox/S4PmQ0WlMhGxofITElfv2H/w7ka9/OKhD2faGcsBByTH/M+QYg6GvHAn3rN9
	 7XsdG7Ob/Zq7ED9lCANOlGlytFUGXa2juhswMdhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 7.3 0861/1124] i2c: riic: Fix the bus busy poll timeout units
Date: Wed, 16 Dec 2026 15:50:02 +0100
Message-ID: <20261216145404.407756673@linuxfoundation.org>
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

From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

commit b4468d6870fc07ed2e68dd50a5741d4958fa2bbf upstream.

The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
expects microseconds. At HZ=250, the default one-second timeout is
interpreted as 250 microseconds. If another master is using the bus, or
a slave is still holding SDA low and is about to release it, the driver
gives up waiting too early and starts a bus recovery it does not need.

Convert the adapter timeout to microseconds before polling BBSY. With
the default timeout, the poll can now wait up to one second before
attempting recovery, including when the bus is genuinely stuck.

As the poll can now run for up to one second, raise the poll interval
from 10 to 100 microseconds, as i2c-rzv2m does. The flag is checked
before the first sleep, so a free bus sees no extra delay.

Fixes: b31addf2a08b ("i2c: riic: Add `riic_bus_barrier()` to check bus availability")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-riic.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/i2c/busses/i2c-riic.c
+++ b/drivers/i2c/busses/i2c-riic.c
@@ -42,6 +42,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -153,8 +154,9 @@ static int riic_bus_barrier(struct riic_
 	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
 	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
 	 */
-	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
-				 !(val & ICCR2_BBSY), 10, riic->adapter.timeout);
+	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
+				 val, !(val & ICCR2_BBSY),
+				 100, jiffies_to_usecs(riic->adapter.timeout));
 	if (ret)
 		return i2c_recover_bus(&riic->adapter);
 


