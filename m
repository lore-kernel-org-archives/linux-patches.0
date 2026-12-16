Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434807;
	b=Z61WGx816waNHfNK0AOL4dWelMHk/+jn5qpMOf7aSAhu6AhzAJXbPjO58iQLkPr4VGdm
	 Ycdt/ZTcNgL80GVFBMWTBH5Ta3uZFqX74JOVqXB7xzMqnHgNfxdkdL/AgOPZX/Yui6vSQ
	 sCy5dmKpgES7VdLA0h7ar0QnVEak4BUuPILisqSFDw5bNWDRaxRDtIMIHewmH13wlATca
	 J0I5Hu/T78pxYMh652JlQbJWmtIF6xcTR6CrK9gJtZn9QGZLw4NyCZDfEGTcw/2Lp4ALY
	 TQKDwwO8Zvbnand0AekbcS9l9viLINS1QXxPG2TEvcDrZOfSqCstQmvd2OY/JiQmtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZ3CWD5zqxBTCLRS1dZ+jJzKoEVC+dNWloDY4yuNt4Q=;
	b=iZhQs9K6rnD4LwiiU4V9PxWK81XDNlFGYw7X1zkfU9PK0ujOQmTsAPRLS3co1fYOXuvX
	 YR+SqvYMPVto/kk55NGPLXEr7UtZ2VzURSEBFK158YKAzIK0K/xIb1fDKbtpdPy2b11kN
	 4CSTxB0Nppve18DSMNKh9ufamV3WqITu2FqZBd8MiBmgiB7mFo7VkWN83ZbHOwPbNB0TU
	 6QvYljopM6DNljteaZvGQeTyqg+2YKEVGLMei/iiYTjgj5BJVo+BVAykDPEfD7YoWiOwu
	 4vwS3rg4ig6kmGuJfeC7mdDwkceSOTzcx/exBKZmJA9nWcsZc6OjrILoUXZtBw1r9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pw7dlb7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B5606A31D;
	Wed, 16 Dec 2026 15:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pw7dlb7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D021F00936;
	Wed, 16 Dec 2026 15:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434807;
	bh=lZ3CWD5zqxBTCLRS1dZ+jJzKoEVC+dNWloDY4yuNt4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pw7dlb7XXj/jS+SrpJK4r8iq6zxD9gEsHm1WebvSkKCME+wcpLdFcPhdd8mWFQSWo
	 Ymrx3IeJXUBv9AtAaigkcS4bAM7kaMQ+eUUId9ylvZWtl3ICnWcdBuee635vobiYzV
	 zGfAGgXkBnW3vh5aHAoMzdQkGHE3tZcropMp2Ppc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0476/1124] ipv6: raw: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:43:37 +0100
Message-ID: <20261216145354.397548742@linuxfoundation.org>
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
@@ -849,6 +849,11 @@ static int rawv6_sendmsg(struct sock *sk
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


