Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444904;
	b=ICq77mrhhkaKjO4Y6V/RvrgejyVDkOktwtXUvLWwOQ+yi6uI+UkJ5CAuQqgC+rq1ArkR
	 OP0v22KeXLpR3q5X//Q9/VPywIMSyHd0p/pZkHb+20Ha4aza2lj0xRK6gzAv/qLOhX7rv
	 MZ6EeoW+aMB4UuvY3zMviwNnoVSXM49cOx3nFB2fZgbXssVG8fQi/DGYth3PnAfp8MmiG
	 Et05zQyqqRIjnHudcY2ItceBMwzequuxIXA1TN4pix6UovlhBXi48Q8rzWZxq/QbLeFia
	 o1FAHRw0uOlPhSZyWXFFqs/mdDFIJ4WK/X/w1SPBfcGGPsCyGCUZSnv+q/FtXcm0dMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q5NGBFbJdLOjbkE6dUDg58KcQJSLueky+Qci6DwHHks=;
	b=Le0bkER1SdG84FLYKvn3E0iDE5LY1jHA0Br0Ea15bwDVPVHOT+CaqLBHuQA+4LbZJjtr
	 6x5FLIUKpg4z7MHuigBHh/sjEfBZFg33EcM2EZXROFshNsfAXwUrVqeRse6dMKJ/JwUk2
	 hfEE7VHmex2PexQzl+z0WgIURRTk/qLD866wEp38YrTQdkt0exzq2geyuDwQsw+v1QZdr
	 1Mj49kNUyBl/Eumkuoyl3g5rT+WNL2HPnbCV40VGuBJNmzJiRYnyKjE0CyIsGXjPKt1zT
	 lHKeCN0LFXJzpp4kM6bHjooBtYVtV0JWUFx+RGYFDIFlxIwYpTi73mW8m3NuiaAa5YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="OBKxA8/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE463606A332;
	Wed, 16 Dec 2026 18:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OBKxA8/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C33B1F00936;
	Wed, 16 Dec 2026 18:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444904;
	bh=q5NGBFbJdLOjbkE6dUDg58KcQJSLueky+Qci6DwHHks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OBKxA8/4+W1m1S5gsP3lW/UDiJaARECROzVlrh3QlfSKGHqMTbVz3tYrtqDzKVu0B
	 5QRCtjw7y1EJSZ82WN7FZhvb23yeNGQsPiGITF9RYnuJcXkmUQOmkrNRz/5hc79G8c
	 OoamLexedwFl32ykE7cXafq2gUj7IqN7wXdMmBl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Jardin <vjardin@free.fr>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Gabriel Goller <g.goller@proxmox.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 272/540] ipv6: check the scope of the best source address candidate in a VRF
Date: Wed, 16 Dec 2026 15:48:49 +0100
Message-ID: <20261216145253.709891150@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1842,8 +1842,10 @@ int ipv6_dev_get_saddr(struct net *net,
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
 


