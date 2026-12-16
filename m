Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444907;
	b=BCyMn5e1Gf27J1bIxwLWNd11NWbB3ZDD43pDBBoR3Qp20qIsp3IaNrDul8gSJM02wUJ6
	 uO1ybLkxD2Y8wfg7kICDx5IfbvE4DSMnf/ICweKj5uAUhClGbL3gY97k5vcM6yjZyJ8z5
	 StenM0apaxcj1OFQ04QauUY0RjG9AUVOGC7tLLCfcBT7bSV2mpD210L/Rka5ObggPNfXG
	 Qmt5cZalAGbitQ7LbSBxHfpPl5KPrDnSjAYX4CDozAUIg19bx4ErPyNt3flsWIw0mEAp0
	 Kd8huilXNKZLHodxTZg0KLgfAFnXLxp1iK/R75XeBWYi9V1qi8dVZq0Lx5ML48TjeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sGC1UR0UccqkzxmR2prAi0spkpfHQNBc2P0Whxr4R6A=;
	b=qSbSTi61+2XeLg+JTfDSGO3rP6uN48iCvTn/5O6ngApBCF3Dy1lfQ9FW1l2Vlk5DyzzS
	 I1Fs5Fdj/i1lOajhvoVnHXPykWPg991QuI9FIfC+sV0i1jT88Z16a/RsQsJGw0+hLLqNq
	 VkcaJfjERdNQPj/54Vc/5wSWQIszJlJyjZKAHP5V7eXylt2jwEl8UQciiwO2vfF4aQclG
	 mo4wvSWf974vVSRZHjPX+QJjWOes14Ux4FlZQlAi29vFbmhltY/TKz6rVqc110YAMfRfl
	 3cvNKni49Lym4qZlkYaRJq8xFZ/cZso+BQNG5tuqFVOOLY5CRaaCsU9/QooG+pTcqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CO6jAkN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8FE606A322;
	Wed, 16 Dec 2026 18:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CO6jAkN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022F21F00936;
	Wed, 16 Dec 2026 18:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444907;
	bh=sGC1UR0UccqkzxmR2prAi0spkpfHQNBc2P0Whxr4R6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CO6jAkN03XmaIJea/EaUzrpjc3a4qXDIeoxWeFIA5axfaLf/92ddr4iXd8hCES6Cs
	 g6GFW8vlmf+c0RM7kutKx2/QoXtcpByIBvBVWDtHqw/sCXbf4jWQRRAIiO4oEOVgMu
	 3Hbeb9PjUViZ8WL8Hy8brRwvC398lZrTDEmAO/3U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 273/540] ipv6: raw: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:48:50 +0100
Message-ID: <20261216145253.734701635@linuxfoundation.org>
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

From: Ruide Cao <caoruide123@gmail.com>

commit 0240cf9464ce6afaa5dcf661e17c113bd05b4860 upstream.

rawv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6.flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. A raw socket can
therefore name a label it owns in sin6_flowinfo, override it with
another socket's exclusive label in the cmsg, and transmit the
exclusive label, while fl6_merge_options() still uses the options of
the stale label. Creating the raw socket requires CAP_NET_RAW, which an
unprivileged user can obtain in its own user and network namespace.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/c91c0e8850d0befbd088e68165e52c83b39eb715.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/raw.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -846,6 +846,11 @@ static int rawv6_sendmsg(struct sock *sk
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6.flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
 			if (IS_ERR(flowlabel))


