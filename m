Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384703;
	b=ROUxHU972i+IvLmfm1ZojpNx3k6zjMxVr9tRqpsVlBVL3Mtt95Z3MYZKSROuNHN+7nvD
	 FkPud1igM54YgEF1hkS9pdmjzp2LfMa/buTehuVP1gLWHxWtAiU8FG9ZTlifsSKzcwsHp
	 P2lUGJw0JWc4qWP+uBeqxpFVq3GQwOcnMtnulFTABwWBlaV8csYvVaNHE3WPoPVI6efyg
	 GwCvp/Oqjgw3OKgypoWg47JafGh+/1PK6qtOwUBqecmxuHxqIcdfavqWjcT6a9D0/0bh4
	 uZjm4pEbRPOnVCs6ZPp7PyO5Q/ZibIJ+gkt7NlLNBokHwvu8WjwbjkTLw2+JocmsQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I1rgoP339gMHL7IBpzn1K2eoBunGcblwWDMj6nxqwVA=;
	b=rfZ6j1A4dq20hMXmQz2LS+j6D5ViLC0Ms2+/rgv+GfrsOb61HLWd7RuTnGEASyLDXHwF
	 G8hA4yAChNyRgz/p8LVS4U0KWGe5uPZXHwSHfR0XXMErZvq+er4H7pZAD+wyo6hDeP13w
	 z9tPUHOpDczVMUu41vY1F/Clg7oHhCLvfKcA9/3OIkIBPRfyxiD01oRAbFUEBMFkOzZwh
	 +cRkdpe4EyIZDuQqJk9ND94blUdL34jUl08HmK0k2FqnGAdOYOCRRI+cd5u7qVYVtWEDd
	 9Wfpul4BowKb1AoO01XtqZWZYGPbYH4qhFxLossIbsuotsm2djqKVjJNSIRncUNv4Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJYN9PbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF7C606A336;
	Fri,  4 Dec 2026 11:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJYN9PbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BADA11F000CE;
	Fri,  4 Dec 2026 11:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384703;
	bh=I1rgoP339gMHL7IBpzn1K2eoBunGcblwWDMj6nxqwVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yJYN9PbF1KkePSiv7FgRYe2NUfZqAclLjjzXToge0oOj+9hAeCQgfaSV25rWKitx3
	 tvKReZpAMZ8/xk8uT8pf2MOMfphQGSNLMmem0vMELUJYo9o7xeiej+FuxNnkLw7Pk1
	 Dj0XKmxNX4Yeis1UhG9xp6DDDiRRm1Zgmztn5Jmc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0257/1167] igmp: use the joined device when leaving a multicast group
Date: Fri,  4 Dec 2026 18:54:44 +0900
Message-ID: <20261204100708.758334598@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 6647aa93276cb..b5737190fce34 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -2354,6 +2354,8 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreqn *imr)
 				iml->multi.imr_address.s_addr)
 			continue;
 
+		/* The drop request may not resolve to the joined device. */
+		in_dev = inetdev_by_index(net, iml->multi.imr_ifindex);
 		(void) ip_mc_leave_src(sk, iml, in_dev);
 
 		*imlp = iml->next_rcu;
-- 
2.53.0



