Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869710;
	b=qml30NNWMJpF6WwDMYZCPIaD6sNAWGDiPDi5PY9MX0AdAibv5n+QOpZHqbb0NfUnpUvf
	 JktdSG7J8+UUIgGrEgazdH9JRgyWNR/BSOU0TwHk8WxPf+lIceXgMYfJV5BWCc+zary/D
	 KixFMGHdSdd2aJhKnFwzV4gkPfVr1NuAdtOoSX5YRjZEi14FKI6NySBs5hUm76PGFgSm/
	 cKwQBBoV12ktv0WwC76cnI17LhFJQyJIX2W667ao0/HXoXK7YVTnz7Bdwn5jokrDnrYbn
	 2kSvM0uaoCCuF8LV80uxpG0HZ0nRQVjXvfS4HML1YW9lcRKC+ZzlIhJ/7MccitafZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CE0WVrLrGfN3HppOyjZGiIVclNV/tQMWl/6YsySIx4U=;
	b=xWqEjzXIwkurKD0juAksE73UmSd3rqy+Q/qCz1K5nNYVNq4YkoLE3Q9Gzec+6+pL65fy
	 dHgWBKtUqFant8HAzTtBYmM/c8v9MN3MAFbCqzNmyDH+wkvOKGWm34JUNEK6tyf8xuk4c
	 9A5P+75JXwbHrpZfWEitHmBy459tHtNyk7sAAww2B7xK05tYMMYOjfNIM9X1TmCVScDfl
	 e7JaVpgDOSrbhsSx8PM2fZpbyIJ/Zu6tI4EoWiA6dNdYd0AiQpYoeptY/5O3avDn5K2YA
	 0ptgz4mjwNMLU9lpn+y6rejK7gpV7Lq+u9HZLQV4XvoafUihZgyHm1s8ruLetU7OLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDy6B4o9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985A9606A333;
	Mon, 21 Dec 2026 16:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDy6B4o9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067731F000D9;
	Mon, 21 Dec 2026 16:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869710;
	bh=CE0WVrLrGfN3HppOyjZGiIVclNV/tQMWl/6YsySIx4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDy6B4o98O2dgbm7sfUw/yb4sDmIF9giGJ2fP8v2NlR9nZ1286vMBEMv8BmpzOgWH
	 g+Vfpcpk5gyRLXcvRm7o+C4UYcxhBIFH4BQwSNdIFRDOJNWrvrAkkBw9B7te/WOE1c
	 ZveqDbvK6vCFkwpODfco2u4KT/C1SMEpflty98b0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 145/336] mptcp: close a subflow reset for a bad mapping
Date: Mon, 21 Dec 2026 16:51:26 +0100
Message-ID: <20261221155106.710241285@linuxfoundation.org>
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
@@ -1494,8 +1494,8 @@ fallback:
 		}
 
 		if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			subflow->reset_reason = status == MAPPING_NODSS ?
@@ -1509,6 +1509,7 @@ reset:
 				sk_eat_skb(ssk, skb);
 			mptcp_send_active_reset_reason(ssk);
 			WRITE_ONCE(subflow->data_avail, false);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}


