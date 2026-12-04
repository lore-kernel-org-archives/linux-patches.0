Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382132;
	b=vOHBEgF5ROoPdE8fn7Vj9yMY2QGNMrCnB9L3SAXenPio7PDsACjye9zSUJ0aNZCG731U
	 58IgIAoABMUK3a4Kx5sUJnw/CR2m0Nxtfcc6rRQNWcQS23mZVjkiAP78/atkTlWsys/l/
	 4Xg7qvbi0quIo3t/YuWGupCsAzlFl9SlyAm9cLTDIF/ep4nXEs+Io6cYXDzH4YT1N6rJF
	 1MqhNBJcYRavIBUkXOcrX2nzVeqIWi/Z6Au1HqZRZ+p5NruVdp/Ky3XUD6NXiH16ApVYP
	 9J032Ztpp1uESdoJvAdhLzTv42/L73qKbEmM/ygJuTT4VuGApJ5FIrUWtyWKxlt0fig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+la1TDqxnipZqi7SRtFB0sEfqdzAPQ3yloQmpGWWa94=;
	b=x6Zngof4R83ooBJAbU/+z1Di+vg08nK6y5RnB/yj3h2b/O48uVSe1AulodwISxLO7v7y
	 VR//bdu5lTZowwU7Kq+k6BXXLUbnzzYy9ZR4TaxSHN3YhgmP5uOC3E8jJUoCO42gjZSe1
	 jCn9krWzl56SccGmFlPENQylbPrWEfGKcCjFNjR6P4WktBFsULjtr1iSCdyuQe7TS2jmB
	 IFjXS2rsTWfrk3TN+OfZhaeIKb3V+lUKB0S8gAlOJ2X3xEDLJFAF8Bv0T+dS9hmPI7TLn
	 0MMplR0o4XgRIPrk+VOMPs3igS41DMlgfR+3pC1L1O/+R3UfyoI1ibcNXjJ+nRSrdAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WX+vG3QW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F165606A322;
	Fri,  4 Dec 2026 11:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WX+vG3QW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5606C1F000C2;
	Fri,  4 Dec 2026 11:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382131;
	bh=+la1TDqxnipZqi7SRtFB0sEfqdzAPQ3yloQmpGWWa94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WX+vG3QWKcjNwA50JhNwLjB9R2PAyfaY7T+rE9vDzY0M+3PAjZoNrVkTT7DW0JNIe
	 NHz8qCRWNFbCY3jLbfq43pqJw6TcFRf8U1xFy8pAHWcB9eaIR2vTYTW06mOaJONpL6
	 QryB4qX3YSyHiK3hOl+ciB+Tz6iM1ey0asJEb1f8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 281/703] net: dsa: b53: fix the SRAB grant timeout check
Date: Fri,  4 Dec 2026 19:03:00 +0900
Message-ID: <20261204100635.263664970@linuxfoundation.org>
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

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit bd7fc60896b3de8ce677142142c96277377e5167 ]

b53_srab_request_grant() polls for a grant up to 20 times, but checks for
an iteration count of five to detect a timeout. This rejects a grant
received on the sixth poll and reports success when all 20 polls finish
without a grant. The latter allows a register access to proceed without
ownership of the switch resources.

Check for exhaustion of all 20 iterations instead.

Fixes: 967dd82ffc52 ("net: dsa: b53: Add support for Broadcom RoboSwitch")
Reviewed-by: Jonas Gorski <jonas.gorski@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_srab.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/b53/b53_srab.c b/drivers/net/dsa/b53/b53_srab.c
index b9939bbd2cd51..eafd1dfaaf9d1 100644
--- a/drivers/net/dsa/b53/b53_srab.c
+++ b/drivers/net/dsa/b53/b53_srab.c
@@ -105,7 +105,7 @@ static int b53_srab_request_grant(struct b53_device *dev)
 			break;
 		usleep_range(10, 100);
 	}
-	if (WARN_ON(i == 5))
+	if (WARN_ON(i == 20))
 		return -EIO;
 
 	return 0;
-- 
2.53.0



