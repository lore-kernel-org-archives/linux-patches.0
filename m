Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440770;
	b=Wak3l+kvxQFteyBQfIwxagFgbCmIdnI2ZJJwICZ2+DakMRkUb2fanKcQqF/Nt9UMWED8
	 d4VhdwtGKovf4ODNG+8J3v0FszG3GdrP8TyhQ78N6vjPmSnem1n9elWGdfI0lyrngdFz6
	 YQJRwFu44KrU/FV+sMyu1MxQUP7g34hxzctcB94sx6eADHVAqsn8cTbBPb0Rgd2j+aZcq
	 TVhXxomM9GEbQ4Dv9oGX2472bnesFXRS1DWFbAxAKC+95LmwUjGcaHMf7cT2GCl9KTrRU
	 1Vi6eRzmoSnwN1/jmxLcLGelncFzmsSXUr1R/Qlokv03SP6T6k0IOcx29rAOSoPeNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0lgZTaY27E360mex13e+VUOgs8jq+XolVZZdKCgs4Uc=;
	b=WZURCdU0ttnYB2L/RlBimDmyk56DFesZteXlon1EMVfnM5ArJwQk+BA1/VBfgQ6XfXp0
	 lusgez8VgPeIiKtCvN19MHX6QpZO2gyROYckPOYRjFJR5eXJ0CvYqzqeb+VMpPObzzy5V
	 PlRqDGedYuuwjYq8wpOyMOyiE86w1SgkVRlHoERr0wfMPK9Eua3ZJOaOQynxYB1t1iU4U
	 jIh3p3dgXpkrbbscdKmE1wZLm9CIKXTnt+4B0CPxtzGsnRO+oOsVHlM6xTz5vaDEpRIvV
	 pUKWbroWD9dEtJkAz+IqMO1B55/LwCO8l3A+htUg49OzPAO6gW8YQtGaUjVx4NnDLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tg1lmlkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10AC606A331;
	Wed, 16 Dec 2026 17:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tg1lmlkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B3A1F01566;
	Wed, 16 Dec 2026 17:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440769;
	bh=0lgZTaY27E360mex13e+VUOgs8jq+XolVZZdKCgs4Uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tg1lmlkbSNpWssrfL05qZoL6PPGfh+iFhFvG7akLm2wWAf+rWwiBB2Bh/89H8cL32
	 8frTXdbe2/a6CZ9JTXNlWfsIM4xPtWM+QaGADm/sA/0oCKiiy5g16KmfERLhJ8WrXO
	 BLzgW13n5nWjmA/t9W13sUgVW+0V0ExY7AHFhJyw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Yuchung Cheng <ycheng@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 138/747] tcp: Skip active TFO blackhole detection for passive sockets.
Date: Wed, 16 Dec 2026 15:43:28 +0100
Message-ID: <20261216145309.391225088@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit a315bda185d4b0b50a387162370ee0b7cca86faf ]

tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
tp->syn_data, and tp->syn_data_acked to pause active Fast Open
globally when an outbound TFO connection hits consecutive timeouts.

However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
to 1 on passive child sockets when accepting data in SYN.

When such a passive socket later hits consecutive RTOs,
tcp_fastopen_active_detect_blackhole() misidentifies it as an
active client socket and calls tcp_fastopen_active_disable(),
disabling active TFO for the entire netns.

This can be reproduced with the script below:

    0 `sysctl -q net.ipv4.tcp_fastopen=0x203 \
       net.ipv4.tcp_fastopen_blackhole_timeout_sec=3600 \
       net.ipv4.tcp_early_retrans=0`
   +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
   +0 bind(3, ..., ...) = 0
   +0 listen(3, 1) = 0
   +0 setsockopt(3, SOL_TCP, TCP_FASTOPEN, [1], 4) = 0
   +0 < S 0:1000(1000) win 32792 <mss 1460,sackOK,nop,nop>
   +0 > S. 0:0(0) ack 1001 <...>
   +0 accept(3, ..., ...) = 4
   +0 %{ assert (tcpi_options & TCPI_OPT_SYN_DATA) != 0, tcpi_options }%
   +0 read(4, ..., 1024) = 1000
   +0 < . 1001:1001(0) ack 1 win 5840
   +0 write(4, ..., 1000) = 1000
   +0 > P. 1:1001(1000) ack 1001
  +.2 > P. 1:1001(1000) ack 1001
  +.4 > P. 1:1001(1000) ack 1001
  +.8 > P. 1:1001(1000) ack 1001
   +0 `nstat -z -a TcpExtTCPFastOpenBlackhole TcpExtTCPFastOpenActiveFail \
       | grep -E "TcpExtTCPFastOpen(Blackhole|ActiveFail)\s+1"`

Without the fix, the last nstat shows these incremented by
a passive TFO sk:

  TcpExtTCPFastOpenActiveFail     1                  0.0
  TcpExtTCPFastOpenBlackhole      1                  0.0

Let's skip passive TFO sk in tcp_fastopen_active_detect_blackhole().

Note that tcp_rcv_fastopen_synack() sets tp->syn_data_acked to
tp->syn_data so there is no path where only tp->syn_data_acked
is set to 1 on the active side.

We could check tp->syn_fastopen_child and return early but removing
tp->syn_data_acked check is stable-friendly.

Fixes: 7268586baa53 ("tcp: pause Fast Open globally after third consecutive timeout")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Yuchung Cheng <ycheng@google.com>
Link: https://patch.msgid.link/20261201104011.2286047-1-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_fastopen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index 6ccee7480232d..e16b1828c8a5f 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -597,7 +597,7 @@ void tcp_fastopen_active_detect_blackhole(struct sock *sk, bool expired)
 	 * Fast Open globally after hitting the third consecutive timeout or
 	 * exceeding the configured timeout limit.
 	 */
-	if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) &&
+	if ((tp->syn_fastopen || tp->syn_data) &&
 	    (timeouts == 2 || (timeouts < 2 && expired))) {
 		tcp_fastopen_active_disable(sk);
 		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTIVEFAIL);
-- 
2.53.0



