Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911758;
	b=XmjD8huMnV29Ztfs+vsZ4cMoRO+IE10FSXtBfbPUWMOcYSpMywoq4cf0vGg10f8nni4L
	 xNuRXkejxQKah/1px9fOUc6aQGv5R0vTkSlnwtOOTqcnbdYy8SsTNqyt73Lo4BBULSwBA
	 HMew9IvLeB6QmM66h56W2I8KfiZFpFbTgkx2oqwiDLJsiUm2Qs8wr1LH5rUxGS6JJtt92
	 L2S0Xf/RcQQZv4DZETTph3QtW07kdhoppR3MyaXJKNmyvb/+2weYS0hdldkfdhouBI5d4
	 kTSGGrloCJN++m2UZkYbJUjYPqYeNCx3+6JhM0Vx2DiYtrqHrhY063WVcQuepFLMhmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vYblR2UT6601kW3r2LGl6LYGo1yqEzS0UXaohkfLEDY=;
	b=Wd/DEsyS13gbIA1ClxoQ0bxywJUmlm5ThvQ61xAfuGtq+f1yxgQFLXot0Ajkz1zB/QAN
	 Vqon9CRyapW1kilibN9l3HIKowCPJ7ZXQHGimXE6cpNdDLsBubqAEmEzSVwHpLf0YEEVS
	 ZJqI9pmK6Lec2srAfLb44EhtbQGkzF0r/gv7e1A/ik38qGFmFPyS1zIxVh2Zy08fajLiq
	 9Ru8RS4f5G9dwgIyWTOXlN9vKgYe2c7uLHuHGYJzFlcb6hmzNIm0sQSZ/sBr8VFvMKm/0
	 sJ0cOEQ3Gy7eX7rVZX1eywCbitxFNJ1cAnVYqT0wWRhU6JdIOQHRke8k577B5h+xE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gIk8MCmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5143606A31D;
	Thu, 10 Dec 2026 14:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gIk8MCmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C73C1F0092B;
	Thu, 10 Dec 2026 14:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911757;
	bh=vYblR2UT6601kW3r2LGl6LYGo1yqEzS0UXaohkfLEDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gIk8MCmHv9N0iuqJcGvj0ho4qGoQeCdHP3Ina/xmcfSaSyj3lSoS5RW7J4SZnkGgv
	 th5v+45eIP16EbCXWbxYZYCBz9HP6ve8Rb6eS0ddCKPP4VexMukz8bX99bmMEPBpe0
	 h/chgEQVfXvJSXDYa6LLGAIykCW8bLJbSdlmyKso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jure Rebernik <jure.rebernik@luxonis.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 073/588] r8169: clear RxOverflow before unmasking interrupts
Date: Thu, 10 Dec 2026 14:32:25 +0100
Message-ID: <20261210134033.923102646@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Jure Rebernik <jure.rebernik@luxonis.com>

commit 9d71a9bfd9cb92614d171af1b95b83db6a5d1d25 upstream.

When the RTL8125B runs out of RX descriptors it sets RxOverflow
(RxDescUnavail in the vendor driver) and stops receiving until
RxOverflow is cleared in IntrStatus, even after the driver has returned
the descriptors. Since commit 6994520a3328 ("r8169: disable interrupt
source RxOverflow") nothing may clear it:

 1. The ring fills. The chip completes the last frames (RxOK), then
    sets RxOverflow and stops receiving.
 2. rtl8169_interrupt() read IntrStatus before RxOverflow was set, so it
    clears only RxOK.
 3. NAPI empties the ring and unmasks the interrupts.
 4. The stopped receiver raises no new RxOK, and RxOverflow is not an
    interrupt source, so reception stays stopped until another event,
    such as TxOK, makes the handler clear all status bits.

This was observed on an RTL8125B (XID 641) on an arm64 Qualcomm QCS8550
with a 2.5 Gbit/s link, running v7.2.6 and receiving UDP at
1500 Mbit/s: reception stopped for seconds in most 30 s runs. During
stops in earlier runs, RxOverflow was set with all RX descriptors owned
by the NIC, and clearing only RxOverflow from user space restarted
reception. The order of steps 1 and 2 is inferred from that state.
Reproducing the stall needs no kernel change.

Clear RxOverflow in rtl8169_poll() whenever rtl_rx() stops at a
descriptor owned by the NIC, before napi_complete_done(). Clearing it
only when NAPI completes is not enough: with threaded busy polling NAPI
never completes and reception would stay stopped.

The clear runs on all chips that use rtl8169_poll(), that is all except
RTL8127 with more than one interrupt vector, but was tested only on
RTL8125B. Where RxOverflow is not set, the write has no effect.

Testing on v7.2.6 with two RTL8125B boards; a stall means reception
stopped for at least 1 s:

 - Inbound UDP at 1500 Mbit/s, switching between the old and the new
   behaviour on the same boot, 40 runs of 30 s each: old, 30 runs
   stalled and 11% of the datagrams were lost; new, no run stalled and
   0.012% were lost, almost all counted in rx_missed while the default
   256-entry ring was briefly full.
 - Threaded busy polling with the NAPI thread starved for 20 ms of every
   200 ms, inbound UDP at 800 and 1500 Mbit/s, 12 runs of 40 s each:
   old, no frame was received in any run; new, frames were received
   throughout.

On this tree the patch was only built. rtl8169_poll() and
rtl_ack_events() changed since v7.2 for multiple RX queues
(36af5aac9545, 5df447aee076), but the changed lines behave the same on
single-vector chips.

The investigation was done with an AI coding assistant (Claude Code):
it wrote the HIL test scripts, the debugfs instrumentation and the
register tools used above, proposed this change and drafted this
changelog. I reviewed the change and the evidence, and the test
results above come from runs on our hardware.

Fixes: 6994520a3328 ("r8169: disable interrupt source RxOverflow")
Cc: stable@vger.kernel.org
Signed-off-by: Jure Rebernik <jure.rebernik@luxonis.com>
Link: https://patch.msgid.link/20261126083755.1530514-1-jure.rebernik@luxonis.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/realtek/r8169_main.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -4744,8 +4744,17 @@ static int rtl8169_poll(struct napi_stru
 
 	work_done = rtl_rx(dev, tp, budget);
 
-	if (work_done < budget && napi_complete_done(napi, work_done))
-		rtl_irq_enable(tp);
+	if (work_done < budget) {
+		/* At least the RTL8125B stops receiving after running out of
+		 * RX descriptors until RxOverflow is cleared. All descriptors
+		 * are back with the chip now, so clear it, also when busy
+		 * polling keeps NAPI from completing.
+		 */
+		rtl_ack_events(tp, RxOverflow);
+
+		if (napi_complete_done(napi, work_done))
+			rtl_irq_enable(tp);
+	}
 
 	return work_done;
 }


