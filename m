Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384608;
	b=izsAzkucPp9276dSrvHeSKLG0wc0iCrm9wSUU41QgitF25CwOiJMvP6UriehhYyBP0Ge
	 PQoXXhrHCDJwIyw5cfkfNOKSoIl88LoyJNThQ2LYBwVhx/cJCxSbrlMs4KR6YLzbQXtT3
	 AUKEVFHbL7gW3aptNWXvIJFccRfh2gWFy+OFATKMNqAgUZ5Ms40OGhPvP7qQjYpQCpDhL
	 PO4h7pB4+cCsJqAbdhiM6Owc0tIBpMSNh5OjQXwdfH5BctGa7Te+eFdRhBdxKEHNGXXFG
	 5tXc42DWe3wUfYLJ7mbqWcAzzcwZeYqhlTWLmHUZV9nCjmBadLCPD6Wyv4Ri+sffxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jB5Ktk02jwx8fxnCkcwWJmDd/gF5C9d+nRNalLRW70I=;
	b=nAH5gJfZLh/P+7A2tLIOSKm3eiPH9+MbP4dMuQRpCaZr015SvGKfma2eI3hKuG8LGIWF
	 uamZ9DD3NFaA/WkSm3Ih1I7nXAcvuLGJV0VSQJAJRhZxgFc6zhfa9QoA+I77r9mp6Fd1A
	 GmeUoolgdpINSYxDuRAzMAtDV5qOcHRF8IsZJlunoY3M6M/wXUMRFLNfTTc7QIJg91I8l
	 TCJXSRozpj8GRH5qTBnaKMDu4AS4tGuIP/yg0MbG8uTm8JdL7s7+UCOEJ1ZNvqYuQvocK
	 NXnpCBQ4mr2Ssj+hyxRIJ6YfmAZXtl4cg8Q+0xTBqjCUZa1MGwfhJGGIoJ/Tv1pbedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjNb2SGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D472606A330;
	Fri,  4 Dec 2026 11:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjNb2SGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EDB71F000C2;
	Fri,  4 Dec 2026 11:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384607;
	bh=jB5Ktk02jwx8fxnCkcwWJmDd/gF5C9d+nRNalLRW70I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjNb2SGEocuwIlaAhXmv1NxE6qlkZFlvd+cmxZfTNjvtqJYacU26dBoVRD6WI16Xu
	 VZaCeX1cQz2yQdxHuc5M/fNI2jsoMW3qZ4xXasSr9JcaVz8JsAHrkWCjzjEG4JG1lz
	 ZmHi3yF0ctve1+nToTIoKsZK+E8q5QKqe0JcbsvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0221/1167] SUNRPC: preserve transport security policy when cloning clients
Date: Fri,  4 Dec 2026 18:54:08 +0900
Message-ID: <20261204100707.826376702@linuxfoundation.org>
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

[ Upstream commit 7783534ce5fee57adf1b9025745c9af2e1ce2ccd ]

RPC client cloning does not copy the parent's transport security
policy into the new client. Clones consequently lose their TLS
policy and certificate/key serials, even though the shared
transport remains protected.

When NFSv4 migration replaces a cloned client's TLS transport, the
missing security policy causes xs_setup_tcp_tls() to return -EACCES.

Copy the parent's cl_xprtsec into the clone arguments before
creating the new client.

Fixes: 500053191297 ("SUNRPC: Plumb an API for setting transport layer security")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/clnt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 4026bf55c32ff..e6b7ee48cad15 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -656,6 +656,7 @@ static struct rpc_clnt *__rpc_clone_client(struct rpc_create_args *args,
 	}
 	args->servername = xprt->servername;
 	args->nodename = clnt->cl_nodename;
+	args->xprtsec = clnt->cl_xprtsec;
 	if (!args->timeout)
 		args->timeout = clnt->cl_timeout;
 
-- 
2.53.0



