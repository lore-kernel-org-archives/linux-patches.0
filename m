Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382054;
	b=a6w4hCFh9xbg/wGMDEjwtjCtI69EM6yO8Y4pO61dtBZORJLjsu4m2VwWGbBClpHb5aaT
	 50IXjrostWeXrgTzEfhu1RWL1x/sKoCkBn65CxbF693YwqDSd7BxufdzVO5SGDFRLZ8dL
	 N9jDCP9DcZcCCu8qCxOeqFGK7IZhG6JcmJF3xS9ELl8385M9sfAvUpZiF1c8JI4szHxWQ
	 pOKChR7kUynEYWk4P8UzU41jUakuEIu0uY/gW0Iuy+w4Q/Z1dBON64jC7pwbMXM2aZVDT
	 SUI9ywpQfN7IsxyoKexATWjvoopvVam5456L7NJQf53tAfjUHSg7T3AQMGruVbSbiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=udrkZzpQQQlt/l+uv3TdArlyP37fgbpSC3wE0liPzmI=;
	b=xCnXaVz+53qtU9LXqo6ZTgh50JFFsCW/ZFq4SRray3qAIVCSfN3fLefam6W8G0x8Ao2M
	 xaWqZLLcl4QlsRFjLO52PEEOLniuBBslxp84OscVzfUk4yrI+MAHsK6wA9Q2DewbUJP81
	 8C0IkoszjS6xTBoy7UCi8Sn7pZRxKhaVgvpU50qwQ0jrfCI4n6DWqJaA1PiV4r9U7LT1t
	 IndAm13sXJ4wdrSZxVOzAv/IEyUbofYqAbefhNcvz+JZnRZPtWxudSuo18XusFsP7Cyu4
	 raUEGe1NUxJHXHppBNCLDZTqpR0EAL1Tu4OaqbpOkTs6a9rIEDJPjSePc6j5rkbu3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=skclucMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59007606A334;
	Fri,  4 Dec 2026 11:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=skclucMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 817551F000C2;
	Fri,  4 Dec 2026 11:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382054;
	bh=udrkZzpQQQlt/l+uv3TdArlyP37fgbpSC3wE0liPzmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=skclucMboYQcyyzGRd2WHP4vYBTw0xEx3sN+dJGto3dvDsIM6fDm+AlvTI2oXhbdT
	 PLh9XvgTiwxYZQ1n4WJscoCgc/9YNeIduMamteYkLQoEIbqOOXu5qEvCEUg0NB1tfT
	 +88Xug1SsbHRNE2ICEy5H17tK9+FUxhIK3YdlXWk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 289/703] net: bcmgenet: reset the Rx discard count with the ring
Date: Fri,  4 Dec 2026 19:03:08 +0900
Message-ID: <20261204100635.472473102@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit e99faa3a16209ea5d0b83cc58b64785efd2d9045 ]

Ring init clears the hardware discard counter but not
ring->old_discards. Discards after an ifdown and ifup or a resume are
then missing from rx_missed. On a CM4, after an ifdown and ifup, 3666
discards showed up as 0 in rx_missed.

Reset old_discards together with the ring.

Fixes: d26ea6cc48da ("net: bcmgenet: collect Rx discarded packet count")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index ec40f373cea07..245c7878c5f22 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2827,6 +2827,8 @@ static int bcmgenet_init_rx_ring(struct bcmgenet_priv *priv,
 	ring->read_ptr = start_ptr;
 	ring->cb_ptr = start_ptr;
 	ring->end_ptr = end_ptr - 1;
+	/* Zeroing RDMA_PROD_INDEX below also clears the discard counter */
+	ring->old_discards = 0;
 
 	ret = bcmgenet_rx_ring_create_pool(priv, ring);
 	if (ret)
-- 
2.53.0



