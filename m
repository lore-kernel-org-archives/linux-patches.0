Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442991;
	b=QFJ3Dp0Gm62az8JgQ/Qv8Mz2HV29ItfnEngk7e6v+gB78iltZJAkNbtYbTV5OjzU10Xg
	 6lSZzD9J7TBB/R0jzoB82OX/I5btqUR+ElsjIQE5CxM/7QhMeoBwS1b57HGOXMdwS3uo5
	 IurOUljaQIaDcw+9tUWtAOagZxW1mdlX705B/VoTEmJAVZ+qV4e5dqqrdNZcwCMtajRrm
	 5YAC72n026XUU/gFTT9zfpam6YobP1fkCUSfwkoddfXQJLQ+PwgYKvkfj8zC5B8RiyCQl
	 pMCVS35PQ4eCVi5UjxUhV/nrh44XZHFyjjDif6zZTNXePP2qZq3Yh1kn1ssjPf1TqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s6tAygibYecA2G3hcvD8sdC5Qw9ru+QNk0fM7sVq2MU=;
	b=tIPJBT/B3qZALPnF9G/73xLgCqbtfZ45rki2+BiOCoVxyc1KS1U+CsUZtOR+gsvRnFbR
	 dWs5GjHA7VAOKJJ28vPdeCOi5G7Qlvxu53UiWLgyxRzW0arFIw/y0TSGSrvI2jQbiEazN
	 cyu+jZiIgWZKCN7A3jJRO/TfIYVRw72tfTViL7Dej4EpuWwraVfABRhfPOKaNF9iU1i+9
	 pyji6PNISq7wOCaS/+TT31zt6J1bgp/n/n6B+CA6kEA4ILrmUYAXtSxJkcuKA0FluNrAs
	 YyMdzrUzfL9wJsxcTIjs23+f1xVBGoJ7orYYOkgc3Oh7UoFSIBkCB7XuWECaI0p2WHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lnNijHg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E5F606A31D;
	Wed, 16 Dec 2026 17:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lnNijHg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648C91F00936;
	Wed, 16 Dec 2026 17:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442991;
	bh=s6tAygibYecA2G3hcvD8sdC5Qw9ru+QNk0fM7sVq2MU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lnNijHg5Ur6ncIMkwdMUBLj6bXultrhXif6rPvEFc2AD7vGM/x821b/j5i8vethy/
	 21e1iyhgJ6k671vULAcse0d4t1YHkWbmoIOv0T2JOLilPLx9xH6mWhF80EX68S3rAB
	 BXb1UD4ZLDh6jfduP26BOSExPf2mNJWyqkfgiVUk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 232/631] drm/vc4: dsi: Set the transfer result before completing the transfer
Date: Wed, 16 Dec 2026 15:46:48 +0100
Message-ID: <20261216145300.302878683@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 0bfa1ffdcf20f..53b182da6e477 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1524,8 +1524,8 @@ static irqreturn_t vc4_dsi_irq_handler(int irq, void *data)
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



