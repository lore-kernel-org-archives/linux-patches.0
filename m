Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380504;
	b=EcQQKDV63oSeUIRE4+4DO/TMMnfbgnZdgGYuq82FTkklsUWvWFPa68IY1UDgGF/m8yJ2
	 yKF3yKJ9SxlnPtw0hOuG179tWn3NOmypsVyVwBsTACH0toT2pNSr7vjZ2UVqD6mMFv9N3
	 /3w9wJ1ZF8WZqksFkOBRbzEFTgTS6bgsyV4sl15tVPOELlAR+tpzPJI85XXExC5PPqbTK
	 apZbYh47pW6t4AzWj9fCEDbbYyRu00tLrfEWAijz3hZo5SE2eS953djf6b2MdeRMT/u4U
	 QhIX8TvE0Z2YVMGETNYAPoxsrVVYrWSU5vUBvTzVms8zBbmOokYvjJGF8V0DUmneEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o9RJIFqOsSuEIeAEOpUbVzgBOzA6V+Oi4REPfV0C/Mc=;
	b=174yGr9Q82M9Yzh3QnFQ8FDbM0MPKK+JnLwmhF1cwY1OKHIdLu31ZqHTkzsAH3heSgTO
	 FXASCEce/7Z3k33DZfcguwOwNmhRUCEz6KUoEUCmDsyjKrRzE5KANy8XETYE0FTTgNMZf
	 HOXbr2MATLqToEB631xF6aafRbk71zqYCs3G+IacJfZ+kkTe5tWOxKehpX4RF3ZS9lcXZ
	 S3nO8hgJ6lvMy/tmn+lYDmS0H4qSJ6XUTC6l6kFnOJhIDdHCKtmLbLCkVq7KJU6cwEs+f
	 vHvsa+aOs4esOm8pCiNHtikkosyerHSEkcRnwMDvcdtKH36d1WsQpNIb7JDp2CGBdqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YfqkJdot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C01D606A681;
	Fri,  4 Dec 2026 10:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YfqkJdot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510751F000C2;
	Fri,  4 Dec 2026 10:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380503;
	bh=o9RJIFqOsSuEIeAEOpUbVzgBOzA6V+Oi4REPfV0C/Mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfqkJdotPhtdx2aLWSElBQoHb47/JU5rqwHvt+C7ny0x3AOAT8KNr6feN+ZvNNXN3
	 shnKkT6ynPf2UyYnp9u8Gm9uDpr3N8AUVKpCaFTCBmxCCeHsPrpH+RCfsbSOp8Ibpo
	 52S5HW4i3N6r7Vhgg1USBNtNK6/eHsbsfXD1rJHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 301/742] bpf: Keep the MAC header in bpf_skb_change_tail()
Date: Fri,  4 Dec 2026 19:02:45 +0900
Message-ID: <20261204100643.032311188@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 28ffeb9cb9722f39854f11e5f0511a4a8c12d9fb ]

The least length of the skb is the offset of the transport header when
it's set, also when that is below the offset of the network header.
Callers of tc programs count on a skb that is not shorter than mac_len.

Take the bigger one of the two offsets.

Fixes: 5293efe62df8 ("bpf: add bpf_skb_change_tail helper")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-44-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 735031c4f7d53..2b134830a6d29 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4055,7 +4055,7 @@ static u32 __bpf_skb_min_len(const struct sk_buff *skb)
 	if (skb_transport_header_was_set(skb)) {
 		offset = skb_transport_offset(skb);
 		if (offset > 0)
-			min_len = offset;
+			min_len = max_t(u32, min_len, offset);
 	}
 	return min_len;
 }
-- 
2.53.0



