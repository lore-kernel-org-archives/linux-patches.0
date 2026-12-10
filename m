Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911351;
	b=NqEa69fG4LTsCFM+LF24F/aU62lQ1A9HBLcCAz9ZB+supMd5qNXwsSJpWo472j/7i+9p
	 oiscObrR1vQR62lQL6QIQvtl0/qwdmds6HKsxUb3oKyj+ejmesYAOE2BC8PFribYSvkyd
	 iRUgNtxMjswgbddqaSX2jU1SfjeawDp7RzJMVAm3aq3bLji0+GpvhMjIEbX0QKlWMBzo+
	 fZcw0yfOuKYoNCPootZpduHpye7ZD6dAJdMY3T6iv0Aep0aNzAy4bB//ZJv6Xe6w5MfNb
	 medNfarjLjmcqLko+Q5QfHebOR+V9LihE07vAzic8Ecg3jRxt7c8D231XZ0djejVnaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCF5pa45f+tq2VqNsEKnbVTgaLhP1DnalSD8sfHNkug=;
	b=QlewpP5r7xCK0zPISljaBBdpgQ9eqofuuxAg4IbxsZBGko4L7ZEJY0w6dbPq4bvJgMjA
	 liT9rZleVr9Rp6Zfzi26UN7zP7xhEApsJNCFaw6oz4n/5MmBKXE64hUbLi72aT+tinORh
	 npAvneFpgmvzly+//rhTIeUgLT4nLUcvncYGVlr8i5tUoutaq4R3EBYexFJ1+gXpE/LLH
	 9mI5ITQuKoKHvouBSlu3EeOWr5+dv06m/98noiMxbmfWiEQtawkRqnf+5j34JP5DkUvUV
	 czKr3cntDvw1JN2RKBU4LuO/5qG16QJRrtzXjmeNnwxjql7PdzKlhzAe2iTaDHIYGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LLq6ygyg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4523B606A31A;
	Thu, 10 Dec 2026 14:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LLq6ygyg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573D11F0092B;
	Thu, 10 Dec 2026 14:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911350;
	bh=YCF5pa45f+tq2VqNsEKnbVTgaLhP1DnalSD8sfHNkug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LLq6ygygDn56LTyv+rpDh4s/aPHNOTe1CAE4BwNAOMYKK+KuT+3JbXuI6Bd/EUlpj
	 LK5yNkyPus3txGr/W5/kepGm4lCP0aDWIx63BN8YeiOV4K7k6bbmHcngJVttuyWcIK
	 LNjZtY0Y1VV36w5/tYYplM7LIyJd639Me/qez4yE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 7.3 435/509] xfrm: ipcomp: account full fragment pages in truesize
Date: Thu, 10 Dec 2026 14:39:42 +0100
Message-ID: <20261210134034.889532022@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhiling Zou <zhilinz@nebusec.ai>

commit 66a8ea84d849423c832910f3be3cabe1f2dd0d56 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_ipcomp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -67,7 +67,7 @@ static int ipcomp_post_acomp(struct sk_b
 
 	/* Only update truesize on input. */
 	if (!hlen)
-		skb->truesize += dlen;
+		skb->truesize += PAGE_ALIGN(dlen);
 	skb->data_len = dlen;
 	skb->len += dlen;
 


