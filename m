Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435998;
	b=i6ICJt2E1tytJ19MxiTmdT7jhCOtgdH59CvyUvvsQARUkpYuRDDyRFa7VPF1yGANvLCP
	 TF5OzwsJio1VDRSH2zsw8cl+97Q7v2d8VO2QlOVCpvRBLL5iAPv3eUp7D7sigNRIgiL9G
	 w2P7cnpbFCRPdSm48wSxaSeUJ3tuDugWgcWwLc++cP3z4J+S0XZoFL4h5dW3ejoB08ItG
	 wK/1ZYX5WhaWvAUm96bistNlFT8Gqhxw9B19BMYo6HSB2HmSStB9BheSNO6Cc5/gergry
	 Mns2k8VWS+9fdizxp1J9Il481hU/GETzqT1DGql9KWAjJBCOx8DsrmpjzuVzNoadcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JJ3gxQlW3jU0ppeAJ3ulEt1pisxDIyaZ58juct5gec4=;
	b=x+f4HuzxUkdHkhtNRrWxjiELhLG5t7W2EZiMfTQDcgn6Yjo50+NLaTNzNZqpp7FU4N2p
	 /VqgV4RMe2uVs/McvDzjcx878jUP5P/LyrbwvAJSCOV+xNuhAo43M3qL21kW4sbQrDVo2
	 yYRwIuO/YJbPsezU4vLMj+zyuZb/8A7rVE7hybQhaWEUdVScM+mfFphIA75nzEYBaO/0J
	 JT3PJ+G15utmRMims+Tk9bc9VSNP2/DYFisB5ZlXjo20fHyS3dJp7DpvR5yRjzCb5rqrZ
	 GrBT2Od/e/27/bSPtbPuLYmNtZ4+xu1bxd/6Yrqw5E+4ETAU8TDLT6WoS1urOJmjrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mLkzz4hk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C481B606A31D;
	Wed, 16 Dec 2026 15:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mLkzz4hk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259751F00936;
	Wed, 16 Dec 2026 15:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435998;
	bh=JJ3gxQlW3jU0ppeAJ3ulEt1pisxDIyaZ58juct5gec4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mLkzz4hkgY2G7cgC6tzAMauOuN1t/FD9G0asi8FtP2iQi297CG29V/JwIw+1yYinK
	 FjzXlDs3wAqyHHlWG1+16Jud4v7gUfxDsCS44takkTuOJI6BOGf/7VrJ54Q3H1pK+C
	 +37ZtAsnNi+qktPpW7V6qw//kJPTZZKWIb8W9U4g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 7.3 0862/1124] i2c: riic: Wait for bus free after bus recovery
Date: Wed, 16 Dec 2026 15:50:03 +0100
Message-ID: <20261216145404.431324753@linuxfoundation.org>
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
 drivers/i2c/busses/i2c-riic.c |   36 +++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

--- a/drivers/i2c/busses/i2c-riic.c
+++ b/drivers/i2c/busses/i2c-riic.c
@@ -145,24 +145,46 @@ static inline void riic_clear_set_bit(st
 	riic_writeb(riic, (riic_readb(riic, reg) & ~clear) | set, reg);
 }
 
-static int riic_bus_barrier(struct riic_dev *riic)
+static int riic_wait_bus_free(struct riic_dev *riic)
 {
 	int ret;
 	u8 val;
 
-	/*
-	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
-	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
-	 */
 	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
 				 val, !(val & ICCR2_BBSY),
 				 100, jiffies_to_usecs(riic->adapter.timeout));
+
+	return ret ? -EBUSY : 0;
+}
+
+static int riic_recover_bus(struct riic_dev *riic)
+{
+	int ret;
+
+	ret = i2c_recover_bus(&riic->adapter);
 	if (ret)
-		return i2c_recover_bus(&riic->adapter);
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
+	/*
+	 * The SDA line can still be low even when BBSY = 0. Therefore, after checking
+	 * the BBSY flag, also verify that the SDA and SCL lines are not being held low.
+	 */
+	if (riic_wait_bus_free(riic))
+		return riic_recover_bus(riic);
 
 	if ((riic_readb(riic, RIIC_ICCR1) & (ICCR1_SDAI | ICCR1_SCLI)) !=
 	     (ICCR1_SDAI | ICCR1_SCLI))
-		return i2c_recover_bus(&riic->adapter);
+		return riic_recover_bus(riic);
 
 	return 0;
 }


