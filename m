Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438628;
	b=wpaLrWFXWgkTo6YgsiaThagIupxYIdILLh7w8uguXfn0e9ypIPHAcq+ePqWjHCxo4jNI
	 MxXv3WM9lJHHPdFSW4wiEksIfHh5k8YDLnuhfDy/AziYjzsXrasD6BH9rxVZT/vXhSdZv
	 35H4clJq1dhouEYCS1Syq5EqtghVx34hRTy0Epin2CevXP7R+T+LbO4bEJfUGC2EEq3X3
	 YQydluwNSspsctXpaVpMSv5Yw8z/oEODaNUa9uvhG0oyoAdF03O1x4HFoSK13ISGw6VmA
	 j8jcHScv+91ONvMJKx5qCssiJNmtljKuYjqCqiGRbKyhPhtzCvmnonK33w0dk7OWFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vcIbl8rxNkFsXqEziMI+LeBKlvJH7oc8alOIKjrk74=;
	b=5RltMe4sDUtTWBJiT3zDNbJ+C+8mb6/RStI5nlc54QMFEdKzKLYiGpSmGyfOERLofHYq
	 GReJwRzrj/VMQPW3Z96puxIN493iEH1RKP+SMKGxzweuwqqbtPPqpFSyWcwS+4kFvH1OM
	 +2Z/9m3Tua6eS0AHf+HcPb3yKSgjC/CsXtF7/I+OZ1x/lE5Lbcf09dAj0RdJ3xGH4mwYQ
	 JsIN7l2f2eI+GqHjLTRAtkJ+SeM2jo/Zq4DdR/gsXhrgkNTRi4ZkwYk5yGdaXiDbE5oTf
	 WkdqCUo6sGb7uCK/cclmt4Y1QojjfOG/WLp9d6n+kJIWIC812W+2Umj4JxhQla8NKNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YU58Cq22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19511606A321;
	Wed, 16 Dec 2026 16:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YU58Cq22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ABF01F00936;
	Wed, 16 Dec 2026 16:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438627;
	bh=/vcIbl8rxNkFsXqEziMI+LeBKlvJH7oc8alOIKjrk74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YU58Cq22jnenvP9iL++R9l1BBtCQLym1/WwU1nYjPL+MonyqVcd8+CjUDkQ7E+IvZ
	 MY2Z2NyOvYN8y/1b6xRMjgLtWMqIJvYANL0RpG2Qha4HxEmBa03qn9++5+wKCH+XZ/
	 W2xEblVV9HpvjQ4pEBBObelzqZyeRGI0hSdtSZ2A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Jardin <vjardin@free.fr>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Gabriel Goller <g.goller@proxmox.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 410/986] ipv6: check the scope of the best source address candidate in a VRF
Date: Wed, 16 Dec 2026 15:44:29 +0100
Message-ID: <20261216145338.983858783@linuxfoundation.org>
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
@@ -1899,8 +1899,10 @@ int ipv6_dev_get_saddr(struct net *net,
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
 


