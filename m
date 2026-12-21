Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868783;
	b=NL2FJdZscfei98GKmFHJQdnMvkw1c2RVlpYAgSC7Te1W+khtkMKUeT+VnDVYvy/QnO++
	 9jp8dIOYc6bA4kYZDmBrV7I4aszkxNgHqFYxr9Rwa75b3pFSfOhM/6flPfvb27AjPJiod
	 R1otFJH7LGcdY6hyjAfduxUPVpTZVUQyaJqvPiht9HstGBOsC58pozJpkNpKmSfK3nL+m
	 De6nXs9cJRmM7Rhr4m1zFE2jxlXtcPnYNO0QEElFTQj686t54AFeynevXAai0XLmFJr7l
	 qJIXt1F0tkUZvh3JGLgSJ2LoRYAx2hyRaAu3TBeTMcEVTsr4WljvLvdQVGcmJVl7OuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sUMxMeBta5PC2maa8Q2B5tVJqEwydcHk3RCb6Lr+s/E=;
	b=IKbdpuBng/zMzPR+0Wyll7aNQq/kYI/oehRzhabT8Bx72E1gttaAbG6hhSFnisaRwxYB
	 HWbP6mjSu1+RScHL6R0bTfQJcJNdyciDrC4aC53KqolOaGzJAu0AO3kBKyfAXUYSAop77
	 ia6iAGPVpLOvvcyzbEPwv0qZzFeMT3+jJG9sktvAdeh5Dtbfd0eq7dqsTdRRLyIL5HjD0
	 hu1+hUNIrGqhirOW56pgFQU2dAZOUk4byV1Epi6KvCuGF7R1RB1F93taFSlTrdNM9uX3s
	 0Qq8vXVq0ADY9YRyCvY4VaVg31ypLxVQZwCulsH2WE+aSNjGUQ5MWipGmJCj+YtuiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SwdSsude;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6653606A31A;
	Mon, 21 Dec 2026 15:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SwdSsude
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A161F000D9;
	Mon, 21 Dec 2026 15:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868783;
	bh=sUMxMeBta5PC2maa8Q2B5tVJqEwydcHk3RCb6Lr+s/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwdSsude+2yI9pQtYMoWAOFWZxDshQdffKKBvZiKB5ysfawE2tQYk0k6uuMSwk9Qr
	 Gz3B5RhdpHFtrSwUM95gw8jOe0Gj7WxSOZhEvvoSmtyn/YzxFLMHsOIy+3V0/6JGcN
	 hcrCOmq+JSK3LbyZWHX6c563YZjEwgXRievKeBrE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 136/359] mptcp: close a subflow reset for a bad mapping
Date: Mon, 21 Dec 2026 16:50:36 +0100
Message-ID: <20261221155109.234339107@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 41cded202ca5568228236a121af8b3a2e3899565 upstream.

An MPTCP socket can stay in the ESTABLISHED state after MPTCP has reset
its only subflow because of data with no valid mapping, and recv() and
send() then block with no error.

If data arrives with no valid mapping and a fallback to TCP is not
possible, subflow_check_data_avail() resets the subflow: it moves the
TCP socket to TCP_CLOSE with tcp_set_state() and sends a RST. The MPTCP
worker then has to close the subflow in __mptcp_close_subflow(), and
closing the last subflow starts a timer that moves the MPTCP socket to
TCP_CLOSE. But the worker only calls that function if the bit
MPTCP_WORK_CLOSE_SUBFLOW is set, and this reset neither sets the bit nor
schedules the worker.

The fix used here is to call subflow_sched_work_if_closed() after the
reset, which sets the bit and schedules the worker. This also covers
the reset done after a bad checksum, when MP_FAIL cannot be used.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
and with a new Packetdrill test: data without DSS while the fallback is
not possible, here because of out-of-order data at the MPTCP level.
Without this patch, the subflow was reset, but the MPTCP socket stayed
established, with no subflow: read() returned EAGAIN and send() timed
out, for good:

  dss_drop_ooo_reset_server.pkt:30: runtime error in read call: Expected errno 107 (Transport endpoint is not connected) but got 11 (Resource temporarily unavailable)

Fixes: 40947e13997a ("mptcp: schedule worker when subflow is closed")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Add a Fixes tag. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-5-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/subflow.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1498,8 +1498,8 @@ fallback:
 		}
 
 		if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSRESET);
@@ -1514,6 +1514,7 @@ reset:
 				sk_eat_skb(ssk, skb);
 			mptcp_send_active_reset_reason(ssk);
 			WRITE_ONCE(subflow->data_avail, false);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}


