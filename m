Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436103;
	b=l41/gDHksyPlkj9h7VxDQOkHWiakimhazWHxAZG57eXV2JUS2gYugM0UxHkxke+uYk/7
	 mUH9S+xNPxUExYp8QIlBkIYhO89NJ5LWKCf0A03wcvQE3h/f9u2qsIFT28NiPuIcmc2gS
	 NPRITLTn71g8W+U31q8k8n+J6T7VpptCkZq0VWCqLC7vBMq7s+Sl/bsySct3Gmb800w61
	 jFFtgcWY2D5AAQ864VkNlztkMceVrlI9DRPoXBHfHz2GN1ZqDlGi5yHr7M7ExyuOuYabK
	 +Box5DYjkRVKDawQMN43uD4OON1zGao3OSMGpnz0rO7a926z0OUPiUmAOWJehla26Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qvqBmNZ1oSi/9B9Qg0ac8+bEnDiR0hWJ4/mZoJHquXM=;
	b=I4EUbmWfGIl3TFuA+BL/lPbFij9LgVpOCoabSgnMdmCRcZpFrIJB6GHfFiPzHKUd4SG5
	 XqW+ZVVh8o9wElxpBclm5DOMAJ5i6oc9FBwJESh+1loKi98lWaHmFbyIzgwKD8pVHY+u8
	 Bl3bwAsIn3BezKQMs+gI5NCynS5g0tSfYh1l+jpRYi03ZjwcfXdbnvbdD57RUfKJXCZ3u
	 AC+TNxbrPeVrLI38z4wWGoNtIuft6jtjxF0mhCb7vwnVrXDGbmavTNqCa7mwxlguX6P0t
	 5BudUvqvErxAI10RfneLpSxcgZskxgtiaSgqA+OZaRE0+n5Igrt0rPJhkopcoMFfnJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="L/E0BmuR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63957606A320;
	Wed, 16 Dec 2026 15:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L/E0BmuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3D11F0156B;
	Wed, 16 Dec 2026 15:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436103;
	bh=qvqBmNZ1oSi/9B9Qg0ac8+bEnDiR0hWJ4/mZoJHquXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L/E0BmuRuC6JaaMRQPwHf1dCMYr8hs3KNFAAzdRwukNpijJH5l4OOUgUJD2qEBSE0
	 uh6LCNERVJjmcGXGfUchi/cabk3fA/Fb/e5+k6q3er3rI+hangTUaoR769ZFpsHzgO
	 ZptE/xDRSUJJPRSw02vSq0OwH9094BrL2HasFLgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0935/1124] nvme-tcp: avoid overflow in the R2T length check
Date: Wed, 16 Dec 2026 15:51:16 +0100
Message-ID: <20261216145406.227186066@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 08be423d20e892e2606172cf69015d34ac170786 upstream.

nvme_tcp_handle_r2t() checks the R2T length with

	if (unlikely(req->data_sent + r2t_length > req->data_len))

data_sent is a size_t, which is 32 bits wide on 32-bit architectures,
and r2t_length comes from the controller. A large r2t_length can make
the sum wrap around and pass the check. Compare against the remaining
length instead; data_sent never exceeds data_len, so the subtraction
cannot underflow.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/tcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -838,7 +838,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(req->data_sent + r2t_length > req->data_len)) {
+	if (unlikely(r2t_length > req->data_len - req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d r2t len %u exceeded data len %u (%zu sent)\n",
 			rq->tag, r2t_length, req->data_len, req->data_sent);


