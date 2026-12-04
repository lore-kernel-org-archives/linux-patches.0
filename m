Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380383;
	b=bgqYEHie3D8Ws/kVI3nDrjdHxkDQpe5AOc6nK2T/maMnERE8zy/qWxx2BRs4s8Az58bf
	 QSg9KyIlTUXG7XHB4LqKyalIiOfZpCoL+sfUmIHBSWgSxOg8ttHgJZoW61MK/uU2k5aYV
	 0itKfonfIPixF44u3zDV1WCg9ClPYf1j7NOoZikODAaxLtn+AHD/VhTydndXO9A7LAT/X
	 yL61ozx3A3bTRRwoG1BIrMz6wP1TfwXf4fNnRo/Nk/Lo/BxYpGBGpLQABJmDnqgr1R6B/
	 t9nsFNZFnvvtn1ZrNzAi3LgzYNFzp7oMyhUJEukAH/NjKdj9n5Wm+ImAaDdZezu7r3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGaDWfOK+7t3fZcGLLh92q/bKWdRCwm3EclUe1esG3w=;
	b=CjtGW8SwU0CukVgWxWMVPEqIJ4A7BsZpPPyE+6ihEPHcfi0KxKmBNKHse0WllA9Sorgl
	 dQPJSWf1KWh2hRBwtqBEqL+PSykxh6+zB1pQsC5aqMbKQR1VTJ4hvKnxpXxz4H9ppza5D
	 wY6zgUSWt8xK2X74rzJANS0ckhljtgU7byvA6Ox7Cp58Y7CSMv0AjeEMxzr8OomlWwlBN
	 9s3qZ4ufp5GnpJGr2bf4+m1DbzTUyy6ff+Mb89R9gXpeczgpMBj/CPoYybOmSNI8hSAVK
	 1mQyOC/qABE6egAk9x1HZPmOF+Pc8CJli9Rwi1Pbu2YZxvdZF5KwEG75Ya0bFN9/2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smBYUvKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB38C606A322;
	Fri,  4 Dec 2026 10:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smBYUvKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205B31F000C2;
	Fri,  4 Dec 2026 10:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380383;
	bh=DGaDWfOK+7t3fZcGLLh92q/bKWdRCwm3EclUe1esG3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=smBYUvKpzeBp2GdJ1MLBag5T9OMomb5l6lOF2dcSt7uhy0vc/UQnOnwpOlmQKdgBj
	 SuwVUy75f/w/fynifGJrlZeH+rHisDjqF4Qnkj9/jCaXm2SJa49rNsuZS/Atbw7OYC
	 H1EH+Dvfp+/5ZrUA8MYgewtB5pGY4bxgUXbZQtJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 249/742] net: dsa: b53: fix the SRAB grant timeout check
Date: Fri,  4 Dec 2026 19:01:53 +0900
Message-ID: <20261204100641.675284113@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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



