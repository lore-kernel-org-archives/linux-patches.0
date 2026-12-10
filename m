Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911436;
	b=5mAuM/0rJvhxBGmGtU4VRuybRmp+NwtvYdu8VhiCpM5yjAB0oInpp44NPpWu5QiZfvsd
	 ptMDOX9UmPsP4l3R8pAMbhoWw9T496sXMOwji3Vf6/m/LP0GMFhRRI0uvlE45DVe03sja
	 Na48N12XVUiH74KUgDJznTc73KZ4FPhtOp0fOTsItUd33Wpsqd2yvPv0JlOwq04/nuF8E
	 fUYeI0m2lHeVAm1XkCIG7YCA6z0q+3qF0eag9dnip/XcxAEMM0fkVPJPKT5MfAjBiVsrO
	 WHIIqy7Lyd0jCbjQ39UvjYUCJSLX7J/tFxTAvREPd8iRvfw6XJtzQErenMrgekmDyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KCB367Esik1QaN3QkJOMH8/5QEUFrWK/Qg19GixvXQQ=;
	b=Lu/4+8Oi4PlUdmMPqzR45AoSLRmUiXRSi6MukIxzyIk3AM7oRhIp05nNraHKGkXqHpHy
	 zbaYXLRLRlrcxEcx7gkXzq4wI7vOCMDx1Z3E0wiqy4pb1HcfvTLx32KDnSX4d6vLShEE0
	 jcGuLmdDgbF6RCnm7V/DjnT3EIrR/32OVTpGXdOZYO/sCOm+8CE2bJf8D0pATbc7l9Y/2
	 7uCTUq4HnDgEZwhPY6o4GJz9wgXu76eC5WYhRhcaXSrPiuJPsICcf7XCAZQNxi1g2jBJr
	 ktt4d+ca8lU7kSAceNT/lBXQDYC0awdUBTTBQ07CHpuqsXCBLCjebSZkh+uxfXgXfxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kvq9uNuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9639606A325;
	Thu, 10 Dec 2026 14:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kvq9uNuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392B31F00A04;
	Thu, 10 Dec 2026 14:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911436;
	bh=KCB367Esik1QaN3QkJOMH8/5QEUFrWK/Qg19GixvXQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kvq9uNuzloJ0Q/Ms8JHodI1R/BAeW/CbLJlg/vkPu0NRjaWzyG7HxpaSHJVfCf/u1
	 hC0pMZ+OXoIgcpOnWV+S5mEHI8AHVkj88qDuEd8t0k0d7Yi3iDcHjOfPFJOBSC07l+
	 AoANCWa30Xy3MgYFFzHwGKpF9OII90Ef6v3qjk00=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 466/509] mptcp: leave an orphans DATA_FIN to the worker
Date: Thu, 10 Dec 2026 14:40:13 +0100
Message-ID: <20261210134035.704974511@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 7f1c51dce304a19ea03580f4ddcb5c2b3c0229bc upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2310,9 +2310,15 @@ static bool __mptcp_move_skbs(struct soc
 	}
 
 	__mptcp_ofo_queue(msk);
-	if (moved)
-		mptcp_check_data_fin((struct sock *)msk);
-	return moved;
+	if (!moved)
+		return false;
+
+	/* Only the worker can close an orphan, as it must then destroy it */
+	if (!sock_flag(sk, SOCK_DEAD))
+		mptcp_check_data_fin(sk);
+	else if (mptcp_pending_data_fin(sk, NULL))
+		mptcp_schedule_work(sk);
+	return true;
 }
 
 static bool mptcp_can_spool_backlog(struct sock *sk, struct list_head *skbs)


