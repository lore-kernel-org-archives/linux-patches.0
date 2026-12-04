Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386462;
	b=CtS0WGCM/KYteXfQDcJ//907fqhkSg3h0gNrVfqfdJOrd2qWOoeMdtGhONSUY+YToM0b
	 NnU7O+hN+U/Wv7D54D21in2MA2U+Y4+x54dHxnCCrXTkxf+JPQuHCVPy+/ApsgPZXdx5C
	 f8cX4PGQoWP+mDPwosmaJ7cCe4I7thAlGsI/8VLXlLDVTKZp1sKcZO70/APgbnBNdxQZ2
	 htgdh+jo2vlv02e/AKI8cWstd1xeFhQ5yVbfn4K2183zk86fX47DIDZgFRYXscfgt4wZk
	 ItPfXsvsOXJbFCreyx069gLy4CoACZ7XxVn6qslvhc9yan+4nRdtwlsH4zQejeNRcRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pcdbagnUQEjJ69DVeoo8evmYTP3vivzwJTnmEhG8iOc=;
	b=v/bq9RzYAekRoPZxlq+6k+1xGwjn3R1LYCv+s+a8svNcsFZZ6qFjUve5kEH5HCqhjPnP
	 nQvnA70dOZWVDQ1kPOozOBbDKjd7PoN1rPUFFDl84ZGl3/MCizp3FBRaW5FxpEiVjMC5K
	 kI/HRkHOEWCIGE4v0Hq8UNpcAerMxIUySsJMRKvrKdl/5CWPxQctgDTk2jqbFSJKTXTYD
	 ij1amt/dfonN4ico98oPRqquovlG6MjF46jiKX0MP7PNkxId+XNgwFYczCXoV/BGkYgmf
	 HdhGDw1HSRPdJ7GKKghq1fDXSNJddkudM8paw5DtSBvQTxSYVNTJw/b+pt1GadAITzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BjhEm86P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3A3606A322;
	Fri,  4 Dec 2026 12:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BjhEm86P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E481F00933;
	Fri,  4 Dec 2026 12:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386462;
	bh=pcdbagnUQEjJ69DVeoo8evmYTP3vivzwJTnmEhG8iOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BjhEm86Pc5xk0DmVf4ycUf93oKfpiP7t4vIicjTOIlO4mq3RyP3Gc5CQda8sqGAjF
	 Jg8VJvxQtZTYevH5wLO/NTXbCQPihTcBTVLmVInK/hi7mCe143cbd3M+HFzVPmmPcq
	 um8lVGIyuPRcFlPaUlkrpENKM4+FOMBBhQDYOl/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0972/1167] bpf: Clear the data that bpf_msg_push_data() adds
Date: Fri,  4 Dec 2026 19:06:39 +0900
Message-ID: <20261204100727.509994141@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 401fce9f48b1d684b92dbc08389d7c20bd036280 ]

The helper puts a new page into the message as the allocator gave it.
Bytes that the program does not write can be read by it, and are sent
to the peer. Allocate zeroed memory.

Fixes: 6fff607e2f14 ("bpf: sk_msg program helper bpf_msg_push_data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-39-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 849fa24c63302..fd0e0303c0c98 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2851,7 +2851,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (unlikely(copy + len < copy))
 		return -EINVAL;
 
-	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP,
+	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP | __GFP_ZERO,
 			   get_order(copy + len));
 	if (unlikely(!page))
 		return -ENOMEM;
-- 
2.53.0



