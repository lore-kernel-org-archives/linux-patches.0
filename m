Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387427;
	b=eEaA9pqb+qyaLYHUXZLpTe/H/00rmVJLnZDFVr8mRdt6YEdo+TBL15+v0zRhz/IUBKVl
	 YkUiYnp3v2OJ1UdT662DbbubnJEmG1nYJKL4Uf5veNyyJYKv8diZhLW4TsLj7EikZAUCk
	 bvC3tBL6CX4sXn5U34UWHLKgc1qcfYg8fHWWJmmtYrSUxKn+CsH20Q/pKrmyRx+YNXb5f
	 Qrt30FXexnCCGSVgMoCwJXY8hi/xP+ML4g6yagRyHpctRwJ8VEi+R5Vo8gPz7pPX7EliH
	 93PCX0cZoDk40ZzPmcM5CjPN2lJ6n5ZOlSLvmOs0CCI6R3HK8e0RzDILlpxHfW/k/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZoxUooBn0TiEbZD9EgEEZHm6j5wXS8ymqicdCSajTbM=;
	b=UR4g6+z3xyIdaybSeby6YWRkSKK+OlfpC+TInFTBWn8yyi9lgggwRGCg1s7n8sgBFEeL
	 YFEqCK2EAEKuJ3ZZhCyvATvu2oqoEv9HpkVZUB4YvCx6T6ubfm4ypiLjAzIsBQXmHbkHk
	 uWg29T8kNh9nWn4iOBTZFlfnBp7jbqYj47DQ8+PQosQTT+00VB7Ye+FV5Gzi/B8XyEffM
	 u1KE/dqZTxxQuEW3OyF1UjFo/MI/s+2SLiqW3IGiiM8Me359P7Uk+mIIkq7l650IYPow3
	 U57G3eEgPvC3ZtawBrV9UxhOeW1t/5B/3tsd2vJ4mCRPHBWFhi5cREx3kcSUppsA8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U7V7neXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F448606A337;
	Fri,  4 Dec 2026 12:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U7V7neXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3916E1F000C2;
	Fri,  4 Dec 2026 12:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387426;
	bh=ZoxUooBn0TiEbZD9EgEEZHm6j5wXS8ymqicdCSajTbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U7V7neXpR8BBTmGG9iEyRS5DgoCXTItvFbNeCdjNaWz/TjKbgBBJnEbk1MBmFGo/W
	 DUQiqZE0redQe7Y7ngGitx9nfj60sHShQGEcKSY1I0RNIzWUVea/3rB3iYnVLcPQgj
	 BMqXqEb2/gjzfzWsvZWfwAO3Oo3GSvkidLQx5mfI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Fuzzey <martin.fuzzey@flowbird.group>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0231/1059] serial: sc16is7xx: fix data corruption due to unexpected xon/xoff
Date: Fri,  4 Dec 2026 18:56:02 +0900
Message-ID: <20261204100650.259057467@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Martin Fuzzey <martin.fuzzey@flowbird.group>

[ Upstream commit 8bb50e95c0abd44607bc60a43032c1dbf7470d5a ]

The hardware supports automatically sending XON/OFF based on the
FIFO status and that is already implemented by the driver.
However that capability was not announced with the UPF_SOFT_FLOW bit.

When the port is opened with the default of XON enabled the driver
configures that in the hardware.
If userspace does not want XON/OFF (which is normally the case) it will
use TCSETS to disactivate it. However the serial core optimises this
to only notify the driver if someting imporant has changed, and for
XON/XOFF thit is only if the  driver declares UPF_SOFT_FLOW.

So we end up with unwanted XON/XOFF in the data stream.

The problem only occurs if nothing else needed to be set by termios,
ie if the user space requested values are the same as the default values,
except for XON/XOFF.
Since the default speed is 9600 this means that the problem only occurs
when requesting 9600, otherwise the call to the driver will be made to
change the speed, and that will also clear the XON/XOFF.
As 9600 is quite rare these days that probably explains why this hasn't
already been seen.

It also only occurs on the first port open after boot since the subsequent
opens will use the "logical state" set by TCSETS but not communicated to
the driver the first time.

Signed-off-by: Martin Fuzzey <martin.fuzzey@flowbird.group>
Fixes: dfeae619d781 ("serial: sc16is7xx")
Cc: stable@kernel.org
Link: https://patch.msgid.link/20261001100534.1225894-1-martin.fuzzey@flowbird.group
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Added UPF_SOFT_FLOW to the inline port.flags assignment in sc16is7xx_probe(), since this tree has no sc16is7xx_setup_channel() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/sc16is7xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sc16is7xx.c b/drivers/tty/serial/sc16is7xx.c
index a5b5f879b0e98..ee4b76ce0b476 100644
--- a/drivers/tty/serial/sc16is7xx.c
+++ b/drivers/tty/serial/sc16is7xx.c
@@ -1549,7 +1549,7 @@ static int sc16is7xx_probe(struct device *dev,
 		s->p[i].port.irq	= irq;
 		s->p[i].port.type	= PORT_SC16IS7XX;
 		s->p[i].port.fifosize	= SC16IS7XX_FIFO_SIZE;
-		s->p[i].port.flags	= UPF_FIXED_TYPE | UPF_LOW_LATENCY;
+		s->p[i].port.flags	= UPF_FIXED_TYPE | UPF_LOW_LATENCY | UPF_SOFT_FLOW;
 		s->p[i].port.iobase	= i;
 		/*
 		 * Use all ones as membase to make sure uart_configure_port() in
-- 
2.53.0



