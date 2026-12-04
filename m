Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385525;
	b=xMYz3GeMtDeitzNQZUHtVY8kJ187UI5uWpC+GZ1qIFjoHzog8WREHviIs9ZYECg+q8wg
	 RMrF3z3GSjQ5YwnPUS4BbMsBUDNdbmkxnC3RgKK1U8xnomIxUxt06WP8VWiAsAZgeJcPD
	 pF5MOW5gLycL9JudVYAKVrlerE1jdvsBqQCp6+bra9OAS6C1C4DwthGiz8iSD56soZthu
	 dux8f3Mvzqui1s9iof46Ex6jQzh4PU/aVepv8KWa3TxCbVnYTPl2PA4i7rt1J/5n/L03o
	 pYu6917pCmFgV/p/f6aiXnCW5FFOKFOdE+2gPA0ENJVHoTVanobeo3EHvtlClItwf2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yf3OiyhOw/doCA5aNqqn3vfZ4Hbml5DHhjvKgNXxuB0=;
	b=m+mKM0jmUQdF6slxwN6bEMzLktrXnYOVgK/UySAx0IQo9mSntHELiiMboKZZJz9XlGnl
	 heEBu+9jDVw3E0zHNw1018Howt3qBN6iueLG5cs3R9kV9sh/vu+h/hW0pCao6/PK+qGpK
	 BFNtqD9IXsspAQtY7/qfEgo/oslO9D6Lgy+30wX3NQw+/1sOESxKlLuW+8E/dOjKhNRuA
	 Ubk3qAVywKDmvZWyzvLXb3oRGqb7/oUsPS9FGsyJEJ3XoKesipNMhCWxG7Ge9RXraDyxF
	 4MS9jwaAWrYIV5RqNkp+sUfosRXfA9j1FSmiZoKrPPhqW1pbe2MbNumWAYmBXncyvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbNjAoJc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B0606A322;
	Fri,  4 Dec 2026 11:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbNjAoJc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4B61F00937;
	Fri,  4 Dec 2026 11:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385525;
	bh=yf3OiyhOw/doCA5aNqqn3vfZ4Hbml5DHhjvKgNXxuB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbNjAoJc+rSe/+Dbhkmd7DM2FDBFAe0Lun2bMJNkSeNq61iqnWnC/9zKyjIp1RJuD
	 OJ1wp+Z1EpTTqLQXGEPvapWZO3JEm2GILfcmAXW2W5M0Xj7wXQDZMWQ8QYxyV/my46
	 yZ8FbH2AarSozgD0ZEMzx7c85JseNL2lCNXbEUQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>
Subject: [PATCH 6.6 0547/1167] SUNRPC: Fix TCP-with-TLS transport class identification
Date: Fri,  4 Dec 2026 18:59:34 +0900
Message-ID: <20261204100716.304300069@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

commit 0502c7e7f171a8c9c892bdef89e6aa6f44d7b2a3 upstream.

xs_setup_tcp_tls() assigns the ordinary TCP transport class to
a TCP-with-TLS transport. When rpc_clnt_add_xprt() is called
with an unspecified transport type, it inherits the class
identifier and can create an unencrypted TCP transport.

Looks like a copy-paste error from the commit 3 years ago.

NFSv4 trunk discovery uses an unspecified transport type when
adding server-advertised addresses. If the additional transport
passes server-identity validation, it can be admitted to the
client's transport switch.

An isolated loopback test reproduced plaintext application RPC
transmission for TLS- and mTLS-configured clients, including
an unpinned TLS-client RPC that selected the added transport.

Assign the TCP-with-TLS class instead. With the fix, the
plaintext-only test peer receives TLS negotiation probes but
no application payloads.

Fixes: 75eb6af7acdf ("SUNRPC: Add a TCP-with-TLS RPC transport class")
Cc: stable@vger.kernel.org
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sunrpc/xprtsock.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -3527,7 +3527,7 @@ static struct rpc_xprt *xs_setup_tcp_tls
 	transport = container_of(xprt, struct sock_xprt, xprt);
 
 	xprt->prot = IPPROTO_TCP;
-	xprt->xprt_class = &xs_tcp_transport;
+	xprt->xprt_class = &xs_tcp_tls_transport;
 	xprt->max_payload = RPC_MAX_FRAGMENT_SIZE;
 
 	xprt->bind_timeout = XS_BIND_TO;


