Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387721;
	b=g/yYhbS4w0ERpOEand93mNQdk1udTIF7cqe5fSgSqUTbLvqLvP2E4lg9MxcT93Ty8Jj0
	 YCbhWyB7/25zo9N92QFPRvHk/h11dSxlKy58CTT7DjGpJHxlvCR/JsM9vw6PY7p6MiIDQ
	 uN0mlRw1DjwihSBMjBeme1azQ+WJp9wiz7VmElrX+Rz+xK+ProMKi6bowwq38RVoWi2mG
	 fdOievhA5pt9OMPOqPlUl176eYFBOiLIFCypxVrjTv/3Pg5VCswVYyYR7IdQODqZokVFL
	 iR8tPRxcCJ6spnVK8qv4MTP6uhpP6yyI6ImYYwOrJJdRu+EFFJ+jVUe8241/+1MZ6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ILei9wEDpAP2Jk1/BX3UXshpBtqHjSyYnVd4C8ifz7U=;
	b=Z+nFWjkJk3CGyK2E5qRWe02P13b2rTMgso7U6TV2KE1jvPNxcL4LU2C/zbR4RGCZirRy
	 rr1OftxUaFBtaq1d0rf/cRbwxQyGCQ0xQx/RP0QbVPQepYCqLRm4MuzpUsXwPZJ+Vs+Wn
	 CGIrJg7I0QGXW3P4biY1iyfhozcNELyqA0kGqF3vW8QDbJk7UO4qiNzCXXa4iuf/hh4Tu
	 8WDF0rr0z7do9NSZGIboeWwMl3nR2p+rgx0kQcRw589m9yvaERW456KT9p70Vz6wj46lN
	 nT1dDUfP2nfeL55/Qn5KFWMvaiTx7RmntyGqvRszMlCRti7CLx/uCBag5bDGlG5KomQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v37vYHIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863F2606A332;
	Fri,  4 Dec 2026 12:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v37vYHIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99431F00934;
	Fri,  4 Dec 2026 12:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387721;
	bh=ILei9wEDpAP2Jk1/BX3UXshpBtqHjSyYnVd4C8ifz7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v37vYHIuyKSKsABpDvb0WDE3qwKGaoUOzDuX7/aQ+YuZ30K4vwriE6VRuCA19G3sG
	 GDvrdh3iI/d6ZjKZKEylSWabYOn6to9bbehFxKaLqcV9afWkbPWbeONpBfxBy1W2G5
	 /WIzYvi27PgFKSI24b7YqYHkA9dcmjg2ugMOMdIQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0322/1059] seg6: factor out End lookup nexthop processing to a dedicated function
Date: Fri,  4 Dec 2026 18:57:33 +0900
Message-ID: <20261204100652.609659205@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Andrea Mayer <andrea.mayer@uniroma2.it>

[ Upstream commit 525c65ff5696f7ccd8335edde1d9964420707910 ]

The End nexthop lookup/input operations are moved into a new helper
function named input_action_end_finish(). This avoids duplicating the
code needed to compute the nexthop in the different flavors of the End
behavior.

Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Reviewed-by: David Ahern <dsahern@kernel.org>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: f9cb4d296d81 ("seg6: fix HMAC validation when an extension header precedes the SRH")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/seg6_local.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index d138ae182d0c2..5b1418f7c062c 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -381,6 +381,14 @@ static void seg6_next_csid_advance_arg(struct in6_addr *addr,
 	memset(&addr->s6_addr[16 - fnc_octects], 0x00, fnc_octects);
 }
 
+static int input_action_end_finish(struct sk_buff *skb,
+				   struct seg6_local_lwt *slwt)
+{
+	seg6_lookup_nexthop(skb, NULL, 0);
+
+	return dst_input(skb);
+}
+
 static int input_action_end_core(struct sk_buff *skb,
 				 struct seg6_local_lwt *slwt)
 {
@@ -392,9 +400,7 @@ static int input_action_end_core(struct sk_buff *skb,
 
 	advance_nextseg(srh, &ipv6_hdr(skb)->daddr);
 
-	seg6_lookup_nexthop(skb, NULL, 0);
-
-	return dst_input(skb);
+	return input_action_end_finish(skb, slwt);
 
 drop:
 	kfree_skb(skb);
@@ -412,9 +418,7 @@ static int end_next_csid_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 	/* update DA */
 	seg6_next_csid_advance_arg(daddr, finfo);
 
-	seg6_lookup_nexthop(skb, NULL, 0);
-
-	return dst_input(skb);
+	return input_action_end_finish(skb, slwt);
 }
 
 static bool seg6_next_csid_enabled(__u32 fops)
-- 
2.53.0



