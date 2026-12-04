Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389123;
	b=dvpNYlBLDpOa3PIGLryj6n8ekK1/+6uNQK4XuUgREZiq4ynlR35UOj7DmdWKb92PxiK0
	 uT7fzsyFPTLcqaiRKU1g37YlVmx5nfoXuxSh3i1wFi7LZok9G1JYFWLYmRef+U6sqedMV
	 bpKW8teNbkQyuuNR3v/tPw4uuR48QhCPnv21rV377U88rT3rBiWqmL1DaS61zSyDGOENA
	 UCnYkqEvWcpk0IwEoV075vbb2RSXfOf/c6skX3hNsGa1rALOwGaRmuw/UuUnutG+fp0IP
	 ZhgHPwUBANsjDfC6sbWUh4FlgP3uYsNbe1/d848DXLDyJz8dxCzd+ZHB6YPY7pH2wIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LyQwP9LvdpaCc6q4qVXXJ2SxRlHFDDs8KzIZOTucfyE=;
	b=DTmioxug1c/hT/KM5BIDK09T6XWjTFB9FPnQ8c8qbG67Od+k1fL7NrOh2ee32IwUDEN+
	 RI3GbC39q3wxCw/gFL5b20BgRuWD+fHDxufWhtleXerx8RaRIAYKDH9qbvgc9S9PH7kb6
	 GP8GGsjYj6tV3k+B5o3nbfCpBwxMl0Hg6CrFQ/fO9Xx9vRmdijRYSE4wgLnugyow7ei0+
	 0yscs7xZYUhrT+Q8wc3RO+FZnLQeU+SDLF4cNY7E7Dr3ldt9nWkXHszLBdZ0hdkC170Fw
	 fW4OVhiuaAMhfXZpOAHCx2ldQCVqIFo5shb2kTHj97VLq3wmdHvYKzRW/1qkZHzH1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xKoqMq6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5F0606A335;
	Fri,  4 Dec 2026 12:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xKoqMq6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDE71F000CE;
	Fri,  4 Dec 2026 12:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389123;
	bh=LyQwP9LvdpaCc6q4qVXXJ2SxRlHFDDs8KzIZOTucfyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xKoqMq6SfM5e1NMhnS/tHjoVqMCmTHK1WA8/FBAJv1bClp+ZMus8TfyhCvRYWTsp1
	 1T9rINEH5J2cKgEkLXZccxNSVUNl/8y7mkdsIRQ52FGvSula9elHbs88YGwOhSR1E6
	 EcCQgg6U9SYXNn7qoZjortAs7FbKNNwMljJYw2rk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zak Kemble <zakkemble@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0873/1059] net: bcmgenet: use napi_complete_done return value
Date: Fri,  4 Dec 2026 19:06:44 +0900
Message-ID: <20261204100706.631099433@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Zak Kemble <zakkemble@gmail.com>

[ Upstream commit 28ed9bed5fb24e4235b8d6cffb5a5c68de710a25 ]

Make use of the return value from napi_complete_done(). This allows users to
use the gro_flush_timeout and napi_defer_hard_irqs sysfs attributes for
configuring software interrupt coalescing.

Signed-off-by: Zak Kemble <zakkemble@gmail.com>
Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20250610220403.935-2-zakkemble@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: aa5a537ec43c ("net: bcmgenet: keep DIM from getting stuck after close or suspend")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 45bdfbad89fc8..f067a84d3dc70 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2431,10 +2431,8 @@ static int bcmgenet_rx_poll(struct napi_struct *napi, int budget)
 
 	work_done = bcmgenet_desc_rx(ring, budget);
 
-	if (work_done < budget) {
-		napi_complete_done(napi, work_done);
+	if (work_done < budget && napi_complete_done(napi, work_done))
 		bcmgenet_rx_ring_int_enable(ring);
-	}
 
 	if (ring->dim.use_dim) {
 		dim_update_sample(ring->dim.event_ctr, ring->dim.packets,
-- 
2.53.0



