Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444910;
	b=1vfVPaHgfNtvX7hOG041iwB3b7P7qsdEpQquUGyJaJyFCIy9auQ7kJWjB0upMAXXGopP
	 hbycMsCVxLrwgDFGUOE4ZVB71hcZ2wM8epQWe5o+lPV4OO3XGK56svJh8jwUG2MIfQOLO
	 UlF+Sfww9xRgUj/zTnSqkRP3lxi4dea1ZINkYNbhBy2Kifl0DiQneZjXrRS8YE0hjT3F1
	 NJpPzQZHjVDmqfmYGMqk86T26wtR5n/zrIlk+Wh8If7wgYwhtq3HySwmQ4RLCzEMCh8fO
	 grVsD0z9s0apUg8BhDy5gxOOi5jBo78WZe+Zxqu93WxKrXzcSIftsLtm6JzybFnYBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQjPmWKVou730L67ZYjw3c87uLtyhEqggirU4HjuMu0=;
	b=ApFfc0pgygKpGSnXLmLyP4cMLX/ufyjvA4rXbrhA08VKkHOsK1hPMYLI6ND+iHtuhwl4
	 aLdLHdnMMHzE4dTn+VyTrnfkInjQSRGMvy0YUwL9icayKzr/TCGZ0I0GGDNKLcLPJK4Yg
	 qbLAEXOSTE4B3hrbbytK5NNqSb/0xldSLiUCuCZrjLFskNruh99neJYb/DOaDkBI0jJ5Y
	 oMV/EUuBeJyiwUZfeccyRAnzNX4VHWvGxkBl+ipG3NTty2kAYebe7pWoPcD26rpIVaS4L
	 StuJvrU1kQqyFxrSt7AN4B767nahpaVWcB/zft3FUgmMegE71SMuEzCmjaFyOwLnpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MAPk7AT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6EF606A32D;
	Wed, 16 Dec 2026 18:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MAPk7AT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D331F01562;
	Wed, 16 Dec 2026 18:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444910;
	bh=gQjPmWKVou730L67ZYjw3c87uLtyhEqggirU4HjuMu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MAPk7AT3FcKIUSIf85vA5ZPXGgdzLaKfXMshGUSyDniTXqBF3v57CKCEky8yLgjDi
	 coeicbMIxWkqJwdgKm3jyGoM5fodYLORBU5AyZeFq5fUMiuky5SSa/Y9z2xwvGT4Vh
	 MsrPphTS4s9zx+0ec5cC2uhSCXPhsDrDwY3fZxiw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 274/540] l2tp: revalidate IPv6 flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:48:51 +0100
Message-ID: <20261216145253.759903646@linuxfoundation.org>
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
@@ -573,6 +573,11 @@ static int l2tp_ip6_sendmsg(struct sock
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


