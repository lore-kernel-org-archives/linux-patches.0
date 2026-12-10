Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911479;
	b=TLjrspZa6ojRIXkeAEoeYojrlUIOk/tpiq2JrEdEWqiVc15hEnmbIEfFqXy/25htNDOH
	 mjGIvC5n3YwmovTaGqaMdjnAxKtk8RXe7+IElONmLAIJwZY4G6CQ6niDHWqnl2aH1infj
	 66MfQE3HkGcjI7spY9nxy9oFoH8YQDiiNDuX9EWxDX74jzFoGiid+ITnniHnk1qdeSmiK
	 Bk38o3sRNoFX98LhA1ZYDHHKk0KO7ZE5kfK1jhQ0vvbiCi+Gqk7abN4D2PxHwyV+vlK9u
	 sO4c3gEoHNDGUov9YOuWhXKdiRzXYL/WhUWxbnauPkgnMCYBa/1baxB4AwPHvlmFruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JOMfYkZXhn4GU+Yil8P1pHIU9uTgvlE6Yd5EVTS6ElA=;
	b=4dfFHnUwkqZ7DoQW8TDvQfjot6oAC9TnK7ucRhIAeZJ8+l8WPb6rQV5Q8yf2ZD+CNm+n
	 w7O6UKs2eomibRfxJNaA6Mdm0E8ooshFGHvAriqq3FZyUfMo6qAh+L9xmgZ9sA1DcTubI
	 8y/h3ESQxmEI+cOmqurielMR++/WiSRyEHyF9kBsh0tXfxpUh8Hau3QyzEXrxuPJEGMlk
	 tMKCV0mFOTp/9dK2z+kOIOhlyb7ojQkB3kZABxPplo+IIIT/LM/eWVxrf/cEDTrwTZrjd
	 d2C4ak2z3/2RuyA+mJkm7LEqheBbnl77xzaI5hZz5M48CyglFsao2oy5HqA61s9qqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BTX76Zdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D294606A31A;
	Thu, 10 Dec 2026 14:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BTX76Zdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7070C1F0092B;
	Thu, 10 Dec 2026 14:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911479;
	bh=JOMfYkZXhn4GU+Yil8P1pHIU9uTgvlE6Yd5EVTS6ElA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTX76Zdctm6pj44lu3237j0TeVxubheRNIxbgXZLxCfvrmu5lVnjqzYO1J2e4kHvM
	 PZBuhTFHkO2HrPV4/ufmpDeWGkjXMSHOJR2WMZ7h+WFAWgkL4SwmIL65LbEps1YN04
	 UumLiqGGXCnDRHMVaekSBgioVwmnKax9TeH0ZT3E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 7.3 479/509] usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check
Date: Thu, 10 Dec 2026 14:40:26 +0100
Message-ID: <20261210134036.064264709@linuxfoundation.org>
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
@@ -1582,7 +1582,7 @@ static struct dwc2_hsotg_ep *ep_from_win
 	if (windex >= 0x100)
 		return NULL;
 
-	if (idx > hsotg->num_of_eps)
+	if (idx >= hsotg->num_of_eps)
 		return NULL;
 
 	return index_to_ep(hsotg, idx, dir);


