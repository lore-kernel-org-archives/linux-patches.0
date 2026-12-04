Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386414;
	b=y4pidRARN97aUdg4YCHVW7fqhwIcY8bkJcVzX64itQZZJoc2q/9KJBOJtCulqupUozjU
	 Q6e87rRWCtg+jY2nhpF8Esuy0KBH/eijI72/tZT+QdssTCumSs6j1DJnT1flBLyAH3G5i
	 cJPSyD0K41NpVEf9OdhqM6TTPEE0pC0VDcBU5/KGrVoGPJSnl+Fv3JpBHZWWgvFMDbN2B
	 nyJMzEAOB5tsTa3O2VBN6gVoGeFb+aFwbIEs/EC/XSHm6VAAQR3SsqL2aKZ7+RqwLIvMz
	 7tO+t5P7vxrXhtQJ+GXJNjC0X6Sf85F2gOJ4Pr/QLngWJ+KbWeijkqTbCEGhxLoPQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=268aY4H496uIo8xxmQ8co9lO/gvJ7KOMysQucR8Z3cU=;
	b=Q2U1oulDw+94ba3CRViSFsOq4zVHhO0BvhFvqF31DBOypz0wJILW/bx9v9w2ZhWqmr2f
	 TImGr5hwOngp5l7Ay/511/TUDEG+/z+B4mfbcQf8thZRQVTGo+m/jBhAR1rdm10mIIzf8
	 vITvX1SnIbau5bK+7eKvV3gASt/4sgDm7NIlGYg6lgynmVSeuodGR7zyMxiQzPBrPxVIt
	 ULByUJ6MICDxJKBXqfpBwlVUpSZgJQz7U6TJvVgkZYY/aX9asNgvzcdOiJOX7HS3HHrrE
	 NtNddxKfyeq8BfsooA+ttYN9qYBaDPed9MHMtPGYvd8iMkZnc7bJQ5D5FVqj95khEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dfO5dL4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0E1606A322;
	Fri,  4 Dec 2026 12:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dfO5dL4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41EA11F000CE;
	Fri,  4 Dec 2026 12:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386414;
	bh=268aY4H496uIo8xxmQ8co9lO/gvJ7KOMysQucR8Z3cU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dfO5dL4oYfVwy3pw2ejvakXs+7NQyqjSwfeakUIKz617yMzW/jpiHgFzvwLjD2AZ5
	 ljtbyyRXDbK45MGTDdnt8yklXn0kR7SP0bmeEtoXvrJ+SocPSTYXfg6YAwxVFi+d1Z
	 gD0Kz848Q/xgcOuk4VH01zlSKcrONf1rAWuhTBMU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0953/1167] net: dsa: b53: fix the SRAB grant timeout check
Date: Fri,  4 Dec 2026 19:06:20 +0900
Message-ID: <20261204100727.012894845@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index bcb44034404d3..e306a7bb746a9 100644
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



