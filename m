Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438625;
	b=bAuEIC72nRvPVtDayLkZbw5rE3eDKOarMvAIDyNt+Ja/RNemeNU3iA2EFxovYeZZlxgs
	 EkouLkhxBJ872TKx/tokMuELQFCydlMdwRiO1bwD7pBsRGgp2cvn03ET58gQrGb196HF8
	 SLj1SPxs7ZUdAcyv2KAFoscpsyCnksd3VeQmj4g8+rp8CDXz8EhMWlAqa4oW2YV5j7ghZ
	 Fe7JN0RvafbIPZXu+rtFA4m90xxGg7UdypkMN0FAgunXfKuqOv5hm+vU/WLuwGjaCfES4
	 ZYNvRR+H+lV3T2TX3+LDpndcojt8rm+t914tIn9tNeTejV3EzJFyGCFsGyu6hjI2f9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNnxKbhoq9RvUEVxlfxro2FREKLMzWbJuiZ+K9Ayz0I=;
	b=r2uCLstqdhAX8WW/yYxplNRoCoV/krk/OKtIBmZZxTAVEBCNAnOxEzJCub0a4jGVrtn3
	 WOdxUtd6RN5U7S6eIQwQUElspZ7ukIrp2x54Fvis++aAww7D4/qCVuHGmYbXFZZEvnL9m
	 YTgv8dDI5RlcvffXV5/Jn/6VpayPdEo3YtJvxmR6ZIQZly1VHjqWo9alS7jUTccl1tN7i
	 hbM7D/5Vu8hoM4FeW6jZ2uYvC9gxyVO+OBE5exkwlvLTpp22sv+p6b1dYSmSMcXTgQaB4
	 oPwcArJNIRw0fq8eLi/qUbuo0JaezrYpaMQFUUm422E5QqnwwzjaajUaPWiiW++FDcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qCxo9dR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F41606A32D;
	Wed, 16 Dec 2026 16:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qCxo9dR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF001F00936;
	Wed, 16 Dec 2026 16:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438625;
	bh=VNnxKbhoq9RvUEVxlfxro2FREKLMzWbJuiZ+K9Ayz0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qCxo9dR1KhC87zyG51GP+8kszgi2ooezo4nrGcbNxyww2V9wtKL0JaH5K7/W+6FcN
	 M09uvEUjCsfnqhQNE1E9cfJK2YcUTaBq8AzYQM5KEIZnCh3Ygg5mWdkk9FjilCHE1P
	 F2gg46RK9fac/wSyRmtbSLfYuzqlWp0T/El/40Q4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 409/986] ipv6: udp: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:44:28 +0100
Message-ID: <20261216145338.961539840@linuxfoundation.org>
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

From: Ruide Cao <caoruide123@gmail.com>

commit 3a2fdc77a6885bc602d4664b327e8f07aa7ff88a upstream.

udpv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6->flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. An unprivileged
UDP socket can therefore name a label it owns in sin6_flowinfo,
override it with another socket's exclusive label in the cmsg, and
transmit the exclusive label, while fl6_merge_options() still uses the
options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission. A cmsg
that keeps the same label, or a connected socket's default label
overridden by an owned label, behaves as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/9aaca54ab8555a48300d2847a02520694fd4bcbc.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/udp.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -1657,6 +1657,11 @@ do_udp_sendmsg:
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
 			if (IS_ERR(flowlabel))


