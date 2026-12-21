Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870197;
	b=gIcLsxVjAQIWYbvylm2karS8qon6Wn5U59gi39pDPP4cGT8euxbjsE1DwDbirtFt5Mop
	 CHPIF0menYz6drzWngyUhdPlHj1U2QuiV8okn3esnU3D69WNL7GnBIKLYWHDNd5JStXVF
	 S2C5XDbmbEjoKUpwXmGxaknrdOlknX6FqvVp5BGiWbBIEsiMjspo9oXh3ARbTOVo0bBmB
	 FVftOES9FTFtG/4ZH0c1cKcXI2+BToIEYSOaRmFq55NBVStBPCyAJeLVx9CfgVchwCIlp
	 5QV/FCjNFkB5sVxPt/drkhOJpNAn2EQAct/5Ary1bsgRclQJqGzU78F17ow4fRRRofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gfJNzmIR5eT/OusLQPZ6tWr0aONeSuSsW2bdmOtf544=;
	b=SzeFBPqYZnhHa0HIVwxpdviIx+KjQTFJsw8EdxwKSL82kOH7cEdwrbSdVn0Fy8HZWWNn
	 zcjs7BwLhx7DEm5Sa+FyNtpYUGzhie4RJwx/r0nvo7jQ6EIKJ+Qwx1l72D+G5RsdvU+Ry
	 3v1QxPr+FfVEkYQJSg/ncoSdwJXtfW2wJgHKp0dTsEsjVyylvNSxuX1ZHPKvetn0gu7hC
	 VHUqEcE8aDMo4outGJre3fsVeyaPSFRfQxuCI/Hnq6F39HVJuJlRra4wfWGlRb/rjk8al
	 4TfjPGiuzN81clFzpfR+4JuE7HR6dem9dBPxXad49QzPRBIiH1FgY2zp/cSo/lCakXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fBAwx/D0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5295606A333;
	Mon, 21 Dec 2026 16:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fBAwx/D0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32ABB1F000D9;
	Mon, 21 Dec 2026 16:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870197;
	bh=gfJNzmIR5eT/OusLQPZ6tWr0aONeSuSsW2bdmOtf544=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fBAwx/D0BreYKgbFOTvO2wKfHpIqvSuQapF4EzqIJii52bEbu7M4MgHNZsxs3+1JF
	 Kbq5YYnmPO4GRy1N6BJMHuqCh7Iyg2pKiiRgoxudCcKmRsoPfcTTMgpdsijINZrGdt
	 qjrEt1696ouPBP6qDlkSzSQjV61PJQCCGc8v2FJw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 323/336] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
Date: Mon, 21 Dec 2026 16:54:24 +0100
Message-ID: <20261221155110.896395177@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 7655122a008a496b160de6d422919bfc0dfe5295 ]

With SYN cookies enabled, a port-based MPTCP signal endpoint can stop
accepting new subflows until it is deleted.

Nobody calls accept() on the listener that the in-kernel path manager
opens for such an endpoint, so it must create only MP_JOIN subflows,
which never enter the accept queue. The listener is marked pm_listener,
and since commit 3d041393ea8c ("mptcp: prevent MPC handshake on
port-based signal endpoints") subflow_check_req() refuses a SYN with no
MP_JOIN option on it. But a SYN cookie does not record the MPTCP option
of the SYN, so mptcp_subflow_init_cookie_req() picks the kind of child
from the options of the ACK, without looking at pm_listener:

    ACK with a valid cookie and no MP_JOIN option
      creates a plain TCP child, or an MPTCP one if it has MP_CAPABLE
        which stays on the accept queue until the endpoint is deleted
          once the queue is full, the listener drops MP_JOIN SYNs too

These children also hold a reference on the netns: since commit
724ee40d2dda ("mptcp: pm: don't let listeners pin their netns"), they
are what keeps it alive for ever once its last process is gone, unless
somebody deletes the endpoint, as noted by Clashiko on that commit.

The fix used here is to refuse an ACK with no MP_JOIN option on such a
listener in mptcp_subflow_init_cookie_req(), so that the request sock is
freed and the ACK is dropped.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a client sent 1025 ACKs with valid SYN cookies and no MP_JOIN to the
listener of such an endpoint. Without this patch, its accept queue
stayed full, and another client could not create its additional subflow,
even 130 seconds later:

  TCP: request_sock_subflow_v4: Possible SYN flooding on port 10.9.0.2:6666. Sending cookies.
  [...]
  C2         4.007  [130 s after C1 has gone] RESULT: subflows established 1, in SYN_SENT 1, the service works
  --- V, after that try of C2
      listener 10.9.0.2:6666 Recv-Q 1025 Send-Q 1024

With the same reproducer, adapted to delete the namespace of the
listener after a few of these ACKs, this namespace was not freed:

  srv: listener of the endpoint: Recv-Q 4
  srv: deleted, then NOT taken down after 60 s

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment, the details are in the commit message. Commit
  message: how the issue was found, its symptoms, and the netns pinned
  by the queued children. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-4-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/subflow.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -313,6 +313,11 @@ int mptcp_subflow_init_cookie_req(struct
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
+
+	/* PM listeners only take MP_JOIN, like in subflow_check_req() */
+	if (unlikely(listener->pm_listener) && !opt_mp_join)
+		return subflow_reset_req_endp(req, skb);
+
 	if (opt_mp_capable && listener->request_mptcp) {
 		if (mp_opt.sndr_key == 0)
 			return -EINVAL;


