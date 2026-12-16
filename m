Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441297;
	b=1Ptw4VEdA3nKHwy98YRHqo4drWi7FwwD6VbsgxmQ0sxuVq00Uaow5bu9yumnsyYKBO8r
	 9lHi08wk8bbiV7APxJUlqKdQpkq+535A7QPxejrv4cQjDs0gy71OJeJ5GhjnanxGZMOrV
	 80zWOkPylBf85id9vpKh4onpQpfOqTJERiSeNkXpL1RHlxhcoMoRgm+jLLXMr1i+5zaPe
	 eEyLAgRtRkrTe5zPDqkGFbuqfuzYCLYUza9SKMrIHOgU3cz5f2cwNOz/djB4Lq3irT3Zd
	 APyWkqWB3P7N3ywt04si2uiLJvlaBfoNHxnqzDgjTAzhC55m0zu/4lS7vdkaelsVxGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdnecpKB7mMNobpkcb95+pe9FZwF7bGCKuzbBMnN2RQ=;
	b=4dqjBHC75pHuaa7hPKTD0MzIeXBBoS70DE7d+4DkutOkyUKxOX3E+a11cMe6iw85wWuW
	 rESQt9pf0MQi6i/q9t2yHEgB9oxE91Q4PqA+oBE2ap9WghZtRHYd1XM0WKu76W4Fb7kKX
	 XAMxfl9Hd6/aSzaNLzv7GldYjQqgGsxehsJ3NExoTOVgUhYTq0XETpyU4CH791sqEv0vX
	 JqgLEIx33PXnZRta4XuBJBZ5vO3wPhhDBllrHgsQ3VCq1sPbNF+cQJrGNXjZYs9pFDg72
	 6605dOXVg2dQKKK49aGYat4D78pHaqmyEtKH5ARM1f+BlKJ61YoUKPLTrvqq1318bZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FtfAX0hU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F347D606A321;
	Wed, 16 Dec 2026 17:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FtfAX0hU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518D81F01562;
	Wed, 16 Dec 2026 17:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441296;
	bh=AdnecpKB7mMNobpkcb95+pe9FZwF7bGCKuzbBMnN2RQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FtfAX0hUGlBJO3PE7F4Cm8fgj0Z6BLWjmyZ9TspUjaFOft1WSBZ3GWxT6zxv93P+H
	 0uqAN4bcXIG22qRU+ey01X+qe4Mp90NuhxlW6pN4hxl0Zjvyk2gvcMFjv9usOKjoaZ
	 uyAY8z5HI29nDLTCAvob9jLDh8ryu+vaWYbziwSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 373/747] ipv6: raw: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:47:23 +0100
Message-ID: <20261216145316.076704941@linuxfoundation.org>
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


