Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913591;
	b=NbdBBp6bSDSY5oTzxl3dXTeVUo2kn/QSfbJREvAvbydwL/YIBtumAKDPIpd8gENzdqlP
	 cQyMa1EG+LdizM2TcIR4g4k5EAAiFOibzJ7I5coPTxZSJgkQULu8gbe9IdfQqJ5+hK34p
	 9WeH2NJFM6SrJ+6sNCBL9tlNRvCaGO3w7E/RsSFv56fsTO1UrTjHfGU47ZFy7HNwA7pIZ
	 007aqE0NdV42XhH+rr/vzjzRfArpj4mrudgKfJKz7q2Raq2Ml9XnYVl2jCozTWMq68gOU
	 p0WGq7kBEaSJSl8wwjz4RBnXFak/bRMytZY3hFS2h8fRI/v//GxjChX0fRdFkU10sQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scd6vbbXVQOBv90BBHZ7EDoW7N/czCaRUyr3AkYWTtM=;
	b=LyzbVd1yKwPbIMa4ydFTNiTFtDsnPNZKDXWpgOX0NdyaTiJf+jZ+XR/PL9mq+91aBlZF
	 4ssZ09L0wPrLYOgj07XjY7gjOxxkm5vDcEciPT78WuJJ1AB8UuiD0cwR8baOOA4qn6ITx
	 gWXvgl1g5DCpVYzzgbcohM8F3B++LY2xLU3wcoLx1Vj2N6l7BzGAHWmDtbHrpIM3pcV9a
	 Ds0ImCEC34nc1767frsnHwfFbVy8R9yvHA/W8RgiEXjcQnZS0nyFAmLTsMLod/SZ565bT
	 EFaEUrVrPyyLpdunTmmJsp0U+Qzp1FmylixLnrzFY42V0thTcrEPGKSO2rZPJc4Mggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nnVXErCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972FC606A33C;
	Thu, 10 Dec 2026 14:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nnVXErCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941751F00A1C;
	Thu, 10 Dec 2026 14:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913591;
	bh=scd6vbbXVQOBv90BBHZ7EDoW7N/czCaRUyr3AkYWTtM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nnVXErCQka/VK73U+Ya5gh86QDpOpOmKS4lHM0k/mkOdSdiFCIVHp3eCKUeW9mCFQ
	 cqjEQdJv7B/zOnghigX2SQqr0360MRvWVaW3LL1D+VjXUT59L2ZmByX6GMU0acnKN8
	 joE2fDjR6ycdP6x3Qg+7ZdQ/DvH+a5Cn2eD42kP8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 550/588] mptcp: initialize drop_req in subflow_init_req()
Date: Thu, 10 Dec 2026 14:40:22 +0100
Message-ID: <20261210134045.863616209@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

commit ff3a60db8ee81cae9e4282b54c0ab979f5624153 upstream.

With CONFIG_MPTCP and SO_REUSEPORT migration, which
net.ipv4.tcp_migrate_req=1 or a BPF program enables, TCP sockets can
leak until reboot, and each keeps its network namespace alive.

tcp_check_req() keeps a child off the accept queue if drop_req is true
in a request socket that an MPTCP listener created. drop_req has one
writer, subflow_syn_recv_sock(), which tcp_check_req() calls before that
test only for an MPTCP listener. But if SO_REUSEPORT migration moves the
request socket to a plain TCP listener, the test reads what the
allocation left in drop_req, and nothing drops the last reference of a
child that stays off the accept queue.

The fix used here is to set drop_req to false in subflow_init_req(),
which runs when the request socket of an MPTCP listener is set up.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
run as an unprivileged user in a user namespace, with
net.ipv4.tcp_migrate_req=1: an MPTCP listener and a TCP one sharing a
port with SO_REUSEPORT, the MPTCP one being closed while handshakes
complete. Without this patch, the children were leaked, with their
network namespace, without any message from the kernel:

  repro: step 3 to 6: 32 SYNs, 16 went to A. A closed, 16 third ACKs. accept() on B returned 0
  [...]
  repro: RESULT: 16 children never reached an accept queue
  repro: one RST for each connection. TCP: inuse 0 orphan 0 tw 0 alloc 16 mem 0
  === exit code 0. The process and its namespaces are gone
  === after:  TCP sockets allocated, all namespaces: 16 [...]

With UBSAN, the original version of this patch also reported:

  UBSAN: invalid-load in [...]/include/net/mptcp.h:144:47
  load of value 14 is not a valid value for type '_Bool'
   tcp_check_req.cold+0xb6/0x189
   tcp_v4_rcv+0x11f4/0x4230

Fixes: c905dee62232 ("tcp: Migrate TCP_NEW_SYN_RECV requests at retransmitting SYN+ACKs.")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: how the issue was found, and its
  symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-9-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/subflow.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -150,6 +150,9 @@ static void subflow_init_req(struct requ
 	subflow_req->allow_join_id0 = mptcp_allow_join_id0(sock_net(sk_listener));
 	subflow_req->msk = NULL;
 	mptcp_token_init_request(req);
+
+	/* read by tcp_check_req() even after migration to a TCP listener */
+	tcp_rsk(req)->drop_req = false;
 }
 
 static bool subflow_use_different_sport(struct mptcp_sock *msk, const struct sock *sk)


