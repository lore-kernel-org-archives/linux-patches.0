Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910279;
	b=0ES/Oe7cvBVfIQcIpUwhKpJL9njL6EAYKzQOQToCKgLuCdOPnDzsn4lyShso8sNaiZiN
	 IJ0L+vEyqI9baMROzdQSEY6KjsHYyffK8PoJ6TQPt83zVB9v8n+geWFb3nUVYsFwsRNat
	 D1Nq1jw3DbRNWgWMtFUElG321ESwAkudC6eQkKxFSBwgFc5oRCCzHfGeVVbDULpM2vlsR
	 WBUff2siBgr4zrE243Pg7s5ORFPjlK6a+CW7dZ2V0m2mOuA/G9QaR4FtypzEqQsPIj/Ag
	 mI5DLVa7On8jEvk3umiqo/qq6prN8ApMfs7YAVh0jJ6hAUeKQMpmzT5gXVftdgNJMXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DPwh+mLoI8hsXMy5L3pL1PC9rwy/bb+5Wr97PMxOnFc=;
	b=ARq4NuORJYtVlydoJDQP4TFPlyVIRNYZWkUIBtGAinxP13yFxoB16FRqaYLvt9gB608H
	 JUZaIn03PgZYurf0jhfhT5e4uf86QCTNL40Ix5yFVTJIvie4ylirq5mlrR8Nhp9EQIptz
	 wrb2igX+kXrJepdjFb2eHaiui1sBGTT/U51nAVq9nP6IqNOLwZJY445wFFSsYIszxANVV
	 E3v2FIy8ehMSBuHQq46QFHdgFRaQ3JNXJBMEHj74EAQZRc0tk/6gY6C1BGkEGXUgjlHfz
	 NwX+RN2rS1NanUUpGadv7HUPw3mui9M/poi4iBh/3RH2+UCcQHnxAwN2bBRxODqegmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IHHvB6vZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97323606A31A;
	Thu, 10 Dec 2026 13:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IHHvB6vZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92101F0092B;
	Thu, 10 Dec 2026 13:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910279;
	bh=DPwh+mLoI8hsXMy5L3pL1PC9rwy/bb+5Wr97PMxOnFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHHvB6vZv7i9a0Jp90Pnhs09ySEpU1DQTQJHeZvxiohbedXhH8mHIvjmkNQvKW1zL
	 coyRpXQ0oKB8zII2UcdLEl8J12WF2gg7LRmizq6Qc4QQwgNcGrL3esLt8wz48zG8JK
	 MBMhSkISGF5i5MQIXjarJ+SjciFxFJRiZSBuv3Ts=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jure Rebernik <jure.rebernik@luxonis.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 056/509] r8169: clear RxOverflow before unmasking interrupts
Date: Thu, 10 Dec 2026 14:33:23 +0100
Message-ID: <20261210134024.794542773@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -4922,8 +4922,17 @@ static int rtl8169_poll(struct napi_stru
 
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


