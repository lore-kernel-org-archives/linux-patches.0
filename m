Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439861;
	b=htHYP5kHciOkWV1w4EgKceIFRuVhBRHo1nywnocbt77nAHWiu/u+GA6ThhE/Gd6Il3bg
	 MRlqiZRUcHiYt/72p6fKNnOF/mHqwTAnF/SUvCT/TXO4jZiHEKsG6ymhIDUJHLesX2Se3
	 CygJX8uzAGchjem3dx1BhM01v1GNpuT3k44i42VPlEkJk2EO+xgN5PXseJ88O+4P/HXZ/
	 wEzobGS3fY1udL7HL5PwtYNJuhogoewYtRBVKDFbsd8yxdAQ++Td4B7XiSfYnkiJv8lLu
	 vyHwr1eh6T2Bk1r5HhISgzGeWRhqnFjNWwDjMa1bJ/EI7N1zVyHwyrEWkK23AWyEkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMhAhs4TXdrMzKfX22+yBwWsMQStgoXIGH02DpJF/T4=;
	b=bFkWYiC+8ati96HmJC9lKPxiFPa2OQJivsAxZ7BvSPwDCATY1Qo0SPAr6sDQ4fEJtOMw
	 K35Pc7dMo9wazjG3lGohivctmd+fyIDuQNBy3xdywWPpgKLlq/aWAu8Da8m5RiR2Y+QsD
	 FKB0Ga1dP6C2BKATJKgAZAUAciGMvMwfhI3SnM9CBmKwy0Zw74XMDwoeYPxtlJMo260Om
	 C4+Rk7KABvM+t5VarlTaWS73TsA3ovOwlsIBypZlMOjwOelB7JiBpYgLk+P+u7Um5yv3p
	 gfkDpboFYlaAaaHnt0NSu+SY9owpws4EuugrxBQE9jw6ej3Drgt9eVD1vRCDeQo6Sdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qjvWKd1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13472606A31D;
	Wed, 16 Dec 2026 16:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qjvWKd1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9251F00936;
	Wed, 16 Dec 2026 16:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439860;
	bh=yMhAhs4TXdrMzKfX22+yBwWsMQStgoXIGH02DpJF/T4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qjvWKd1NZG2Ye1JEyealu3Zu5XH2hr1+wq/qgN3RNz+pRFyFRkWJpe1tTxWyMeQg9
	 0AV20G0mf86rSEkkclBWGR+a2JRRUUaXO0t7A2RbPbjRSCGQNPZTT/T4B2aI7S8n9Y
	 Pw+5FVGCZK4oUnIo2CH2QyG0FtAItkdivazrMeZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 848/986] mptcp: reclaim forward memory after coalescing skbs
Date: Wed, 16 Dec 2026 15:51:47 +0100
Message-ID: <20261216145349.250918367@linuxfoundation.org>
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

commit b59b9d8d190a5cc36495071d774657e6e33238ad upstream.

If MPTCP sockets receive many small segments whose data stays queued,
TCP can stall on the whole host, and an MPTCP server can be OOM killed
in its memory cgroup, although almost no memory is in use.

When the MPTCP socket (msk) takes over an skb from a subflow,
mptcp_borrow_fwdmem() adds skb->truesize to the sk_forward_alloc of the
msk, and the subflow reserves new memory for the next skb. Both
sk_forward_alloc and sk_rmem_alloc count against tcp_mem and the memory
cgroup, but only sk_rmem_alloc has a limit, sk_rcvbuf, so what queueing
the skb does not move to sk_rmem_alloc has to be released. But
mptcp_try_coalesce() moves only the increase in truesize of the skb that
receives the data, and skb_condense() in mptcp_data_queue_ofo() can
lower skb->truesize, so the rest piles up in sk_forward_alloc.

The fix used here is to return every whole page of sk_forward_alloc with
sk_mem_reclaim(), in mptcp_try_coalesce() once the merged skb is freed,
and in mptcp_data_queue_ofo() once the skb is queued.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a remote peer sends 33000 segments of one byte after a hole in the data
sequence, which are merged in the out-of-order queue. Without this
patch, the memory forward-allocated by the MPTCP socket -- msk_f -- grew
with each merged segment, above 29 MB, versus 3200 bytes with it:

  SNAP label=stage1-1-connections tcp_mem_pages=7168 [...] msk_f=29445248 [...]
  [...] OFOQueue=33000 OFOMerge=32862 [...]

With more connections, the original version of this patch reported that
the TCP memory went above tcp_mem[2], stalling the other TCP
connections, or that the memory cgroup went above its limit.

Fixes: 9db5b3cec4ec ("mptcp: borrow forward memory from subflow")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: the rest of the borrowed amount has
  to be released + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-7-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -194,6 +194,9 @@ static bool mptcp_try_coalesce(struct so
 	sk_mem_charge(sk, delta);
 	kfree_skb_partial(from, fragstolen);
 
+	/* release what is left of the borrowed 'from' truesize */
+	sk_mem_reclaim(sk);
+
 	return true;
 }
 
@@ -354,6 +357,9 @@ merge_right:
 end:
 	skb_condense(skb);
 	skb_set_owner_r(skb, sk);
+
+	/* skb_condense() can shrink the truesize borrowed from the subflow */
+	sk_mem_reclaim(sk);
 }
 
 static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,


