Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444902;
	b=UQJ9uYkwQ9iwXtJsZVoeVQpQpXrtaXsNkZRBr9qnEqDPyRE20K1cMRG3C5du1CN5dn2t
	 vuCRscj4AHNf3zo/6IjLhgBFuEqVnguT9JfsSFEz2oMeJvllVCDrKcNftwYWA6aUBZYJ3
	 ZQ+UEF0ulriMAv9Bkcmvl8dMMnrB6KSjRr2jbeKRBZGfRB4t70FLGIYtz4lbWXEQidOGL
	 ufSBqMMDBZ/bc9ptQCl57MuU/D+UV7382TP9ejfnqccBy2Rm+RW8FEntTDGJJbJXXzSjE
	 mRIq92jPFR0wFI4smq+7aa7u04owbnbmhW1CTM2Dtf8TNEoEO2lQ0g+NAtP2Ixc2OFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ORLFdjEn6PNP6CpLvL4nkTAgglFk+2ud+fJ9QpwiUg=;
	b=X4F56628r939GRBl3SM3BxxPXMG9qjNWQhRYXYG9pz/0F6+syrRxJSBOMxl4X/vR0C+H
	 j5jzJud/EpqlL5nx1iZiIhdFI0TjNl5/Iv1O3ScEcWS72cjEPOqpCAi9h6wfsVtVb49oR
	 CHHAV69+uqTBtjn7cUAqHLPqKklABNnY4b+zWb2ILrAat0xfORULJi+dvqMv6B1T06zoF
	 CH8Q36mG0b6x3a5luyi9Lf3sNS4QSlOE+FdLQtvU/pVxXUKFS83LNvbsPsyVnZmNjmVBi
	 37oSCOavMk4MALKqrBOrpD/ZS2XLd4QxPnDvy+nuINB7U8tBwcn64cKz9yDUMdzA3wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YflWOcBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0382606A33C;
	Wed, 16 Dec 2026 18:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YflWOcBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA5B1F00936;
	Wed, 16 Dec 2026 18:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444901;
	bh=0ORLFdjEn6PNP6CpLvL4nkTAgglFk+2ud+fJ9QpwiUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YflWOcBa5RipQBDrIgxaA418EskcQ19AxxLm/0EO15WCNNZg2/ZEKWy3huQtyCB/k
	 09PpkoLUNMzGSs852YXpzAQaFHX/OkkBVzDN7dzWMa1TdLhg0A+Lu6HalHWC257fla
	 zXFFIRs/vpou3c5TCqMIo++Wkon9qX6GIMx4IlM0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 271/540] ipv6: udp: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:48:48 +0100
Message-ID: <20261216145253.683758851@linuxfoundation.org>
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
@@ -1571,6 +1571,11 @@ do_udp_sendmsg:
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


