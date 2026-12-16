Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434824;
	b=muu32J/i6Q3aMATskIuj5RPSNAkRVHiE5gU5XqOheKEgcW7q8cEskKDztT/ytIuyYcm1
	 Rf0bO8W2Gv2JFue+7u0R4HGUg8xD2/3t5u/RUPumgCkNdm3QOrMOebkkXm47YgKFjePmO
	 /gMpbOZucEaxGe3Rb1CHNeKDILR5yFi+/jDIjDE9t7tT8N0mrG6k+NDPgpwofb+p+aHMe
	 8mAioebcKf6wVVUyw/Uu8drf++3yFc9ADnhcIQjZYMDbDuC7hQIqhil3lcGgq1ZxtLMeU
	 92kuOrTF2xf52+fjBwiYP8rxM6OluVFSJfhfwuIvb3MiN+FEgmzG16Cw2rlaSCq8e5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NIQZanbVFVraL6yZ2x2mFWpoMcwF2TG8de6CR/eFjuo=;
	b=AsaWSvKS3d+8V9JNPcWF295pvfuGr4IffuP99x0KglIPxxc9NbJdCbfAF24FeqHwKfql
	 EvpUXoIS2jwYjuWdpy11qsfBitMeNLqtZz99FgovZj/vdl4DfVE3/82G37g3xrKld/9pW
	 1HtlwZzQGKu8CjVCoIjIvfUaDiOt1nkQ6RmIRrpdW+gSEM6dwnZUV7sQwXQ/vHaIFwPM/
	 Fq7SpJev68WQwU7jyubWi6mmjBW7yytXdQ4OU86O8mOpEuScgItgyaRx74Ps76TFkKsvq
	 cxZflsO4Y0tpnb9xr9pUPmnS/Tq7jnIEK+SumXz9RgsFs1FHBScCw+/rm3NDfYgZD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lPvYvmcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C060606A31D;
	Wed, 16 Dec 2026 15:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lPvYvmcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E934E1F0156C;
	Wed, 16 Dec 2026 15:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434824;
	bh=NIQZanbVFVraL6yZ2x2mFWpoMcwF2TG8de6CR/eFjuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lPvYvmcEOxrGQ6YJAolDlyXRuZxrp6s9uS5SZyxc4fZrSTDl4F84fWcqZm8asQ8HX
	 Su1LEfoAlP4A2VU2PsBuIWCpzfTm5xRPbkp52nZWmPL4ZJCNGlhZ1s2/+ePAnk3b9T
	 xkXVFTP59iwJnWlsDtSauSDQzJWdKvjxXowgOfcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0481/1124] l2tp: revalidate IPv6 flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:43:42 +0100
Message-ID: <20261216145354.532295218@linuxfoundation.org>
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

From: Ruide Cao <caoruide123@gmail.com>

commit 83adde8bf05c2a20e149ea22cb24a385d9b107aa upstream.

l2tp_ip6_sendmsg() looks up the flowlabel named by
sockaddr_l2tpip6.l2tp_flowinfo before parsing ancillary data. An
IPV6_FLOWINFO cmsg can then replace fl6.flowlabel, but the ownership
lookup after ip6_datagram_send_ctl() is skipped when a flowlabel
reference is already held. A socket can therefore name a label it owns
in the sockaddr, override it with another socket's exclusive label in
the cmsg, and transmit the exclusive label, while fl6_merge_options()
still uses the options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission.

Fixes: a32e0eec7042 ("l2tp: introduce L2TPv3 IP encapsulation support for IPv6")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/01d770713a6fd42467f0d955a556149632bb9c4e.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/l2tp/l2tp_ip6.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/l2tp/l2tp_ip6.c
+++ b/net/l2tp/l2tp_ip6.c
@@ -600,6 +600,11 @@ static int l2tp_ip6_sendmsg(struct sock
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6.flowlabel & IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
 			if (IS_ERR(flowlabel))


