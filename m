Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435543;
	b=SqK928DO0gDUacq8E2Kbg0jI88UDvY9FjLfsqQYc26rIE60ohbVpEXcDWsPPUt3cqfjR
	 7e9pUbE00sZjdlZmk/fuwYs2uyyqJp2Yd02AnwfBNU9TSrQFLHJBu8P1rHkv37pHtT3ke
	 VVubxVFDxwQG4IS6bYCG3GhrvfJ+fvB/eCBAKN56m54PFUSAAT15mTR5NK1auLCzUvTHT
	 /6c0QSZw1zGENWG0vMcmugLhF3cI9M5kGm6i7YYsZMGIdh8yCEOtzdUvLfQmeXJCRzWsA
	 wdqO8fjsCL2vKM19XycF+KlhclPhN7gptbHQHm17A9COsqzoAUqe9bIjM93QpcsjOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cctpKTNbOsgxDleFn/a9j3Ao1tyOSFMUAALXATiPTqY=;
	b=AweBrRBoDSQodRYSWIMZfygUfG1Jh2xh19NPE0v0oNbo/9upx3VaLpsHBULaiFrTSQHB
	 lQwaYsDwIYtwzW+D0HQ6TdmzFT6HVIXqx0PGi8RBzYOafXEWa/msUM18kaoZxvdYYb7Z0
	 2qlRe9inGtHODK6wr0OiTrBhd89PiDOYpIc25D0dd9FzpQhiMhMkt1oCHA+nsypKwEMEi
	 1/3tTNnMup3i6gTQtzT3CKx/4yHQgbEnCZeBS8JfQKhrHxn+UZnzDTiOynucFdIQnQSUL
	 mneHRbFrAvCYEDBatf8cdJDx4UWROchghw3Dx+0W7YoT460DhAjsLWmFmjOTJ5ucMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D/Tx5MQa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C8B606A320;
	Wed, 16 Dec 2026 15:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D/Tx5MQa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889D41F01567;
	Wed, 16 Dec 2026 15:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435543;
	bh=cctpKTNbOsgxDleFn/a9j3Ao1tyOSFMUAALXATiPTqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D/Tx5MQaApfDPgbUbYf58JBtKzaVz31AJhseCVcRORGB6l7CbyAoEPaNKELxf5d3W
	 9GATBV0YPv+rz8fm+edkXq6IOr80DMpPTMP/2SCMcllYbkS9AX58ZgUcKF/wxbZELR
	 +rJln7AvFWNfRVkTNipS0f5I0CBGgDh422fyK92s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 7.3 0735/1124] usb: gadget: f_ecm: do not notify from ecm_set_alt()
Date: Wed, 16 Dec 2026 15:47:56 +0100
Message-ID: <20261216145401.194826976@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>

commit dd6b7ab9efa052ee67feb660c98e0c5e9545cfbc upstream.

ecm_set_alt() calls ecm_notify() for both altsettings of the data
interface. So a notification is already queued at SET_CONFIGURATION,
when altsetting 0 is selected, and it waits until the host reads the
interrupt endpoint.

The USB 2.0 LPM ECN (section 2.2.2) lets a device answer NYET to an LPM
request when it has data pending for the host, and DWC3 does so. So
when the host loads no class driver, the device never enters L1.

For altsetting 1 the call is not needed: gether_connect() already
calls ecm_open() or ecm_close(), and both notify. The extra call only
restarts the sequence while the first notification is in flight, so
the host gets two connection notifications before the speed one. The
removed comment calls this a minor disagreement with the ECM spec.

Remove the call and the comment.

Fixes: da741b8c56d6 ("usb ethernet gadget: split CDC Ethernet function")
Cc: stable <stable@kernel.org>
Signed-off-by: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261023-ncm-ecm-lpm-v1-2-d01e81fbf460@leica-geosystems.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ecm.c |    8 --------
 1 file changed, 8 deletions(-)

--- a/drivers/usb/gadget/function/f_ecm.c
+++ b/drivers/usb/gadget/function/f_ecm.c
@@ -581,14 +581,6 @@ static int ecm_set_alt(struct usb_functi
 			if (IS_ERR(net))
 				return PTR_ERR(net);
 		}
-
-		/* NOTE this can be a minor disagreement with the ECM spec,
-		 * which says speed notifications will "always" follow
-		 * connection notifications.  But we allow one connect to
-		 * follow another (if the first is in flight), and instead
-		 * just guarantee that a speed notification is always sent.
-		 */
-		ecm_notify(ecm);
 	} else
 		goto fail;
 


