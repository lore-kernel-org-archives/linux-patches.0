Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915280;
	b=2BfYwW7Jp3Z9EYQ9RZd/19QWGLFVFpIXDM8lcZkX7J7b4rhSYk8XY8zbpxkFBqik+k+w
	 uqxCBx/qIZUCNrpkf+dqm8wA+GRtN+d4DwoiHmimECSkoxalDZ6ZhMCUjMHAp2EKwD5U5
	 Ul6/X0mKE6yguq1JgD7rC5lq3GyQnH+2rrciS/0mUzmeONv1FyqKBvq6POXI0CWH8fZw5
	 4OhV6TVT2UtwqSxJQQD65zB9qrFhGu8GYloGILRAFRJtT6QBOyu5zYO0Vzapod9/0Aqyl
	 y2GUMt7XsB4KDQV4HTGQmJ3kldNZJDz8E2AhCty+9hVtdxemCdoipQzZYWUOPOUAguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzTfHkL2Jv8LKIdp4cuSdCSSnYRIyBo31zczW1EVBYs=;
	b=jIaoLG5zZ2VJICUE8bYLn3V3v+5cx+1DssTxrTwynl+KDZxYwCppFdaPwZshvyPD7mm5
	 fDCFxk8t2uc5mWX0Pmu+7E2tVGDW2rGwoONahMd5SUpMR2u0suXJpck9XKBflta3YWKM/
	 GG/EUf6WjNMYKZcWVFv/TjVkxRa4x/WTlzXM32vWVycYaNGLG/95SYcUjeVRSVsMU4n86
	 twd2GWMgNcVcq0p9X4yKXPwJO/ZTcfkAHZk6O0aDPxFlFIPSUm3hgQEBtR0l09Zdw3Is7
	 M+JqvFMW4fNZbVZCvyC1D9/AtyYO/K7CHSxB7utWegRnmzMfAXVldAyxm7/z04FwUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZS4kEmyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8180B606A31A;
	Thu, 10 Dec 2026 15:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZS4kEmyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DE11F0092B;
	Thu, 10 Dec 2026 15:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915280;
	bh=JzTfHkL2Jv8LKIdp4cuSdCSSnYRIyBo31zczW1EVBYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZS4kEmywyYzfiB4Fjkb9YRMx248l9mpY7KKWBvuOycBthfwhFkRZotdY1TkuDv27D
	 0hOz2CX4YQkKgA2NgUGOMLPdK+mDlMrM8KergtD/jY0yP33cb0zUAK0FJSHFTqW8Ds
	 SnTTUWSxJA504clqoXcGrcHLIfJWnlOWvo7uwhLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.12 568/592] usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check
Date: Thu, 10 Dec 2026 14:40:39 +0100
Message-ID: <20261210134046.545672455@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


