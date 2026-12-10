Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916462;
	b=AgP50UTOTnhuGRhsrIGhOF2ORztVhTYDlEYYFQ8+tvgs7wlcA/4ZOCYDpMXNxA+lXNrR
	 HPSqKJenfwLFQ+QuEHM3PC8AsYlGIwSEZfgJW6E75Lht+U2VXenrs6yZ0zklZ9E/1avlM
	 IfrspQM4GGGaSwbTsZz7uUsIpj92yVFcJnxYpD3GwSHD1HlhRtju8SsltDYVemN9PA9Te
	 nKikJQkvI/8Vtcqt4ChR/wGbSjllyXdbT1B+lSPLnq95xKCs6V/6vYuSCAUdo8GnM6jii
	 eHYRTnOlzf45EBI3eoT1ACmzOGaWq8M+ZEw3lcNXGXKgF4511eDO8kpp+4m4Id3O5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ujE5q84SHP2O3IKtLcx2Xinf8Yh9W8/GVM7BqEAmMiU=;
	b=Iky+906bnwkU+UAX5Kc2lpKo33nk5Blt/pIzAYZO5Gn18OsLkCIl+CEobxg0bhGBvaU/
	 48Ox1K8WD9Mrm04WnjzbWwS2GDAYZfC/RYJXcHdspw53hhgQ/3rvporKPzwSXuxRPAHWw
	 lsrVL6P06EBYXxN7nYjMKDLss01dokz1tdhPHnnzdxQFIcE4W3gtcT3/H7ylEVbdPn9jF
	 6wxB4j7UmGq1akwc9hmLjWY733MK5VOf7t/xFMRHYCdKmJW98xkxytACI/7kskt5igcZw
	 m3WCiFMzM9AF5rkT4jtQsZoUA4BdRSD+ggTxmnv1/8XzyUeIGUuPlXQDaPxd5cHJLjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nT5BJtF0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B106C606A325;
	Thu, 10 Dec 2026 15:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nT5BJtF0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130AC1F0092B;
	Thu, 10 Dec 2026 15:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916462;
	bh=ujE5q84SHP2O3IKtLcx2Xinf8Yh9W8/GVM7BqEAmMiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nT5BJtF0zILkAh3aqfmeDQK8Wqg9mdiwBtb4ISMQDurDVWeSgKiAGKjmHRxi21oxp
	 IrBi8CWI4jaioxKXrEtRkA1MkL/HEd8vbvga1TsVafGv/dRjc1BTN1Z8jTScYGkUAQ
	 JUxL9Qv9A94Z+KvTpfkW1tYThAtZTSPQaAf6SnWg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 383/502] bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
Date: Thu, 10 Dec 2026 14:38:51 +0100
Message-ID: <20261210134033.321412309@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit c1b5decc73149f69db0b8d28ebcea204249e3b0b ]

bpf_redirect_neigh() takes the neighbour from the route, the skb gets
the device that the program has named. They are not always the same for
IPv4, and the queue of a neighbour is purged with its own device only.

When a L3 master was named take a neighbour of that device, as IPv6
does. Its driver drops the header and routes the packet, one entry does
for all.

Fixes: ba452c9e996d ("bpf: Fix bpf_redirect_neigh helper api to support supplying nexthop")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-43-alexei.starovoitov@gmail.com
[ sashal: Retained the existing route lookup using skb_dst(skb) and container_of() in place of skb_rtable(skb). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 354e91a5b5ba4..e40806b2c14bf 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2358,7 +2358,11 @@ static int bpf_out_neigh_v4(struct net *net, struct sk_buff *skb,
 	}
 
 	rcu_read_lock();
-	if (!nh) {
+	if (!nh && netif_is_l3_master(dev)) {
+		/* The route leads to another device, this one looks it up again */
+		skb_dst_drop(skb);
+		neigh = ip_neigh_gw4(dev, htonl(INADDR_ANY));
+	} else if (!nh) {
 		struct dst_entry *dst = skb_dst(skb);
 		struct rtable *rt = container_of(dst, struct rtable, dst);
 
-- 
2.53.0



