Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436318;
	b=v17bbwApgR8sDXJx0Fr84iumXADHzc1zDKmb4g4KSUcBJAjavbO5AlAqB1SBMOvomqqj
	 ujox2YMoto9UprgI46FS5vc5Eir5UY2qowde4aBLvjQ8enER+RjGJCB8D7yj5kiHJmTUU
	 qyMZf/GIHDQ1KIaJ/VR1cdPV0J6XWT13m9RVrlbf8tjHPPBulg4kLdLNhyWTb2pNaCB/p
	 qgnaOc7Q9mkA6qXbmZ3VINwYNFoD/0BIf4eUz9BDNPikfORmfwqjTW/YqUdkAqy82DiHU
	 az1HtMLDuLUSAWukCGYrirjKoo5D2o6pFSKF1aPBNxcrhElzGWdwhnWOE4aAxPug63Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bBDN3BVBjDH/wyKUy40qiGL6zJDitkiMjhlR43ZEgLM=;
	b=BNOpmz2k90R3exqOXgj7Y4bWz4Tc6+dJhFsHDOCtG/o4kI0QX2LkUOT5evjEAYRtc3EI
	 suF4WS/T9Ksseyzfj/4Txsgk89e7i+64GEluHihX79UjqKjsgG+/VvzXAhCBRQncHf+fH
	 n0iDc2M0/YVS7LElcypy0fk4qdIuEP07NZcKJhAUDhHbT9RFM14/rERrwRkvhs0xnGz67
	 xbl1bZKaHScjOcuMlKLsqotkBa5n2TioDoa6v+kuxT5gO0XAC3Ctc6s2Wcwy/AxRocJEd
	 ddMtahWf8auRFjFsmx3yBISRll0KaBnwN3slUZ7VfmGX0W0lM9dnFq3rZCBJ+awpBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8i1ftTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B02D606A31D;
	Wed, 16 Dec 2026 15:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8i1ftTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1571F00936;
	Wed, 16 Dec 2026 15:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436318;
	bh=bBDN3BVBjDH/wyKUy40qiGL6zJDitkiMjhlR43ZEgLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r8i1ftTuEm2nI+iSB5inFfd0bd52BcA6Q/z+I4JVPOvv3cofQHlLK+xOYauEruEco
	 qUDcsRiAMYHVcM2ILASCPakV7/rKbIPXZ1eZpsdo49yb/uiXcec3VX9ZGtbX/cp8Dg
	 2ZCzeYmBFHfvijaOgS6ZLQp6dd7s+0aV1DvDOuKo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 1012/1124] mptcp: reclaim forward memory after coalescing skbs
Date: Wed, 16 Dec 2026 15:52:33 +0100
Message-ID: <20261216145408.117530890@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -196,6 +196,9 @@ static bool mptcp_try_coalesce(struct so
 	sk_mem_charge(sk, delta);
 	kfree_skb_partial(from, fragstolen);
 
+	/* release what is left of the borrowed 'from' truesize */
+	sk_mem_reclaim(sk);
+
 	return true;
 }
 
@@ -421,6 +424,9 @@ merge_right:
 end:
 	skb_condense(skb);
 	skb_set_owner_r(skb, sk);
+
+	/* skb_condense() can shrink the truesize borrowed from the subflow */
+	sk_mem_reclaim(sk);
 }
 
 static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,


