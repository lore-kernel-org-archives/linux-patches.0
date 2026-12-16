Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436715;
	b=Tj2aMzxzmh1pw12OGRWVvtswSmFDIN4/X+WFYAJlZSzTild4Nh+YfcjKYB5ZjiYeW5wU
	 LBovVmDY8bdEkV6mFHFVmN2rxsvmmNXp0FlKPA3/dFzPVksk3d+hBDALkzjnf9lETsn3M
	 a58WWDzawy3NFDVE6ya2VNOjYiJJwVbhZRqP1gccv/98nndHur99zLcso5HA3OJa3Hxab
	 vzozZwRMrYl+f0JgbJtVvkC5NGsQK2K+u76PBmh+fXxybgItTDjpDpMkS+F/RlxkoDyOz
	 UhcGoqRC+3elwe6pMxbOzTPwi72nu/GEikaFVkRYEeQ7rxyH0fhUxQNXovQbsvsL5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXJjkjyyxht4bOiRWIYqnxz0oZxVvWA8QrBHbytmXEM=;
	b=aMHiBXIrKDVC4+XCe8MRN6cqefhmkLkPHtIKUESMdJhbFRoQ8Rj/yFaWffiaw891nT1M
	 hWs9TIyExHFkmrJLvg20JanZYgMo/B5dQtG3iIFkbb9xdwBWz22MgYsJ2yniiZlktIMGw
	 6jEMBDDMRz5+QgOaIxU+q9KNhrwguC13dgCyt3XSQUYbGQt5AxsBFnPEYDuL5JKJgWUiN
	 Tf2APkjkjgU+MBFDCVsI9ij8UzJ/kuCwg/D1PX3EGCbdBZcbRHwtpLO0u3em2p0RxSvTZ
	 TdrWyTOjyaUN52w/uR9xsRzF8TcUYfeQtG92leikoOmVl4FpDkakIT5lSsf0VusWanw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDo4anC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EBD606A31D;
	Wed, 16 Dec 2026 15:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDo4anC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1901F00936;
	Wed, 16 Dec 2026 15:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436714;
	bh=YXJjkjyyxht4bOiRWIYqnxz0oZxVvWA8QrBHbytmXEM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDo4anC0W9x40xtf/cLIh3VWxnj9aTq2ote7O9qq5PlUQVpSAwuNu5zNLRtVHtp7P
	 Z4d/EPxPkSFhJxoxDotvSNFA86IoU/klXjQ38QnGHBGxLzCS5Y2UZVPM1vh6HE8NPz
	 xAcZM4XolRBQA+vmGpo8k0ufXV4hb4CL6jlcUpfw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 033/986] mptcp: leave an orphans DATA_FIN to the worker
Date: Wed, 16 Dec 2026 15:38:12 +0100
Message-ID: <20261216145330.318175740@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 7f1c51dce304a19ea03580f4ddcb5c2b3c0229bc ]

Closed MPTCP sockets can leak until reboot, with the data in their
receive queues, which can exhaust tcp_mem and stall other TCP
connections.

Once close() has returned, only mptcp_worker() destroys an orphaned msk,
and only in the run that moves it to TCP_CLOSE: a later run returns at
once, and mptcp_schedule_work() queues no work for an msk in that state.
The receive path, in softirq, puts data on the backlog while the msk is
owned, and release_sock() calls mptcp_release_cb(), which passes the
backlog to __mptcp_move_skbs(). But __mptcp_move_skbs() calls
mptcp_check_data_fin(), which can move the msk to TCP_CLOSE, and by then
the lock owner, here the worker, no longer looks at the state:

    receive path, softirq             mptcp_worker()
    =====================             ==============
                                      not in TCP_CLOSE: no destroy
    last data, with the DATA_FIN
      the msk is owned: backlog
                                      release_sock()
                                        mptcp_release_cb()
                                          __mptcp_move_skbs()
                                            mptcp_check_data_fin()
                                              TCP_CLOSE, never destroyed

The fix used here is to queue the worker in __mptcp_move_skbs() if an
orphaned msk has a DATA_FIN to handle, instead of calling
mptcp_check_data_fin().

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
200,000 connections in which the server accept()s and close()s, while
the client reads the end of file, sends one byte, and closes. Without
this patch, some MPTCP sockets of the server stayed in the CLOSE state
for good, with their network namespace:

  === connections so far : MPTCP sockets of the server in the state CLOSE: 200000:722,
  [...]
  RESULT [...] | left 300 s behind the end: slab_MPTCP=722 sockets_MPTCP=722 [...]
  [...] | veth_end_left=1 slab_net_namespace_left=2 | [...]

Fixes: bc68b0efa1bf ("mptcp: move the whole rx path under msk socket lock protection")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: how the issue was found, and its
  symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-5-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Used ret instead of moved in the early-return check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index fc7eb44f085e1..b1f5860e304ed 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2190,9 +2190,15 @@ static bool __mptcp_move_skbs(struct sock *sk)
 	}
 
 	__mptcp_ofo_queue(msk);
-	if (ret)
-		mptcp_check_data_fin((struct sock *)msk);
-	return ret;
+	if (!ret)
+		return false;
+
+	/* Only the worker can close an orphan, as it must then destroy it */
+	if (!sock_flag(sk, SOCK_DEAD))
+		mptcp_check_data_fin(sk);
+	else if (mptcp_pending_data_fin(sk, NULL))
+		mptcp_schedule_work(sk);
+	return true;
 }
 
 static unsigned int mptcp_inq_hint(const struct sock *sk)
-- 
2.53.0



