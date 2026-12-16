Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439529;
	b=J3kE5Xv0YuidZyzKN+bHR7Fjn2Grdh2KULox47iot5LoKIW1V3pIJtxy97f57H0iTOGj
	 t228lU2nq66K0+SmXvV2Ep+RaMw6MPkMOCUC6qissG9s8nCjpHAJ3Ww0G+JTYBh807F/6
	 Ah6X/39o2uD7kicUOs4DKWRDQMV6k7apQm6bN/nzjZ08yzVhhWfw1acy9wK4sEPhKbx82
	 giGEenTmibiI8HpQMzyVvkzhTqijD2rs6a+K7OU7rhDGHpgERcPWVoAUgw0oQSrQYidwE
	 eR9XX1Me7kqEnuDO9IJHcJjyg/hwaHQNYCtc5g7jF3ezDcnJrQ4BhhCJlrPWlh3qZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwcrhvuiNEL5Ej31qjNQTFeYUH0IAVVmYc3vagOJ1c4=;
	b=nIx5RU7VxTxgRvlkBn8iuayd0y+EItPyNbliOKXqxw+jj75btuzERtEtk83RdCd6RFZX
	 l5xZpQ2I55ZXqVsHqlHWT3sSogLh6ABQ/YXU8FhyOtg7P4OCzOncfk7YyvWsTlVGXL+4f
	 pUMdwGPzk+GGU/j1onLiTz2avgg2jTqg5dtfKd4jXOOfx2eckTmJ3o8UBUUszu0PRyv7H
	 SkCQoiL8vgWhQ/zO5KRUrFogWDfjjHHiq619G05xubTOHWxxRqheLso+HbaQzYrHi2maK
	 xtZ3XduvNgLFiUXvz2kxpmFhVyFXc1yij6wPncWipfW1FUhancr9RxKlNwh0WkldEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnJHTFTp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA83606A320;
	Wed, 16 Dec 2026 16:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnJHTFTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685771F01562;
	Wed, 16 Dec 2026 16:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439528;
	bh=TwcrhvuiNEL5Ej31qjNQTFeYUH0IAVVmYc3vagOJ1c4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UnJHTFTpJ+QDa3Z8t9HFtziAvyVz1lh95eS6J3eDcHr0u9PhuV9vGo6ei4XvEFrm0
	 OuE5sS0tR90m0bm5d/kKRicBk/wSSrufdICYW7PnXxCtHVEQRiZRxuqx1wGyawhQdT
	 mv/2HcXO0P4M4mDXXEHbXXtv+4f9PCzbmwwxevAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 6.18 730/986] i2c: riic: Fix the bus busy poll timeout units
Date: Wed, 16 Dec 2026 15:49:49 +0100
Message-ID: <20261216145346.415612340@linuxfoundation.org>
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
 


