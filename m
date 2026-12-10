Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914981;
	b=3YKawCRYWZe4gMYlTF58+JVORXLq/QzsfyywPXU6GkkxzOeoQfKK7yY43VfEOMO9CkNY
	 4Lq3h1i8yW/Vc+m1xetPsDg00ufodGM2krDs1R5VUXx+qqh49GoAhwUQrvq0KRYZYL3sH
	 QTs1toimGgVBdsw/iBu5+t34FByaveNF4FB7uojLMTug8VLm1WyFI08cdmlABE0+2yJMV
	 cw5GTLC+qWJ8I8IjbdHJZskZ6gofTGDAF9f72OkBNNp6hXA1Hig63u/lqm4g1GBUJCPBV
	 2oyM2UKEWSDtswt8LH3bgP0eDJKWIqB2tvve/D2t4bLJc3np+uLPxA/5FLgd1fRVTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3Ik/17V+plkmEeiuMr8MFXXiiJnTsymRs8ADv0HUZ7s=;
	b=WKEqqAmpcFfKc8hgSEvVkLtXuPmwYFi/tc7+g3o4jyK7rgcRx5Y7XbPRAj5LeNFOyY5V
	 W205wOXuC7Xdunrps60bADHhKuVwbF2kS41pcI6HJdS/IaH0Z4QDnsXVHm3ZjILTDPJEK
	 Wohj25/En221F7/UNnyCVGHrEIPfmnuNGm5pPMTrZkg/75AtFOxLoP/wb0z6GVKimglT1
	 hA4n1RBITItok3Stfd+iNBrQMuVDlk0WFwBt5M2ZhGiq6Qk6LJk6ZsN/byNRHd6WoxBjb
	 POY686Liv2Po0SnQeOHKrw7+cP0CWnYewGBfH9dVw2uq72YnDj8bxGq2ebUgIxsQipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LRaLBEYE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6D0606A31A;
	Thu, 10 Dec 2026 15:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LRaLBEYE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA061F0092B;
	Thu, 10 Dec 2026 15:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914981;
	bh=3Ik/17V+plkmEeiuMr8MFXXiiJnTsymRs8ADv0HUZ7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LRaLBEYEYkKkW69MscjJnHX2BRQ2WlG6uxJrM4Db+jgRt4SE2za6cLdk1t2WL/f+l
	 i4mGl8z34RkfFMTxHa6tTtZ8NQVAk6hY5XjydSX5dc+1IUMI7GS+DKJU9rfd79lFB+
	 EqeTguX2T5bYITA2IpBp6aqqDbcmwil26DYr0z0U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 460/592] bpf: Require CAP_PERFMON for the dump of all storages of sockets
Date: Thu, 10 Dec 2026 14:38:51 +0100
Message-ID: <20261210134043.930118352@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit f9e4fda5eb350f4a310eb266cad83d55c14b3e1c ]

inet_diag dumps values of all sk_storage maps when the request names no
map. It takes CAP_BPF and no fd. These are data of other programs, and
tracing programs keep addresses and memory of the kernel there.

Ask for CAP_PERFMON. "ss --bpf-maps" needs it then. A request with fds of
maps works as before.

Fixes: 2c78ee898d8f ("bpf: Implement CAP_BPF")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-34-alexei.starovoitov@gmail.com
[ sashal: Retained the existing kzalloc(struct_size(...), GFP_KERNEL) allocation in place of upstream’s kzalloc_flex(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/bpf_sk_storage.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index aa6022ed1ed0d..2d815b68bb78e 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -507,6 +507,10 @@ bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs)
 		nr_maps++;
 	}
 
+	/* It's a dump of all maps, see bpf_sk_storage_diag_put() */
+	if (!nr_maps && !perfmon_capable())
+		return ERR_PTR(-EPERM);
+
 	diag = kzalloc(struct_size(diag, maps, nr_maps), GFP_KERNEL);
 	if (!diag)
 		return ERR_PTR(-ENOMEM);
-- 
2.53.0



