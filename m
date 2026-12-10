Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913574;
	b=bMAHDfo/0R+hgNGyfX6SBTrab+TMzs/nJI6ka2JpjcjOnrP707LtU3YMZI62dHCwttHz
	 BzkmQAXGfFhKeG67JrFe77vANGLTBo3foNgcOWbj5UVh9pt+IhmwBLY0VPr+nccIK5Ggg
	 CLZj+HsaF89S4dKch/Bobfz0kD1bFRpmYLX5QgfTNYKeXMgR0+kGi8LVaWExh+N5YiOSa
	 9sCQ0aK/sm9weCWXP/eBHVp1MLScFzVML3lfJaFkiu0FSvHuPOO8S8yZd6c9LevhrZnXI
	 nNkIljBxBlSY7o45zBiYDKgv/pC9RqkhchaBC0OlZbIGFLHElZNI7HdrX32f3Wa3Ttg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VP58xGwTaQnPdhjmyf4BlNaUPPrl7IJSzc6WYhZiTnU=;
	b=ayyNLTg4ompcZLbppxq8cKxnNEaHxUvF7LyLeEwpEHizLq1gLADe5kzDu5tXyhhgnOp7
	 W2F+W7whbLl7TL69/Wu3eEGJKxKZg4k68JT1/m7uMLwTRDvRFRU9cSxhR/DwFiUcIHfEC
	 4LqEsE0ISziR8DAc5rdY5me/40UHfHrE2c8P1nodU7XHhjeYEi3A2jUvqbNPJk1YQc/sL
	 nO8p7IB5IKBpNs5M6Q3OZeeyvpALb9SQmaRNGEfsZVFrTYuMc1+V97SCLBni9K/vPK+mI
	 Nzbl4htZWdY9hVwPkLcGPtfvgDmhFaHqwI/rz3dlZJKkOGqpKTXGVCOZuFJusvWoZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A8nWGArr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C73A606A31A;
	Thu, 10 Dec 2026 14:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A8nWGArr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43FF1F0092B;
	Thu, 10 Dec 2026 14:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913574;
	bh=VP58xGwTaQnPdhjmyf4BlNaUPPrl7IJSzc6WYhZiTnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8nWGArrDQs5Oqk4W99mvyFB3pW3UA8ttWyBYMc8WHVu9ZMC7b2NNAHCwxrTnT5Uf
	 uSu1g9eV3TvAl7go+TBfse4NRuHLM98sq5zcQBSyparJ8INv31oLEWuU3Pv74thG/t
	 mLZQot/GAtvk0AH8NuI50rKYBLMF9db+CxpULLN8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 545/588] mptcp: do not use a raised snd_wnd for the send window
Date: Thu, 10 Dec 2026 14:40:17 +0100
Message-ID: <20261210134045.742478035@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit ec7cb74c1a7e6c81d8647f73be2b711b5fc1a7a4 upstream.

ack_update_msk() sets the right edge of the MPTCP send window from the
DATA_ACK and tcp_sk(ssk)->snd_wnd, but this is not always what the peer
announced: mptcp_check_allowed_size() raises it to
window_end - data_seq, so that TCP lets through what the MPTCP-level
window allows.

That is fine for new data. For data sent again, data_seq can be below
snd_una, and snd_wnd ends up too large by the difference. TCP only
overwrites it when an ACK moves things forward on this subflow, see
tcp_may_update_window(). If a DATA_ACK moved by another subflow comes in
on this subflow before that, wnd_end goes past what the peer offered. It
only moves forward, so it stays there.

The sender then transmits data beyond the peer's window: the peer drops
it (MPTCP_MIB_NODSSWINDOW) after TCP acked it, and only an MPTCP-level
retransmission can recover it, which raises snd_wnd again. The
connection can then stay stuck at a low rate for several seconds, with
nothing in flight on any subflow.

This raise has been added by commit b713d0067574 ("mptcp: really share
subflow snd_wnd"), but snd_wnd could already be too large before: when
nothing moves at the TCP level, tcp_may_update_window() ignores a lower
non-zero window, while the peer can announce one with a DATA_ACK that
moved, keeping the same right edge.

Use the window announced in the packet carrying the DATA_ACK instead.

In my case with BBR, a small TCP rmem, and a second path with a much
higher latency, a lower throughput and some losses, this small change
can double the throughput in the worst cases.

The issue has been reproduced with a new Packetdrill test, on a single
subflow: the data is acked by TCP, then by MPTCP with a lower window,
keeping the same right edge. Without this patch, the 2000 bytes written
next were sent, instead of the 1280 bytes up to this right edge:

  dss_dack_window_server.pkt:23: error handling packet: live packet payload: expected 1280 bytes vs actual 2000 bytes

Fixes: 6f8a612a33e4 ("mptcp: keep track of advertised windows right edge")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-1-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/options.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1135,9 +1135,11 @@ static void rwin_update(struct mptcp_soc
 
 static void ack_update_msk(struct mptcp_sock *msk,
 			   struct sock *ssk,
+			   const struct sk_buff *skb,
 			   struct mptcp_options_received *mp_opt)
 {
 	u64 new_wnd_end, new_snd_una, old_snd_una;
+	u32 win = ntohs(tcp_hdr(skb)->window);
 	struct sock *sk = (struct sock *)msk;
 	u64 snd_nxt;
 
@@ -1158,7 +1160,12 @@ static void ack_update_msk(struct mptcp_
 		     after64(new_snd_una, snd_nxt)))
 		new_snd_una = old_snd_una;
 
-	new_wnd_end = new_snd_una + tcp_sk(ssk)->snd_wnd;
+	/* What the peer announced: tcp_sk(ssk)->snd_wnd can be larger, see
+	 * mptcp_check_allowed_size(), and is not always updated.
+	 */
+	if (likely(!tcp_hdr(skb)->syn))
+		win <<= tcp_sk(ssk)->rx_opt.snd_wscale;
+	new_wnd_end = new_snd_una + win;
 
 	if (after64(new_wnd_end, msk->wnd_end))
 		WRITE_ONCE(msk->wnd_end, new_wnd_end);
@@ -1303,7 +1310,7 @@ bool mptcp_incoming_options(struct sock
 	 * monodirectional flows will stuck
 	 */
 	if (mp_opt.use_ack)
-		ack_update_msk(msk, sk, &mp_opt);
+		ack_update_msk(msk, sk, skb, &mp_opt);
 	rwin_update(msk, sk, skb);
 
 	/* Zero-data-length packets are dropped by the caller and not


