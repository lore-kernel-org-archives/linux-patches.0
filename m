Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869713;
	b=0bh1zeNPBVvGPo+vbst980BmeMucdSADzp6Qyl2nS4renJbRI2VkxEAYL/UTst8lHCMO
	 dyTKbC6Ktrd86G1urh/Nh+fBZ2S+zcPcT/iaBq/QvU+0pgKpTAiY13ffGxOUw5fcD0BTu
	 Q9HbMkGGIfcQ/WDY9qRFX7hVN/+Apt1yFbLyOFFpBkvVXkov7F44jkLZKUMMluxMu14D+
	 4e/SzaOhNpP+bsiFJ2NgAJFF2opIfgDuTuxB0hni+1gsO/hwSRQMwbKb76EM9S7INMXgs
	 iRmzOqpKMeLrhcs+91s5JDfDtGrxM4hRYS9v3+z69qsvOjFgdsSKO+4ejpq9hB+S0SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y3PG5LGPCdmiZ4WRUyPhseEE2adj+jr4uq3wHPDwJrk=;
	b=XWEkAMO+tS9fv6tw6jmQp1x2A1VRG2MLUKbxjbbNyDFvJEMVakdcnFrPHThKTIGpgEvm
	 eh4QQGsXZbBXIIi2lzvpAXRobnmtuWP49MNSV6ZHTGXPyZSb7GVUX3IWt2vJ4SPslQFrG
	 2KW3XCk5IiyzH3UX8l0tj3NRb/3JVtaF/p9+yX4o0Scl/mVAft/T0kc3YqtResAlxV6VU
	 MIN4uzTjyCg78ElzKqgbAUKzjr0gKzOXAOdRtuSJLEJ5z99RIY2XsypIJUsRjzattbtne
	 99dWLtLkmGPvC/vXuVlHMjNKMVZFBRh7K51+I2MrJoZBan54eHAMR8eTT4fJIPgimAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIGtDCYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B3D606A334;
	Mon, 21 Dec 2026 16:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIGtDCYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF641F000D9;
	Mon, 21 Dec 2026 16:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869712;
	bh=y3PG5LGPCdmiZ4WRUyPhseEE2adj+jr4uq3wHPDwJrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MIGtDCYAuZedLIc9NflqZcCBeBmlerP5gSlXDYT1h+XEpNSDeJPb3dZtrlmRpv4rV
	 5x48c+smgXrz27LWMiw0zBqWTB9Gth9LfL5pQ5uEfxxxpmZMuHyf/iYOVEgY512F+L
	 wlM002wSij0pf9nqDqBq25gK7epfX5w6AJUl8iT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 146/336] mptcp: send the infinite map in a single segment
Date: Mon, 21 Dec 2026 16:51:27 +0100
Message-ID: <20261221155106.734285664@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit b1be7850ce93c3d67a5e1baa5d4fb6737b77b01e upstream.

After an MP_FAIL with a single subflow, mptcp_sendmsg_frag() puts the
infinite mapping on the next skb with new data, then falls back to TCP.
This skb can be bigger than one MSS: it is sized with the size goal
computed before the fallback, from an MSS reserving the space for the
DSS option.
After the fallback, this space is no longer reserved when the MSS is
computed, but this skb still carries a DSS option, which is copied to
each of its segments: with the new MSS, they are bigger than the MTU.

The new MSS is used for the next transmissions, e.g. when only a part of
the skb can be sent at first, or for a retransmission, and it can also
be used for the first one, when more data is pushed in the same batch.
The IP layer drops such segments, as DF is set, and sends an ICMP
"Fragmentation Needed" to the local host, which doesn't change the PMTU:
the transfer stalls.

This issue was causing the "Infinite map" subtest from mptcp_join.sh to
be flaky, with the client counting these ICMPs as OutOfWindowIcmps, and
its subflow stuck with unsent data:

  copyfd_io_poll: poll timed out (events: POLLIN 1, POLLOUT 0)
  (...)
    TcpExtOutOfWindowIcmps          134
  (...)
  tcp FIN-WAIT-1 (...) timer:(persist,21sec,7) (...) notsent:98333 (...)
  (...)
        infi rx server       [FAIL] got 0 infinite map[s] RX expected 1

The root cause has been confirmed with a Packetdrill script, a variant
of the new dss_infinite_map_mss_server.pkt test from the MPTCP
Packetdrill tests, with an MP_FAIL received before any data, and a cwnd
of 1: without this fix, the rest of the infinite mapping, after the
first MSS, was never sent:

  IpFragFails                     2                  0.0
  (...) timer:(persist,305ms,1) (...) cwnd:2 (...) notsent:1564 (...)
  infinite_map_stall-v4.pkt:27: error handling packet: Timed out waiting for packet

To fix this issue, limit the skb carrying the infinite mapping to one
MSS, as computed before the fallback. The segments of this skb can still
be too big if the MSS decreases before it is acked, e.g. after a PMTU
drop, but this is unlikely right after an MP_FAIL, and this connection
would then stall as with a PMTU black hole.

A side effect: when the last unsent skb is bigger than one MSS, the
infinite mapping is now put on a new skb. This unsent skb is then sent
without DSS after the fallback, as it was already the case for the ones
before it, and the peer falls back before receiving the infinite
mapping.

Fixes: 1e39e5a32ad7 ("mptcp: infinite mapping sending")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-6-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1290,6 +1290,12 @@ static int mptcp_sendmsg_frag(struct soc
 	info->mss_now = tcp_send_mss(ssk, &info->size_goal, info->flags);
 	copy = info->size_goal;
 
+	/* After the fallback, the MSS no longer includes the DSS option of the
+	 * infinite mapping: send it in a single segment.
+	 */
+	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map))
+		copy = info->mss_now;
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the


