Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917997;
	b=TxbDgrR7R2n2RZDjmZI2KVt4Z7YnGhwNGSh8PUAQJJJfD+OFTfnwKEgjTik72ocg3/Yb
	 9iKsaerjIeRzQwmnqLSWo2OgAH4vMb7bj4N9hYCdw/aD/NjU/VPYHrHfmMHOxFVfj5b/2
	 HliG8Y8qLa6pIwGFF30sOeTOfp/Ebm89IVn5gaHlFLDV6s9Uf1vojmARwABwz0PRr522A
	 9/H3BfeT0WyT8aNk8xsCkvipSiIdzBGF9LcGu9c7VmKKxjglzUmzMWbW0+uTygglu9SR8
	 BJUBdDrdGpUJAjcJ5GsDFnlmGUJWqWM3pCgzD6BQsjrG37tFo7HBOdMy6DghWt7x8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CsEUTiAfh/f33bZHiGiS0CE88X3cJ0vNFUyNS+IG38s=;
	b=TUx8VV5qf9kXFDFLjrUFa0mHswesk+g6OSSm826YkLrQbTL10exeHfrNVD6ZgViU7zjg
	 nSMu1rH4yJIENyNw6AdjAVJv+WWWMN6DdKTyXAGs722UfEQFqFg/xyQDe4M9PkZbVLE5F
	 RGRwyIxZORuQxFj3CVzFgJrGIYgabdTM4FkIFpn6q3OHT8rKq0uYCe/rN6S/yW9i1Gn7J
	 A7xzSEo67todrF+hZYhHUH3qTjm8aFgViyiJI+OY3i4TJcHAVKeroWuf+d2dk66njcL8d
	 7BpArkbwMzJRdGi8Lury9jFIfYiI9XKl29G7Uyx3norxxF3PyLelKC3F6MJd7MfFcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xLr2laI0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB4D606A31D;
	Thu, 10 Dec 2026 15:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xLr2laI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13E21F00936;
	Thu, 10 Dec 2026 15:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917997;
	bh=CsEUTiAfh/f33bZHiGiS0CE88X3cJ0vNFUyNS+IG38s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xLr2laI0ZLYawGGiF40QGNSTG/FjWqh4unRWp8/ra7TroINbb5QQK+wIopT5uvKmL
	 hZ7p3azH+jvI5PIG44kFbYBoqCYhhHOoi/asunRGntlrVCVn4oR7C5glkfwwXVwnQ8
	 qrah4+FPtf3cmIft23hByM1Ty/h4JXSqUtRPCAOw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.1 427/443] usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check
Date: Thu, 10 Dec 2026 14:40:30 +0100
Message-ID: <20261210134031.422682576@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Fang Xieyan <fangxy@xiaopeng.com>

commit 232ff0632f8ca3f212c3fa97521419a640f9c8f3 upstream.

ep_from_windex() checks whether idx is greater than
hsotg->num_of_eps. However, num_of_eps includes EP0, so valid
endpoint indices are in the range [0, num_of_eps - 1].

When idx equals num_of_eps, index_to_ep() accesses the endpoint
array beyond the configured range. This results in an out-of-bounds
access when num_of_eps equals MAX_EPS_CHANNELS. Otherwise, the
zero-initialized array entry is NULL and the request is rejected.

Reject indices greater than or equal to num_of_eps.

Fixes: c6f5c050e2a7 ("usb: dwc2: gadget: add bi-directional endpoint support")
Cc: stable@kernel.org
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20261105034946.20566-1-fangxy@xiaopeng.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc2/gadget.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -1583,7 +1583,7 @@ static struct dwc2_hsotg_ep *ep_from_win
 	if (windex >= 0x100)
 		return NULL;
 
-	if (idx > hsotg->num_of_eps)
+	if (idx >= hsotg->num_of_eps)
 		return NULL;
 
 	return index_to_ep(hsotg, idx, dir);


