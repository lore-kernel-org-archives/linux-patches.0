Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438382;
	b=kVs2yY/QQZ3ArtYmYhR7mfOeCo9trrbwYxQuIp4+H8bxmVLEyQbBU6v8UMQt5BfgHC7E
	 PN7FkzflOOg07kqyiqtiup/ecObbj5DMe15R/P4epudCL+RPeY6UFerCJxPnwsJUTTBFo
	 SjZEMgx3uUUYDg4+9s/Mtib+AY3v3NCzkOOQCisGfvH3IFzemhbu9rYlxpej9tryK8Rj0
	 O/qZJgBbcULLN1aW6D8PXs+jRgXuNjAflMgptMGZKL1BfGly9aCQVe8s+VIU7VqSM+2pw
	 vwLsIMW9WvBpzVjSEJmWK+rIrFHk1Ik4LmmqtLII92M3YY9N4IdBtwPArPr3XtrZOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnGbUgPxfhm4j/8dkDLjD5D7TVbR+aZXqH1wksGCez8=;
	b=nhK6cVXPShOgOs4um8h1Hpwcx74iZIx30Z0Tu/wWm+i8xJy85uZzz/jc0CxzBIAlUg9v
	 MkjpK+YzN91MXsgREK9dU1wWqWI0zdXI5SOOr9ObtQpMSA+NrjL7jkKFTyLnvanF2Mb7k
	 RLxgEnJPWO3JHvJxkhR5TQDFCZw756hNQ4mGF/9HuOV76xxSU7Gm5tWBtJwbB/EMi6cnP
	 clAfbvEif/mkHX6vs5Ks9AXSFz+BeQKO3py2RGRPkL0mT9uM1hnLjSY9VGMVf+UpYGxgZ
	 FgotavT61FyWF+GN14zD4/34mPYyQA7/EstAzi0TikaGz6eDjNNtUWLbagValjXw+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jPVZpugh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DDF606A31D;
	Wed, 16 Dec 2026 16:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jPVZpugh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F50B1F00936;
	Wed, 16 Dec 2026 16:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438382;
	bh=gnGbUgPxfhm4j/8dkDLjD5D7TVbR+aZXqH1wksGCez8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jPVZpughZJYV722YGLdARHE467tg+SbSgX0unT0cNVY2yjWQnqfWlYfTbfttBDgXZ
	 IbnX9AQir4vPJAexo1I9Y29QZTk5wuD0dDs0ZZLA0BPysHS6/8eTaQ2aZBlVOI5acf
	 0DHpxdhPhF74SWyqIFNox1MXka+xgxaHtdetu1k8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 324/986] net: make room for the tunnel header in skb_segment_list()
Date: Wed, 16 Dec 2026 15:43:03 +0100
Message-ID: <20261216145337.087236062@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit abccf171fa8e97954e74934bde811d76a5410cbd ]

skb_segment_list() pushes each frag_list member back to the outer MAC
header and copies the tunnel headers in front of it, but never checks
that the member has the headroom. A fraglist GRO packet forwarded into
a tunnel and segmented in software then hits skb_under_panic() on IPIP,
and on VXLAN the copy writes before the member's head (KASAN:
slab-out-of-bounds write in skb_segment_list()).

Call skb_cow_head() on each member before pushing it.

Fixes: 3a1296a38d0c ("net: Support GRO/GSO fraglist chaining.")
Tested-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/c976a72586cda383b3e42486ee3d0176033b973c.1794151759.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index b738d3e4a9140..9dc80646633fc 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4713,6 +4713,10 @@ struct sk_buff *skb_segment_list(struct sk_buff *skb,
 			}
 		}
 
+		if (!err)
+			err = skb_cow_head(nskb, offset + tnl_hlen -
+					   skb_network_offset(nskb));
+
 		if (!tail)
 			skb->next = nskb;
 		else
-- 
2.53.0



