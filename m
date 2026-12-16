Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439532;
	b=vqiVRoVVtNqOZEbfA99qhWeZ/j7vfjPMxtowc+0mC4tOYp4nlR2QeKD4ao2cn7FpkJP9
	 MQj4cSguguVG1gvqKYi4XrQv6UikJul3oozRHk83l2dckMAdw3zugmbLrloBtTfDFhUZu
	 UlEec52In55LqW7K2cMTPMKyEo8yXyM8rVAcrDNKGxgqoBdi10hNMzambu0tDAFCGXB1w
	 UQ7bjPn5NGheanL7baI4xge1Sm7u4P58h3tqR8NEFCNxcSYwJoXtnmD3NkjPDZ9IXHu9v
	 0xHdBGxeBJMEJikKws2IHp877P2tH/elbvAg613eHShvvXqLupYYz1UCYWsxXRT/VAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fsLq1HdYJQXzlOR3ctIawv1HjSYyCZX6d3wFVggyOBw=;
	b=XQiYzGttgAUdRYyG7okeLZSqvmaHxmR82I8KiENw/wo38FJYxiWtdPKpZ51e107kBJ/C
	 ISiiM9+9T9uVTxxHViZh/DOSVpiBUXn/lYGh+74EaehC4rYUxwbu4JolshyIZ3TxZv0js
	 jQw5gMKoeMJEZKEVc4HNVI7O3xId2DoD4me8fk2gR3eeoT5nULY5ZiJwchdxmNM33iqd/
	 xzTlIzA0zoxpx/5D0cAjuHhR1GGBA/q5WMVFUETq/DWv5PwDLKtWFy9RlUYpLQihI4uqt
	 MyubLB4DwyOa3WdzxDlGTLdWwDeOdBZH/v6lN7WG6dtKYaLSFOZt9Cn3EUq97euFBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NFXR1DLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C5B606A33B;
	Wed, 16 Dec 2026 16:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NFXR1DLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3326F1F00936;
	Wed, 16 Dec 2026 16:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439531;
	bh=fsLq1HdYJQXzlOR3ctIawv1HjSYyCZX6d3wFVggyOBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NFXR1DLXPHwZLOHWYyMbzph8zt7cNUDHiEIm5K7R+dJNSeWaJ0nlRAHhs7sN8Ov3h
	 J97TA6cQyl2PQ7dyaqkZ/9Vc/OGYNmVLKlkGt1FITlGzaHCQmtqSIO4CND1CDZqPJT
	 fNDeVuGV5/MgBHbL6b0/fsBUPrsHMFTk4BHSRXdc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 6.18 731/986] i2c: riic: Wait for bus free after bus recovery
Date: Wed, 16 Dec 2026 15:49:50 +0100
Message-ID: <20261216145346.438587506@linuxfoundation.org>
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

commit 6c99e618d6ee85ee833d9e91bd6d2507a4dd9bcd upstream.

riic_bus_barrier() returns as soon as i2c_recover_bus() succeeds, and
riic_xfer() then sets ICCR2.ST right away. The recovery ends with a
STOP condition, but the controller clears ICCR2.BBSY only after the bus
free time has passed since that STOP. The hardware manual says ST must
be set only when BBSY is 0, otherwise arbitration may be lost.

This is what happens after a recovery from a slave holding SDA low. ST
is set while BBSY is still 1, the controller loses arbitration
(ICSR2.AL set), drops the start request and BBSY stays set even though
the bus is idle. As the arbitration lost interrupt is not enabled, the
transfer just times out with -ETIMEDOUT. Every following transfer sees
BBSY set, runs the recovery again and hits the same problem, so the bus
stays unusable until the controller is reset.

Move the BBSY poll into a helper, riic_wait_bus_free(), and use it both
before the transfer and after a successful recovery. Return -EBUSY if
the bus does not become free, as described in
Documentation/i2c/fault-codes.rst.

Fixes: ba9e1b525478 ("i2c: riic: Implement bus recovery")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
[wsa: dropped a comment, used ternary operator]
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-riic.c | 36 ++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.c
index aa5092d10ac1..63c994810110 100644
--- a/drivers/i2c/busses/i2c-riic.c
+++ b/drivers/i2c/busses/i2c-riic.c
@@ -145,24 +145,46 @@ static inline void riic_clear_set_bit(struct riic_dev *riic, u8 clear, u8 set, u
 	riic_writeb(riic, (riic_readb(riic, reg) & ~clear) | set, reg);
 }
 
-static int riic_bus_barrier(struct riic_dev *riic)
+static int riic_wait_bus_free(struct riic_dev *riic)
 {
 	int ret;
 	u8 val;
 
+	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
+				 val, !(val & ICCR2_BBSY),
+				 100, jiffies_to_usecs(riic->adapter.timeout));
+
+	return ret ? -EBUSY : 0;
+}
+
+static int riic_recover_bus(struct riic_dev *riic)
+{
+	int ret;
+
+	ret = i2c_recover_bus(&riic->adapter);
+	if (ret)
+		return ret;
+
+	/*
+	 * Recovery ends with a STOP condition, but BBSY is only cleared after
+	 * the bus free time. Setting ST while BBSY is still set makes the
+	 * controller lose arbitration and leaves BBSY set, so wait for it.
+	 */
+	return riic_wait_bus_free(riic);
+}
+
+static int riic_bus_barrier(struct riic_dev *riic)
+{
 	/*
 	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
 	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
 	 */
-	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
-				 val, !(val & ICCR2_BBSY),
-				 100, jiffies_to_usecs(riic->adapter.timeout));
-	if (ret)
-		return i2c_recover_bus(&riic->adapter);
+	if (riic_wait_bus_free(riic))
+		return riic_recover_bus(riic);
 
 	if ((riic_readb(riic, RIIC_ICCR1) & (ICCR1_SDAI | ICCR1_SCLI)) !=
 	     (ICCR1_SDAI | ICCR1_SCLI))
-		return i2c_recover_bus(&riic->adapter);
+		return riic_recover_bus(riic);
 
 	return 0;
 }
-- 
2.56.1



