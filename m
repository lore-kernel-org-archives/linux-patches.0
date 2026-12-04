Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382678;
	b=0q4PZ7WbI2P57rtF9y/+gBCS7ZL03zkypMmoHveag7QQIr54Am7pxY8sowjXT5P2SkWb
	 mib/DmyU4GP6HlLya4ydyWhfP5qTB/bo44EF9kNwkxYjrI41R7vj28r+tAC8O+9rM1Z3W
	 KzlI2JfgRjx4T+/azCVCZngPIW0xDL1yPgAiKgGQpqQDk9kI2G75qLBNCVmxxVuyDnXF6
	 U0H5sMqGlhdRI/KlLyro/lh82qNnk4hduncgPv0SsBm6xfZUx3Ig6NRPAo2mt5JKwhlLA
	 hGxWUD7HwVfGSlVGyihmf7+AxHk5OH7Tb8U4wps92E3JS7TMuwJTIdgsdLfBmyRFI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dizCJg1oYuR3tdAaLs9VjOpNHuydMt4h9joesLvwspo=;
	b=jEDaNKVSzDr1t+nyuoYR/U1axBs7Xi/6+PlUcl0T0k1vVaPN9XBrWFhG7moJW7s8upeX
	 Sesi9hEOD1ZiSwwc9QfrDbnSm1wrBnI3O6R2bJGxoejqDA2fsKysKWRCtsbEERSilpx5d
	 EpRaFtEt1LeV1Ft+b1SrrChARf+IJiT+BkXrAfp9MVhBzEsh2juuAw23pJsf/fY+puvKY
	 dv4VqHasKQlyheL8AMlxWMJrGr/gQZOaODPc9d9Msaot/0DrzgjL55viIBWw/Ah87p6v0
	 J9QnIQjHB/Swwgh3LVEZnXgeyTqa8M7dqIcjUe99FuDzHcrtu7FEGGJAVYbcwSH6F0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YyTZOa3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36330606A322;
	Fri,  4 Dec 2026 11:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YyTZOa3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17E01F000C2;
	Fri,  4 Dec 2026 11:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382678;
	bh=dizCJg1oYuR3tdAaLs9VjOpNHuydMt4h9joesLvwspo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YyTZOa3SLD9kDW9xCk6Re8PkruUGxUWP5WzEKHEo/+K9yIp0aPMQVHDwerqrI/3SZ
	 lrUtf5xOdTogEMD6FeB4JgT+FRSB2F75UvOXMSzrF1Vg4U/8IcatTxGd1fRySP/z+S
	 Fye9mcsGYnf/xKmIoew7DHqDMtxDiBbT2XA3S31s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weitao Wang <WeitaoWang-oc@zhaoxin.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Koichiro Den <den@valinux.co.jp>,
	Thomas Gleixner <tglx@linutronix.de>
Subject: [PATCH 6.18 540/703] x86/apic/msi: Fix MSI interrupt affinity configuration
Date: Fri,  4 Dec 2026 19:07:19 +0900
Message-ID: <20261204100642.150970567@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: WeitaoWang-oc <WeitaoWang-oc@zhaoxin.com>

commit 068d82afd070beb8ea32c8ee64d685af7d3f36e2 upstream.

The two step update sequence in msi_set_affinity() is required for MSI
interrupts which cannot be migrated atomically, i.e. devices which do not
provide MSI masking.

The MSI message update writes address and data registers separately, so such
a device can raise an interrupt in between, which results in a message built
from half updated state: a stray interrupt on a stale vector and a possibly
lost device interrupt.

The update sequence is selected by a per interrupt quirk flag, which is set
for interrupts which cannot use reservation mode. Reservation mode is only
enabled for maskable interrupts, i.e. devices which provide MSI-X or
mask support, so the quirk flag is the inverse of the reservation mode
bit.

The removal of the quirk flag replaced the flag check with a reservation mode
check, but dropped the negation of the removed condition:

   - if (!irqd_msi_nomask_quirk(irqd) || ...)
   + if (!irqd_can_reserve(irqd) || ...)

As the quirk flag is the inverse of the reservation mode bit, the replacement
inverted the condition and selects the wrong update path for every interrupt:
non-maskable interrupts take the direct update path again, which reopens the
race, while maskable interrupts needlessly go through the two step update.

Restore the original condition so that the direct update path is selected when
reservation mode is enabled, which also matches the comment above the check:
direct update is possible when the MSI is maskable, which is the case when the
reservation mode bit is set.

  [ bp: Massage commit message. ]

Fixes: b56ebe7c896d ("x86/apic/msi: Fix misconfigured non-maskable MSI quirk")
Signed-off-by: Weitao Wang <WeitaoWang-oc@zhaoxin.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Koichiro Den <den@valinux.co.jp>
Acked-by: Thomas Gleixner <tglx@linutronix.de>
Cc: stable@vger.kernel.org # v6.1+
Link: https://patch.msgid.link/20261016181016.3850-1-WeitaoWang-oc@zhaoxin.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kernel/apic/msi.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/kernel/apic/msi.c
+++ b/arch/x86/kernel/apic/msi.c
@@ -62,7 +62,7 @@ msi_set_affinity(struct irq_data *irqd,
 	 * - The interrupt is not yet started up
 	 * - The new destination CPU is the same as the old destination CPU
 	 */
-	if (!irqd_can_reserve(irqd) ||
+	if (irqd_can_reserve(irqd) ||
 	    cfg->vector == old_cfg.vector ||
 	    old_cfg.vector == MANAGED_IRQ_SHUTDOWN_VECTOR ||
 	    !irqd_is_started(irqd) ||


