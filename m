Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441288;
	b=ltuaAvaJWS66WZ1ulK4r91fItJEgdKKb/UnkxukpOHvRIYFUcOqY3h29+953rg9YjG+w
	 Nq2QMjXoU9UOiYfnsC8g58Z0vn0p/f6qEOCIIExVyQ6D3PuNJgDJlwv0StIhYWK6bBNxx
	 hySX8L4JvVjqaA3ZDSXb19wiOkS4vo1naBw0YXknrQoYr+gULzNSIHVtTUqR7Uu4AjWyn
	 nXpqaNZKvnbzyDNJNrOpZTBnDqQ/FneKz4Yl5GhgzH/mo2iOSfQevYoKp2zvGx+CROHhi
	 GtQX1g4pD9vg90hpo+8kYfslu7hrg3+8xfRvCbUSNlhSZUR7d93wXktNCzI+q69Pz1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLQr1fDy4z927zfvgFDP4bujg98FO+Jrnfd2Lx0ltjE=;
	b=clgDl+zd9lUueWT6gRekvI4EiEexgOw5lhllA4+y7zSS7XQzj/5FWzVUGX1oUqu84oTB
	 OP847N2ZBMNgvtkGT+N+Paz4L9s8gPyMtkv5OYZEqyEoQoeUtXg3lTKjIXoEV0sl6Pr3a
	 z0hf51Af+cZowcRrPtFRNSHxXBtpa4fvp6OX5bTqy5VIUBSZwwTyhmVGWgk5xkhWbQqvV
	 5QJwbvC5htbZNGK22VRYxS8VXbH0EzwRKQSM7LO5Pn1DZc9jDaUIJUNWml3t2aj0rnHR9
	 dnFAVyexPY/qpS6tQo9TueowHL6sIRFKQYDZosD+09dpHvMGV09JaM3Rcnpis0CCBqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JTDr7jTJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B746E606A327;
	Wed, 16 Dec 2026 17:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JTDr7jTJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E405C1F01566;
	Wed, 16 Dec 2026 17:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441288;
	bh=pLQr1fDy4z927zfvgFDP4bujg98FO+Jrnfd2Lx0ltjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTDr7jTJffigU11U6BXZ9omtqALi+YTUvehkNO4zvdgHOwXIwskIxBF+dCjwPm+hK
	 xdYjDxiKpaBXoe/Aa7mhfXNO8xm837N1JTHp7tOJk6PaoRZTOicUBWmQd0iraD1O9b
	 ihgzFVBP+YMofZidG+DC/xQnA+z0MMnpsCqIFpWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 371/747] ipv6: udp: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:47:21 +0100
Message-ID: <20261216145316.026275510@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ruide Cao <caoruide123@gmail.com>

commit 3a2fdc77a6885bc602d4664b327e8f07aa7ff88a upstream.

udpv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6->flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. An unprivileged
UDP socket can therefore name a label it owns in sin6_flowinfo,
override it with another socket's exclusive label in the cmsg, and
transmit the exclusive label, while fl6_merge_options() still uses the
options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission. A cmsg
that keeps the same label, or a connected socket's default label
overridden by an owned label, behaves as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/9aaca54ab8555a48300d2847a02520694fd4bcbc.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/udp.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -1563,6 +1563,11 @@ do_udp_sendmsg:
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
 			if (IS_ERR(flowlabel))


