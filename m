Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868791;
	b=jVHDxIY5jgYPY9GcHtlpb/4U3my6NszLyP1bTQBUuiZ6Ocsr10X2LzKmrnQLa0NUQNyM
	 cd8GaN+0RRxovZF//+hhhdlUsFqnnyREuJJ+N5XH/jV1FRSYuLSXV9913eP4+DhJ3VeQ3
	 GU64yD1sFo5ET9ohfUq+7qAwxhoVpWxgD5fI6GjgBo7gW2DI8QXMf9uOAamN/svW0X0LM
	 IdOtb6vNH9dAz1EXD6pteAW896LrzfnlReSYreOS/4rfq4LHQiTcpxkpzCljPr60PZIVF
	 IHWBrk1BsnVyc6R6YsyCEmompnltErAtLA0C8gFicwGQjCsmW165DqzdL3YvvyoIuHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a/WTeMi+cjkj5VYwvhj6f8LczGgwd8HJ2ccVTmx8lXo=;
	b=IVUzfELli4xFuZe6xfCC1rmAlRs7EcuyKLDbUgXGwtAqq7ErX0C4HJFwD8iH4W4l7K/g
	 mvxqaWPtq695Ioj+H9CPVGXgTUcQS4TZtacQ2pu8LJL0btJvTiNKJCYvxBOmbPv/HzfeF
	 by2Uc+aVzck+f3f/d16Z9ziWGvc5RrGOnMrDcYclacLsjdTY2uSFHwWrnrHVgrNrIhtxn
	 8cEftzekE+uyEMQsp0eGjdoRKx5H4yXtmyu7MRFgXxcssTweYRzon8ZTiQOOZNGYb1E0A
	 2yy2rqrN4DFEoYuRsizJXTKINXe8f66Zp/vAt1rDmW4jlenXHrUqfdffbQ13Za42ApA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F4C69lzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376C1606A31A;
	Mon, 21 Dec 2026 15:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F4C69lzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972181F000D9;
	Mon, 21 Dec 2026 15:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868791;
	bh=a/WTeMi+cjkj5VYwvhj6f8LczGgwd8HJ2ccVTmx8lXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4C69lzYz89pKnmfdqYrNfhz7zWL5gOiGJp7txU9NuL+lT2hDTDJEhnOx4sEI7GVN
	 hhNZZRMxkFdb1HWJdW8SB6JKntNDKxdV0r1HHVvl0sIu78IPsa0/WwUcd63RAaz8Ky
	 0OcJIReKtfOkaQXwHM8mkj5Jw5PtiDrCYBgcfQGY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 139/359] mptcp: start close timeout on initial sf shutdown
Date: Mon, 21 Dec 2026 16:50:39 +0100
Message-ID: <20261221155109.304969081@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit 7ec9d7df2f8c3a027e4f2733007f796b31eec7ee upstream.

When the initial subflow is closed while it is not in TCP_CLOSE, e.g.
after a FIN without DATA_FIN from the peer, it is only shut down, and
stays in the connection list. The check for an MPTCP socket without
subflows then missed it: it only looks for an initial subflow in
TCP_CLOSE, and when this subflow reaches this state later on,
mptcp_close_ssk() ignores it, as it has already been processed. A
socket still owned by the application then stayed without any usable
subflow, without close timeout nor error, and with blocked send() or
recv() calls, for good.

When only this shut down initial subflow remains, start the close
timeout, if it is not running yet.

This issue has been found by an AI code review agent, while reviewing a
similar fix, and also reported by Sashiko. It has been confirmed with a
new Packetdrill test: the peer closes the only subflow with a FIN,
without DATA_FIN. Without this patch, send() stayed blocked:

  subflow_fin_blocked_send.pkt:26: runtime error: exiting while a blocking system call is in progress

The check only looks at TCP_CLOSE since the commit below, and
mptcp_close_ssk() ignores this subflow in this state since commit
d82809b6c5f2 ("mptcp: avoid duplicated SUB_CLOSED events"), which is in
all the stable versions having the commit below.

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2762,6 +2762,14 @@ out:
 		} else {
 			mptcp_start_tout_timer(sk);
 		}
+	} else if (list_is_singular(&msk->conn_list) && msk->first &&
+		   mptcp_subflow_ctx(msk->first)->closing &&
+		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
+		   sk->sk_state != TCP_CLOSE) {
+		/* The initial subflow has only been shut down, and its later
+		 * close will be ignored: start the close timeout now.
+		 */
+		mptcp_start_tout_timer(sk);
 	}
 }
 


