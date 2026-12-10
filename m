Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911571;
	b=ZitMcVJH0TesARQwhEeFg7FFrGrz67PooixA8mjsXNQQj7lGH26rHlI+8rblyLDxuw9B
	 tkc9jGW6DlMaPpjjVdb10pSgXrY2seg8KGtsazflBiSlALkAunxlGvjeLOJTcZHA5nnXW
	 x0zw/5vaL310Dk8UT9ozQ8TKVJljBQUO7hnmyEnJ9agz7QxRxkFW7mxn3Jzej8tcjf3+N
	 0VkyWAQWd/Fz76d8XdiFdpJQyEEcH7LnFP2Z6ZS86aI2JCpXbteRcEjJNiTqcSym/NYcM
	 1lcsgP90Ji+NChBmmfNJZU6hHsK9qZHIM+GihE8FCMzpKaNaPWBYIeDCCVCqO05U6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RuXAXy2vrZzhC3R6kC5NOdYUfNeoIlxjP0yKSqGP4oM=;
	b=os04PoY0mFqLBJsCW0Xk6jqFiJ67OYaDh1CQpxg+ZZaOnvK7b3zNKHRauv6U1FU97MNy
	 okRtJTBmnSNPnxlSJoNpKV6hRMRF6uw8rr+O1hlcoqZv87UVyN7SaQ5qeAAUACxC4p16S
	 93SW/bEGLKHWNIkKG2aEckqsIyVSAofKvEhM0LhEgp8IkkYoJ89ghPECu27gC5Olpo9ig
	 NGxM+dBlSUoi0IGhCY0L77J9UGPaVc3AE4Xqki/njpQO2RZfCdCXnCT8QsBurEC4tNZV8
	 E6cA9bVO2gouXc+omwDtt0aL4TokRf6S1QfT95JCpJtHPWtkWphs+lKOs18LVG6vX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tSkP/0y4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD4E606C288;
	Thu, 10 Dec 2026 14:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tSkP/0y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F231F0092B;
	Thu, 10 Dec 2026 14:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911571;
	bh=RuXAXy2vrZzhC3R6kC5NOdYUfNeoIlxjP0yKSqGP4oM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tSkP/0y4edHpoBCOKvXFeexha3uj9lAIJW6EcxgbYRcTzqO1b+wzXfiN+nW7GMKcV
	 JAZVuWGktuwjfXZtT02qGNHS/u+qGK5V2u5BoBKbPCXzyw/mZAIceN1staVYQxKMDz
	 TVZ9WCix1+Wg6ofDkKSWMlVaToKfYkpPYcTJ5FoA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 7.3 495/509] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Thu, 10 Dec 2026 14:40:42 +0100
Message-ID: <20261210134036.481704075@linuxfoundation.org>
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

From: David Collin <davidcollin899@gmail.com>

commit a3fee4e3cebe7094864b0c9d0a6176fc7941ff45 upstream.

dwc3_host_init()'s error path frees xhci via platform_device_put()
but never clears dwc->xhci, leaving a dangling pointer that
dwc3_host_exit() dereferences unconditionally on removal/shutdown.
Clear dwc->xhci on the error path and return early from
dwc3_host_exit() if NULL.

Fixes: d07e8819a03d ("usb: dwc3: add xHCI Host support")
Cc: stable@kernel.org
Signed-off-by: David Collin <davidcollin899@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260905164448.209348-1-davidcollin899@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/host.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -219,12 +219,16 @@ int dwc3_host_init(struct dwc3 *dwc)
 	return 0;
 err:
 	platform_device_put(xhci);
+	dwc->xhci = NULL;
 	return ret;
 }
 EXPORT_SYMBOL_GPL(dwc3_host_init);
 
 void dwc3_host_exit(struct dwc3 *dwc)
 {
+	if (!dwc->xhci)
+		return;
+
 	if (dwc->sys_wakeup)
 		device_init_wakeup(&dwc->xhci->dev, false);
 


