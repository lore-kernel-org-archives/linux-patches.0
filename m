Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442505;
	b=48hpqBZhr76XaTjFofQOvD56LKRJAW+2K4AjFGJ3tcgULz0ToW3nHVfaCL/sJJM9Vspi
	 aMLYwYpiH1bRlKksFNggAP+7QdTYyfz38fp9eR/vPMIJBaFvUEN5WFSR5s7LIWPx4baZF
	 hH+hwjDBu59gO8AQB4qZvuF7dyGpFs/Hn9G/s4IZMN39lElWfDhqrLrYDle1zn+2rRske
	 N1AD6JJlbgtfJYD/Lyv4EzoH+by4f+CK1510SzK1g2IwMNjGlYLyJPNdbqjsR3NThtm5z
	 LIv/UnXfGJw46hY9cinB/inPKFjlCfdGJOrUzbFLIpC/ipP5NQnNFp7tJeNGcMAcxVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uq4KxvVG8KPfpiIo8d3XNMaiGPhnIdUs8IkbbIg8gTw=;
	b=w0CBX6+NRG+5YV/0avGx4Z0VJfZ4OKUd5PED3+jsF+UOPRjaXpgG5Runx5+EWk39zKqK
	 u4kEXeeq9xtPnfFwrT6Fxje1hDPkOxk+IS7/TCogUqHfYP0ba5C1qKx5XiFYUpT1Efoj4
	 dtY3U4MyX63yDDeA5xocyUOBN284s4VaNF+us0XZ3F+7DnYxjotO9q4Q29XcGxH9uWcwD
	 TVYI6hCh2FS2m6wu0e54vbIEHciLgW4i0UO8D7Mj5ej0Jn7BhTQrHV4DRPqIsRBHGT869
	 xFr5KZk/u5WqlntH3n+P6ZgVGwB21vSUPg/zHHA45laM3SCyDdDsoOJYQnmMN3du7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QFpMh3+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F759606A31D;
	Wed, 16 Dec 2026 17:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QFpMh3+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3BF61F00936;
	Wed, 16 Dec 2026 17:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442505;
	bh=uq4KxvVG8KPfpiIo8d3XNMaiGPhnIdUs8IkbbIg8gTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QFpMh3+iiV5Lqtq26ANB6oDdTR0HZKtiODNgRKs8atnl3XbDtrvcbnxqP0R+qO6wD
	 5nluZt8DumhkLw6vOXHGc1dbl1jBZBZDFcIcaTm2wbQDme0bsjMQx9ZX+ww8/Gc1S8
	 UkkgLvt1VSqzLyBKMuIwDWJc+x1+yx4i661YnvmA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 060/631] mptcp: push queued data on subflows falling back at the handshake
Date: Wed, 16 Dec 2026 15:43:56 +0100
Message-ID: <20261216145255.637267598@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

[ Upstream commit 595b7d49d4f1295a2be554d1048d6b5cff8d81a4 ]

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives without MPTCP options, but only
when another event triggers a push, e.g. new data from the peer.

The previous commit pushes this data when the third ACK, with the
MP_CAPABLE option, makes a passive TFO subflow fully established. If
this ACK has no MPTCP options, e.g. because a middlebox removed them,
check_fully_established() falls back to TCP, and returns before this
push. The fallback case of mptcp_incoming_options(), which pushes the
pending data, is only reached with the next packets.

The fix used here is to push the pending data after this fallback too.
Not only for the passive TFO subflows: data can also be pending on the
client side, when the first ACK from the server has no MPTCP options,
e.g. if the window announced by the SYN+ACK was too small for it. Same
here, this data was then only sent when another event triggered a push.

This issue has been found by an AI code review agent (Clashiko), while
reviewing an earlier version of the previous commit. It has been
reproduced with a new Packetdrill test, where the MPTCP options are
removed from the third ACK. Without this patch, and before the earlier
commit "mptcp: arm the rtx timer if a push leaves data behind", this
data was not sent:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the test increases
its interval:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: timing error: expected outbound packet at 0.235869 sec but happened at 1.144189 sec; tolerance 0.100000 sec

The client side case has been reported by Sashiko, while reviewing an
earlier version of this commit, and confirmed with another new
Packetdrill test, where the client writes more data than the window of
the SYN+ACK, before an ACK without MPTCP options. Without this patch:

  v1_connect_fallback_pending_data.pkt:30: error handling packet: timing error: expected outbound packet at 0.251394 sec but happened at 1.195904 sec; tolerance 0.100000 sec

Two Fixes tags: the passive TFO case comes from the first commit, and
the client side one from the second one.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Fixes: 6f8a612a33e4 ("mptcp: keep track of advertised windows right edge")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-5-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adjusted the insertion context to follow pr_fallback(msk) after the mptcp_try_fallback(ssk) check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/options.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 77b749461b98e..e193a014a975b 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1051,6 +1051,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		if (!mptcp_try_fallback(ssk))
 			goto reset;
 		pr_fallback(msk);
+		/* this ACK will not reach the fallback path: push from here */
+		mptcp_data_lock(sk);
+		__mptcp_check_push(sk, ssk);
+		mptcp_data_unlock(sk);
 		return false;
 	}
 
-- 
2.53.0



