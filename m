Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443197;
	b=wZoOWgiefH3W4WATJetOWN+RajaCk1TdfjR6LrVMJRSQwqWCAAT0Ght1buto11gYMYLL
	 y5JIKmrMFN905yxTMHM9IvL1qyKNYn6p2aP0MENyy40FGanvTkpsQSIu0+gysg0l37Z0x
	 6w+LDwMxQHSUwI+WcE79UuicO9HcGaVUcrp1MrovX8uFzkyD/igVPsyez8GQVWZ+uZaiV
	 B5NlnWrtzb451nRHFzW5/+cPyhheu2bzAyMCipC1ACSh1TUus3nqZQgtuxWGuZiA7FQZV
	 XEvmbtGI09ZQiCB3mvrTbko+uH9a/tMZAiaII/gyeApCeug1fjhOfyX28YoQzl/q8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bg/9+tUf6C532y9Gmpt1tZxDhi7faM2ShJMR9wCfJFM=;
	b=OvK3O3m0udFtaKlTeu3euQrHCszNMa16Jp3Wl6lDp4QRTNy2HnUuRH5WmWTPQjqavfGE
	 qKe2I9679WUkch4C3rN4BemE8ATZBLzo4n6EXh31OAWHcEmlGzA4miGGxFwrM6ZdZ7UJ0
	 cYNWh2B/ZVJHVpyrIghEW6vW3TUFMWCUxXG3CjVPAv+yo5ovr4UOTozh1+685d1DXGbjz
	 GN+kJ6WMKB8C5OayAhdcIw43RrBt7YfdxeBKfE1+KQRRu58rCcqNw0cLjk0h4y9MURwsA
	 1LF01Vp9SqXLvcLHB42UP7HyjijOPhc527lIkScS5hBMvV1Btzh/iOhHaf1TDzIIMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RSI1hSpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D155606A329;
	Wed, 16 Dec 2026 17:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RSI1hSpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD2E1F0156B;
	Wed, 16 Dec 2026 17:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443196;
	bh=Bg/9+tUf6C532y9Gmpt1tZxDhi7faM2ShJMR9wCfJFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RSI1hSpD6WGela5JYgD9L/MnLsEnQcu+hids6WatYe9Niz1siUOWLPtNbSyYn8d4/
	 rCdjkis9fB3BarlURK68KMBlwU5v5P/EgcNY/g3EAmmehw/Va75goHkn6W6ghEJ9e5
	 +Wy9DTkDevS2gVhXEMgVU6mPdHeNvW4Ip6JSbDMc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Jardin <vjardin@free.fr>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Gabriel Goller <g.goller@proxmox.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 300/631] ipv6: check the scope of the best source address candidate in a VRF
Date: Wed, 16 Dec 2026 15:47:56 +0100
Message-ID: <20261216145302.040395596@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Vincent Jardin <vjardin@free.fr>

commit b026cc5ce2f1049486fd4a12b97311e65c51cdf8 upstream.

When a packet is sent through a device of a VRF, ipv6_dev_get_saddr()
first checks the addresses of that device and of the VRF device.
It stops there when the best of them has a scope that fits the
destination.

Since the commit abb9a68d2c64 ("ipv6: take care of scope when
choosing the src addr"), that is what the scopedist of the best
candidate is tested for.

scopedist is only written when the rule scope compares 2 candidates.
With a single candidate, the rules stop at the first one, which only
tells that there was no candidate yet, then scopedist is read without
having been written.

It is 0 with CONFIG_INIT_STACK_ALL_ZERO, which passes the test:
a device that only has an IPv6 link-local address sends to
global destinations with that link-local address,
although another device of the VRF has a global address.

  # ip link add site2 type vrf table 30
  # ip link set site2 up
  # ip link add dummy0 type dummy
  # ip link set dummy0 master site2 up
  # ip addr add fd00:91::1/64 dev dummy0 nodad
  # ip link add dummy1 type dummy
  # ip link set dummy1 master site2 up
  # ip -6 route add fd00:93::/64 vrf site2 dev dummy1
  # ip -6 route get fd00:93::1 vrf site2
  fd00:93::1 dev dummy1 table 30 src fe80::5cb7:13ff:fe96:87ac metric 1024 pref medium

When the scope rule does run, scopedist is negative, whether the scope
fits or not: the test fails, and the other devices of the VRF are
checked too. One of their addresses can then win on a later rule,
the longest matching prefix for instance, over the address of the VRF
device, which the first lookup is meant to prefer.

So let's compare the scope of the best candidate with the scope of the
destination instead.

This issue was found for a development of a UDP tunnel device with
IPv6 addresses in a VRF selecting an IPv6 link-local source
address for a global destination: then it was confirmed with the
fib_tests.sh case of the next commit, whose first two checks fail without
this fix on a CONFIG_INIT_STACK_ALL_ZERO=y kernel.

Fixes: abb9a68d2c64 ("ipv6: take care of scope when choosing the src addr")
Cc: stable@vger.kernel.org
Signed-off-by: Vincent Jardin <vjardin@free.fr>
Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Link: https://patch.msgid.link/20261123-for-upstream-ipv6-vrf-saddr-scope-v1-v1-1-f667ab150ade@free.fr
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Tested-by: Gabriel Goller <g.goller@proxmox.com>
Reviewed-by: Gabriel Goller <g.goller@proxmox.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/addrconf.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -1863,8 +1863,10 @@ int ipv6_dev_get_saddr(struct net *net,
 							    master, &dst,
 							    scores, hiscore_idx);
 
-			if (scores[hiscore_idx].ifa &&
-			    scores[hiscore_idx].scopedist >= 0)
+			hiscore = &scores[hiscore_idx];
+			if (hiscore->ifa &&
+			    __ipv6_addr_src_scope(hiscore->addr_type) >=
+			    dst.scope)
 				goto out;
 		}
 


