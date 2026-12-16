Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440432;
	b=5H86h3d6MerJ4lVYOMCX8s1T72kYq0N6xjXJ3rv9tGFo1QdvBIiRqiOmO7e8WMRRzwjO
	 R3Md3DdQriMhTFyioKSC3Pgj5KHnIzjPu85wMsHzM3bhC/oub3k0Q6qujt8NMmg2TqvYa
	 +zqRMb5dz6xCeKUQzU5uNUmF7VKrYh6Zr41U/3aDSffgBpoEKIXADP/s0DBDdCiPuCVvX
	 YNCq3E4PJ8iiKX3cVFSz3MwndSHcKF4Ok7AniphVSk4KNaY7VgDO3biICIfcdGPiQki/f
	 ij4dmZBcuA+9+81g1w4ybbMayts7TE9MY6o0yLlpwN0LBTC+A89IC6C31IlycRyFAMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8zmv8KTMhOCWjMlh4GUNHrx71wRdFIqulyv31OMTqSY=;
	b=x7CXEsE6LKUq+8l8Uo16ZydIvGZl8BtteDDGLk3G7DsDzQR1FxbHcdL5B5Ujit3n25mT
	 XbNlGTzSeEmf9tbDnXfF/F9YQRcPK1PS9ygFDBq797FRYwYbI6rc39TOLx996qqt9UECN
	 p5tHOcWA3eTNH7VmJ4kCJ9PdJUf0rZDuwrQsvKVfbl12IO3zbkCMDgiJiRa9UVQdg7GSh
	 GZ1wvDKgeQwlfRkZ8i8oosHTEn4/NZaCwlY9ZUubclUP0jDFfx2ZF734xMMXFnSC4M1xw
	 3D20zUne9j+cdwIJKFF1faPsH7ZhyVBToM5hdy0+cjKICJkx7jXKLOyxdeAy3g9Atrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pH248M0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E8F606A31D;
	Wed, 16 Dec 2026 17:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pH248M0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E571F00936;
	Wed, 16 Dec 2026 17:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440432;
	bh=8zmv8KTMhOCWjMlh4GUNHrx71wRdFIqulyv31OMTqSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pH248M0oEVb9b/N6csYKGB51IE/OyQtN0Me5LlYp3N4dCJj4YO2JOKaz9QEC662/+
	 zF3Dcxzez97rlRJZpH6V/g8PoZ7PHQVqbP5/is1xuFxBUIzp6bF4kisIabw/GGhtaU
	 szGKavR3u2ZO4EIhNWEE5ZQZr9QwpmHZmdp19Omw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 067/747] xfrm: ipcomp: account full fragment pages in truesize
Date: Wed, 16 Dec 2026 15:42:17 +0100
Message-ID: <20261216145307.476981134@linuxfoundation.org>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

[ Upstream commit 66a8ea84d849423c832910f3be3cabe1f2dd0d56 ]

ipcomp_post_acomp() allocates order-0 pages for decompressed skb
fragments, but on input charges truesize by the decompressed byte count.
When the output ends partway through a page, the unused tail of its final
page is not accounted to the receiving socket. Repeated IPComp packets
can therefore retain more memory than the socket receive-memory limits
charge.

Round the decompressed length up to page size when charging input skb
truesize, matching the pages attached to the skb. Leave output accounting
unchanged.

Fixes: 7d7e5a60c62e ("ipsec: ipcomp - Decompress into frags if necessary")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Link: https://bugtracker.nebusec.ai/f/13830
Assisted-by: LLM
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ sashal: Replaced total fragment length rounding in ipcomp_post_acomp() with a PAGE_SIZE charge per allocated page in ipcomp_decompress(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_ipcomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index f2e70e918f114..edeaf91a660cf 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -81,7 +81,7 @@ static int ipcomp_decompress(struct xfrm_state *x, struct sk_buff *skb)
 		skb_frag_fill_page_desc(frag, page, 0, len);
 		memcpy(skb_frag_address(frag), scratch, len);
 
-		skb->truesize += len;
+		skb->truesize += PAGE_SIZE;
 		skb->data_len += len;
 		skb->len += len;
 
-- 
2.53.0



