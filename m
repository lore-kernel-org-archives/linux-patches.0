Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387326;
	b=UTTTyBYWPob1+BR/lfX//L+uANNYkYEUnpPqIvt8k98Ll9hunaXD+S0rSikC5oumneCS
	 rDluvEHXRnJiU6focjmWtE8/TJ/Me4+HvPjcme+X7IeVZ9Uh/MeZVEzsSYKNcuhSlnXRX
	 q5undkz/cCSIq1fjqBqg5hGu3CYS/yeWNaPlRFU2kY2JhHWp1CWzedWk2Bkd/h8atrUr6
	 d4ZQ2rvaA8AqSW9EKegjQ9940YpmZWQUVAhiMb8+os7+NirOkbRPU6+J4wVQldZ+GcCti
	 Ff3n7e44vTa8MDttIRZTmzWMKZum4BOe/bDKGu40XNnKcAWPtGkSq/lC+86W9FqbTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUoYF479HpM3mXRYQcj1gNYNHRf8xjTLFETzBha0PF0=;
	b=h+tMSSEGdH7is7djSmwnvxqHHXqTa7QFNR9Tt9sLx2Rr+XjnkVwMSX4RAAmJYfy7vk5U
	 gz34i6vNfunDeGEF2UEhGsEDV45IKvOVi6KlksBRWnnLvcObxzWRz/SE6s5vQhzGVj9lN
	 0y5xYpYvQI3iKNdbgHn88FJi1RtT2G8WW+0pWs2yS2DrQnYJhDZ0IaiSz+qWRU+tSDp97
	 h0MRRQB8YY55kBQtWKbgufkswpTpo6WNvb4h8ObnIxgzC79Kiy5sf5wNpPWerCtmbrvQm
	 EKmKyu3FSpdQJeogWoZC/WvVTnR2pcTlPnb87INqy4nCk4esjQnr7G66BlAvl1dfzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxGabgiI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ACF606A322;
	Fri,  4 Dec 2026 12:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxGabgiI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825421F00897;
	Fri,  4 Dec 2026 12:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387325;
	bh=aUoYF479HpM3mXRYQcj1gNYNHRf8xjTLFETzBha0PF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jxGabgiINcmG4pK589aFmEsTeUwTbKjg5nahmhrB9uNoKZWTaNnHFQ66PHRsk06YW
	 H2nVXe5yoDFNTd+e74QEpr6xW22LXTzyJ0W9nn+e8rlGy4r6aGBkLDeJR6Fne8NkV/
	 ZE1JX1ssg9OBniEIJTz4huVdAs/jIH19E+dOSx0s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0199/1059] igmp: use the joined device when leaving a multicast group
Date: Fri,  4 Dec 2026 18:55:30 +0900
Message-ID: <20261204100649.439272588@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Junyoung Jang <graypanda.inzag@gmail.com>

[ Upstream commit 19ec8416a76c08326fe5f814410a1b43046e63be ]

When a socket joins a multicast group, the ifindex of the device is
stored in the socket's membership entry. When leaving,
ip_mc_leave_group() resolves the device again from the request. If the
request only specifies an interface address and that address is not
assigned to any device, no device is found. The membership is still
matched by address and removed from the socket, but the group is not
released on the device it was joined on.

The group is then leaked on the device until the device is unregistered.
An unprivileged user can trigger this by joining with an ifindex and a
non-local address and leaving with the address only. It can also happen
when a socket joins and leaves with the address only and the address is
removed in between.

Fix by resolving the device from the ifindex stored in the membership,
like ip_mc_drop_socket() does.

Fixes: 4eba7bb1d72d ("ipv4: igmp: Allow removing groups from a removed interface")
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261109125312.2208874-1-graypanda.inzag@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/igmp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
index f2c4dc7e24ea6..59b4907ff70f4 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -2301,6 +2301,8 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreqn *imr)
 				iml->multi.imr_address.s_addr)
 			continue;
 
+		/* The drop request may not resolve to the joined device. */
+		in_dev = inetdev_by_index(net, iml->multi.imr_ifindex);
 		(void) ip_mc_leave_src(sk, iml, in_dev);
 
 		*imlp = iml->next_rcu;
-- 
2.53.0



