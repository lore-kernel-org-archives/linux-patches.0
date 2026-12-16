Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438461;
	b=t5MHLPr4RcC0lmuddV41/ISqdWdcFe3CGlPbiLHd4QNV7GYhzv0Vwgpziu3GGOm7UDPs
	 mEcaip0mLkN0mXa0PAat7+i7fL12K74snOi+BxYl2JfXtqEMNOMN0q9LRIxue9i5AVR7K
	 KyTTBx7EqKEDZuOAA19tRKTCaTedc5necIa5PkFtsCN3J4q74oyKVtuLKTyQn8HNj55ws
	 0MOeBbe8xmOo5XoRHy4ZyfeqPMHogO4AN13+eAz+MnR9Eg1ZqWYJqKe1KTvPyVe1jy3kc
	 qGRqSYphIhalOhh5PNB64mSUqOnjAoQHKm+xtDzo5bqypSXeJxkwmhF3a8mEHqyTR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sCNd068u2cwsvMC7f+GcFRTXGUKyFDEGC/hBPYXqbwc=;
	b=sswwSgAEjI1k8KtO/Atvu72x1CWRo8HUoQblmJNBPV+nR+39wdpHZM0QAHgECX3NvmCL
	 oGq85i5nTwiHCupIDA0agd/HFsx8iRbzlxaUQj9N3nWpvrgzsDUW3P7WjPCSzpBpcdoz2
	 lD5gMAW7Uyjdi1hf/vBprYd3HOuG4ogzYlN5cVTqOXhWlvmmKK1+NPsB+qxH+MXrLSZd8
	 GmyRpQ1Figa6M6c2sifd32JLUyqxdkZhcBwKPnm4KvWPCSu66BOhD2cbj9CRNcVr689zs
	 s6VxF8w7M/Jy7ePU9JVbU3pLQcbCWwvM02VYk3RbhZf8LgYKfKRnUpQ7ShgvKCp5S9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06JpUAOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3122E606A31D;
	Wed, 16 Dec 2026 16:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06JpUAOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86E991F00936;
	Wed, 16 Dec 2026 16:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438461;
	bh=sCNd068u2cwsvMC7f+GcFRTXGUKyFDEGC/hBPYXqbwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=06JpUAOCPsxlV5z9m5bTtmq8y3LSebXa2Rw276FsJ1K1yRhKIccnSDRk6Y815YNu+
	 BycaWxqbDaqMFyL+redv9iGktxjwuPMFQaK3XjM4tJZOMvV13ym1X1P41MQvhOydeP
	 2bNvMiofZVXmNVE1ZJWUyqtn+MLNqugYOkBXcDTc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 312/986] drm/vc4: dsi: Set the transfer result before completing the transfer
Date: Wed, 16 Dec 2026 15:42:51 +0100
Message-ID: <20261216145336.823769958@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Henry Zhang <henryzhang62@gmail.com>

[ Upstream commit 80ac6d197218c3399d66674167a4d7c9051a25e2 ]

On an HSTX timeout the interrupt handler completes the transfer and
only then sets xfer_result to -ETIMEDOUT. The waiter, which may run on
another CPU, can wake up and read xfer_result in between, still 0 from
the start of the transfer, and report the timed-out transfer as a
success.

Set xfer_result first. complete() orders the store before the wake-up.

Fixes: 4078f5757144 ("drm/vc4: Add DSI driver")
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
Link: https://patch.msgid.link/20261028164539.3471833-2-henryzhang62@gmail.com
Reviewed-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_dsi.c b/drivers/gpu/drm/vc4/vc4_dsi.c
index 7397b702ddd7e..f0051aa3f4a45 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1526,8 +1526,8 @@ static irqreturn_t vc4_dsi_irq_handler(int irq, void *data)
 		complete(&dsi->xfer_completion);
 		ret = IRQ_HANDLED;
 	} else if (stat & DSI_PORT_BIT(INT_HSTX_TO)) {
-		complete(&dsi->xfer_completion);
 		dsi->xfer_result = -ETIMEDOUT;
+		complete(&dsi->xfer_completion);
 		ret = IRQ_HANDLED;
 	}
 
-- 
2.53.0



