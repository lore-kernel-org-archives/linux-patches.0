Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868786;
	b=yRGv6RPreF6PrtnEskU/c63fdL6j/neiGBjR2vyTY3Ozc1YK3RfJvQGBvdmpm8s00Pcx
	 76Vt2Hz/6OBhFPqyALHmsYkQ5YADdXaplVzWYkVRFUwSt65TQ9i3Z8YL+qbCqsVBeuR7f
	 Oh+ItJS2+n6nq8hetDklvdr4GUQH+mqeAKlJs6AiJaSK8dUxcf+ngsXgf92VgbXD8+xgK
	 OgDiwfJGpGRayEfI84BFTJOaNrLA0wzt7a9yeMAiEvLaPlLp+xVnKDRXd/qH8ZpfEwFYC
	 HveXnKMdn++Sqta0fVTccFXltYbhBHI4Gegjqza+BtXhRf4UYTSditqCXj9Z9pJJePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8qSN7eK47npo9GoMZuSoIIKyQ9NzjZPE5G/uHczKjo=;
	b=l2ZzGgi/quxiPj11XoZZdTMEEDNpxnxWvGe5Bs53jH0sfCd0f9oDAsF/ZGsL5snHSWi5
	 S4LAzojii7DM0WG8Jyibwk6MVNlTaMl8SYNORxFByDITtFjBlWS724aKzBOqkroi1MwtC
	 vu9TkxwHAHwjHn3chC6Xyq0GV0EcaeWQIbx2SiuXFWTnPARcco7G+NjWJGAadDQHw98I+
	 8+JLscT7npsxkQj3Pzu15YCJ1xaXIMrMZ+awK7laX1Roebtu7fVz5DdLSmUPDQjIMOTHf
	 fHZOiCLJbHcUWPsjzmKUfbWDf2uua4RgIAjmB4JFs5/KvahQT3DoDCcFeZPDyP1H3/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IPAMZZ3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B617606A31A;
	Mon, 21 Dec 2026 15:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IPAMZZ3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC751F000D9;
	Mon, 21 Dec 2026 15:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868786;
	bh=K8qSN7eK47npo9GoMZuSoIIKyQ9NzjZPE5G/uHczKjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IPAMZZ3GZm1G4Py4DwT/qjj6REuFtY7GXT/CYP2sdI3mRl8paPvHkfw5Bc07IO0DT
	 fYX9vfRu/cdybHu8jcotCLqPJ5cvr7PmPxmbb6RAplCqhTE7EkgriyHo/4w/FMI0H1
	 1dkVxW/4+1w2qyAahTLXyhKO3FNDTc/bZP8Dxdrc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 137/359] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
Date: Mon, 21 Dec 2026 16:50:37 +0100
Message-ID: <20261221155109.258627643@linuxfoundation.org>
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

commit 7655122a008a496b160de6d422919bfc0dfe5295 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/subflow.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -315,6 +315,11 @@ int mptcp_subflow_init_cookie_req(struct
 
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


