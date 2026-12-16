Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438840;
	b=2bxM2IxlpOXiAtzTi0lIynhiKq1xyyKVf84W9rYiB3U24eBqd1HYXZN9HuLxTJjKuayL
	 Nq/6hDpTZYkMOvOlCOzUX29LaHlFEbj0NlIO/w5rfoW7yi8zj7kh+UgmKKuxqodAIILYg
	 avKN3YFWj9doOk2dFYwN9Dfx4oRcC3vA8DnjkZYvViYMsWtfcI/eOiqBN/yLeksot5mHD
	 1aFy+TlyV6py5KSljv7ziwkrKRoSvNW0OXYq8RYfm2x8GrMaTWbhBh1SLwU4JYw8GBzc5
	 ejEqRlGnUYKTbKdxwIPZAyq33jpJJpx8GrrDNlWXA7AI0TbxPi7JnHmnab8XqZgb0tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TTalGyba3b4d/7SiryWpt7FKq5+aovKwhWqjwGR9m3o=;
	b=HULDHq5KVuvhUzbt+U8K0c4xzfm5Cq5Qes1onTx5xU1w2+K4DHOlmEomo7nRuDcfkArI
	 qQJwbI1ZiID+oKxxPKtmhMQYpD1Q1rV1OAkoQsX1+6SRBRyLWPisNrW1+Nt7KUBmlhSyN
	 lKAci2Xq8uXqSP2IZuQLAOvFL4xRI7zhIkyMy+P+krMV5Swazdqa5AaARj7fhO7khOQ4T
	 1BxfPpoPm555saAcmEAQDN92bjkSPfnUNyIpQCN+ToqCShbk34qkx8UazMHJWRo+mJdqv
	 Txwwt99TYj9HM2aNPNsK2Dxx3hBLXoH0nJmhfTwsUNDuwimAJNf/YRcQWXR/OZWitgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IR9cHpB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFC1606A31D;
	Wed, 16 Dec 2026 16:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IR9cHpB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D521F01568;
	Wed, 16 Dec 2026 16:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438840;
	bh=TTalGyba3b4d/7SiryWpt7FKq5+aovKwhWqjwGR9m3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IR9cHpB+sxDlpxUYmshbsrye4u/IOsjiHCKAOFBjS8EW+feROlrBig+hq34F5YQa8
	 k4SfMH0Jp9vX+h8pGxhfb49saAw9da6d3nhPYQpQSpCs0WNHaDXkKvAxhMxZJyyX0x
	 aGSAhlN2Xb8Xp473XUGiwsR6L1HXojlFDaXqgdWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalesh Singh <kaleshsingh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	SJ Park <sj@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	android-mm@google.com,
	"Gustavo A. R. Silva" <gustavo@embeddedor.com>
Subject: [PATCH 6.18 487/986] mm: swap: make swap_header badpages a flexible array
Date: Wed, 16 Dec 2026 15:45:46 +0100
Message-ID: <20261216145340.707837990@linuxfoundation.org>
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

From: Kalesh Singh <kaleshsingh@google.com>

commit ef6d4a0d79c2841c397f4b60c8a49916a3356044 upstream.

The swap header declares its list of bad pages as a one-element array,
even though the list can fill the rest of the header page.  Since the
kernel is built with -fstrict-flex-arrays=3, the compiler takes that size
literally, so with UBSAN bounds checking, swapon() of a swap area with two
or more bad pages reports an out-of-bounds access:

  UBSAN: array-index-out-of-bounds in mm/swapfile.c:3674:26
  index 1 is out of range for type '__u32[1]' (aka 'unsigned int[1]')

Kernels that trap on UBSAN reports and panic on oops, such as Android GKI
kernels, crash instead.

Declare the list as a flexible array. The layout of the swap header
does not change.

Link: https://patch.msgid.link/20261120061750.2973004-1-kaleshsingh@google.com
Fixes: df8fc4e934c1 ("kbuild: Enable -fstrict-flex-arrays=3")
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>
Cc: Kees Cook <kees@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <android-mm@google.com>
Cc: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
Cc: <stable@vger.kernel.org> # 6.6.y, 6.12.y, 6.18.y
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 include/linux/swap.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
---
 include/linux/swap.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -142,7 +142,7 @@ union swap_header {
 		unsigned char	sws_uuid[16];
 		unsigned char	sws_volume[16];
 		__u32		padding[117];
-		__u32		badpages[1];
+		__u32		badpages[];
 	} info;
 };
 


