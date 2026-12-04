Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385413;
	b=1UC9eqteB2bvn41Q1pkoTCZ74843VULC71kMrYtRnXblv34XEiWsD4uCbdTenREJoM0I
	 hdyp2otS/ukKzxdJpWu3sP8x5cSXCIZyQiEcQsD3vXQ+Wt4bAZ6J9k8KVrsYvvZLMAouU
	 urM8XtWFTKYVrFMfLJZ9W2lHFaVs2Cag1FLKDpCe7uHewFt+PF/BgMsXPgMdJ9eYkgrlj
	 T/wAkZ4x5IwkBukwvYsjU6f5R9fv8Kz4bN4lVfpW9l2/m1Ja1JbRFn/JRkSYhOV8ap4+t
	 8R2K0JT9GxGPNgHndNVfbbVnkf3mZjR03QnSEs14+ek79XjByXbNlaOyWsmkqpoKWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6/2lMXzGpq4yRpVC/o34MyYaUi6Z8lXuBcipw0tPvcw=;
	b=hoC5WJmiZyOvNb9os3b/Bxq8B5m3MG23bL5Qtt3zEO/AHhFV4MgMY0uQJE5aTmzpa79W
	 WPOWfkbdruys7JQDeslvJMBdeBDJZ9OzdtHVTf2H5LlazDF5tjaU77s2nl5EweWF7eedc
	 1v3QJJAZpeRgfQXchif4hCfPUKo6Js68xtOeqPaK9CYC6MjR3kIsKCvLX94yDPrIBrJVc
	 wzFNYuGyqwxFW8Ie/qPtq6l1x+44zu8tG0KDDrT0sc2phH+M2yR26jZui0pDUC1eTu0fZ
	 VXoZj42/hSYmosdRYSDlpini8sG67ZKe6YQ7RmSjDjWDhW6nGEUqVZ7jkH23gh2HJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kk6NYxQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6A1606A322;
	Fri,  4 Dec 2026 11:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kk6NYxQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266571F00897;
	Fri,  4 Dec 2026 11:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385413;
	bh=6/2lMXzGpq4yRpVC/o34MyYaUi6Z8lXuBcipw0tPvcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kk6NYxQtSHHk4sqam2Nrxoktr70er8pctHj/nQOhOe0tOAlu0CrQqFMDEJDxIahZl
	 rkjBG0wcYmmc0xMHuthngsObWPDqudm9hRihSwxK9aExJ1hg04bZu6rZenj51IsZDG
	 cGaxPgNQ+pw3uTFAP57kdzCj8LKoFHalp0j6GH2E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 0506/1167] mctp: accept MSG_CMSG_COMPAT in recvmsg
Date: Fri,  4 Dec 2026 18:58:53 +0900
Message-ID: <20261204100715.241754045@linuxfoundation.org>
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

From: Davidlohr Bueso <dave@stgolabs.net>

commit 350e1d0d3b386fcc0cff2d37aa920fab4800bf72 upstream.

32-bit userspace running on a 64-bit kernel is unable to receive MCTP
messages on an AF_MCTP socket, even though sending succeeds. There is
nothing for MCTP to do with it beyond not rejecting it, as af_packet,
af_key and can/isotp already do, for example.

Fixes: 833ef3b91de6 ("mctp: Populate socket implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://patch.msgid.link/20261105160704.2546031-1-dave@stgolabs.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mctp/af_mctp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -212,7 +212,7 @@ static int mctp_recvmsg(struct socket *s
 	u8 type;
 	int rc;
 
-	if (flags & ~(MSG_DONTWAIT | MSG_TRUNC | MSG_PEEK))
+	if (flags & ~(MSG_DONTWAIT | MSG_TRUNC | MSG_PEEK | MSG_CMSG_COMPAT))
 		return -EOPNOTSUPP;
 
 	skb = skb_recv_datagram(sk, flags, &rc);


