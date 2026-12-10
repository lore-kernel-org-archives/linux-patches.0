Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913699;
	b=sb3TAE1H6Dw1C9YhZN47YfKiXf47PZgwxD9lgJwttvHAlH0Acx8MDtTdFGmqiDEs4SPc
	 nEyXmUDj4yHJYyU11DvI+2kmPl3CwLV/CEy57vikJX11Edi20r9bJvIozo7eXd5xoF/yZ
	 cOb5Jr6z4HbJR8ZqHp5KLapuK+OI1hzzwvuaepcIGxb8o+tWBehONQd2o93LurjJPwzuc
	 Jmey05eHl6YBTv/F0t63EzIfxFKjc8gYB/c1hmzUYWcc675bdJOe8al83BBrYr36sUFO2
	 7CxqZ6VH+RXY105ki2Zqqr/vnGqLy5P+XVmv+5OLsYjzAFiOuKsUnYQBh72aXqMLrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gkxH6eNMNH+lwOnD86B0U2Y1ZCgUqKC0PioEohDKdOo=;
	b=BhxnYMINzj3P4XvhllE7kFeVksAdlSqjxSNsGzpOi7fOB98TlPLrDa+aFe7QNDS0ZtVn
	 Ez5kOtEXUDAFv+UuyX75ZwMPRxctApmPINwRlxsTb3TqY8EGjFMGkPv8KtFNvczx2vQES
	 d7vONT3MIei06Vfxui00mCuMmMGT31oTlsHj5bPHX+xRoKLrkpIlHczornP3PIe6304oE
	 bNGeQNQ66K0SbwCuxBvCrjjcScck10RVcrXGToxVpQERtSQlrufUkK9hKHAbo9bU6Zwkq
	 WNZi0fVpU6VaB2x/E9XINDNFLla7bdt5HZ8+8JchOFulodXE8tdebajxybrQFky9rcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KcqXuNq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C566A606A31A;
	Thu, 10 Dec 2026 14:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KcqXuNq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5731F0092B;
	Thu, 10 Dec 2026 14:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913699;
	bh=gkxH6eNMNH+lwOnD86B0U2Y1ZCgUqKC0PioEohDKdOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KcqXuNq5C75ggPcFcNKQVXiMt49MbS2lurpSFdi7AoKEIps7yugdhm+cdQqoLw0Mq
	 Rr6HxlE4vb83n3eMVk6OgnJyJBHmgyfOu31umFE2D0zUYmHjGcCmbnYEAxNoq5Si85
	 RQeuZtlM8N0ki84TA/TwRbVz+q5gYzzNRkuXZw3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.18 562/588] usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check
Date: Thu, 10 Dec 2026 14:40:34 +0100
Message-ID: <20261210134046.148642400@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


