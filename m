Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917975;
	b=GZ1WTHZn3HBi6dzxjzTUKQcwOLC9MoqxsSTiH5mo3DkgJXw+wrD06P9aoF56YO+Mu1TF
	 5HMyqIhlru1UImTPP3x2hlVPbBYt32IUFrQ+FA08icnz+PYqbIUNPzLecrLuRvx+xAIO5
	 IS9d0zH5V/FD4J/UJrK2Ni6+Bmgo0nzbB+k+49RMO6KcfmoJ7MZ/5wySrmTeuyHVKC6Pc
	 hrGLXOt45jXfbJVMhv46Fg9NipcbzNh+8l/1R3I+5YhFFurV0j9VsKsirW6habC9R+2G8
	 EYswdmLkPplJQJqPc15Nt+UV0BxXhLEhQYWomj38BqIKwqfFq1vmaA7DtQDb01ksEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ByT7JamiviIbLjJV6x3fRXB2XpyCr73/gfDGXaQ6A04=;
	b=1ZWZljEjTMjHoY0vwC/c1ko7MS+7mXh42Za5zlYz5gDYa0lSS6tMNnlnx1cibIIwDCax
	 JObjjWnLptqM3LBnq5c/PiuEAmlsxbo4zls2yfSm2ZBVDaJLbZO5VVNqL5KLAEuz2fZne
	 Rvjhfm55gHSyb+voP+vCk8V2k926y2xC2yia0zIRZ7k3h/9UlgNv4jddH2bLKMtEz5Tou
	 OtfrmGJ+sFg0L+14xDoe3PQUfJH3vK3CYmyctRsg/+J5BymWMOtWYMMo2nfUjBIc5cOQn
	 DuAE9YMK/PV35XrvpvXVEPDxTgXsgMyE6CsPqz+LHeua1ateOh+5mPeQWEvF/fLFzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t7BgnvnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FAF606A31A;
	Thu, 10 Dec 2026 15:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t7BgnvnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590F21F0092B;
	Thu, 10 Dec 2026 15:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917974;
	bh=ByT7JamiviIbLjJV6x3fRXB2XpyCr73/gfDGXaQ6A04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t7BgnvnU3Hsuw80NHA6/ftPK2cswkxKjg02qD6ITeLR+/b5Eu5TwTNjGe1RHOmcAk
	 JCXmbpg3BNFFSZKiwb1C8wQBVwHpcvVuwJvrZSu+yjGIKlnWr0uqr+/W2XNDYTtDdw
	 Db5u25cY1PgdGyffc1QPRsFXzv8+6wOmLdo+VuaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 420/443] mptcp: initialize drop_req in subflow_init_req()
Date: Thu, 10 Dec 2026 14:40:23 +0100
Message-ID: <20261210134031.240803323@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -152,6 +152,9 @@ static void subflow_init_req(struct requ
 	subflow_req->allow_join_id0 = mptcp_allow_join_id0(sock_net(sk_listener));
 	subflow_req->msk = NULL;
 	mptcp_token_init_request(req);
+
+	/* read by tcp_check_req() even after migration to a TCP listener */
+	tcp_rsk(req)->drop_req = false;
 }
 
 static bool subflow_use_different_sport(struct mptcp_sock *msk, const struct sock *sk)


