Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389110;
	b=Lj4aSPxG57E6q1riHH1JHmO/JO4Mjv0ZK3z7RLyJD/O5PDBvq6YivsOVe6nrXP2uvnsb
	 P+43e4P7g8oQmo3NcbHBxL/hYHNiisZbkyHy3Kf30zNqnWvcTX5d3ojmGvd1Vofwj7bie
	 128RY7eaLTLxa5xsAOtAReNhrjBqjG4oUrGdMkbxW1uFJAXSBMieNwvhVVZKxll5YryLR
	 wbXr0LKAJlxULWhorf/KFXveRPuq1KmjAp7sFHj61IguuuyyKgcvUjO/SV3izbrEQjXMD
	 BMp6Ux2Qo/VoZySrOkm0fnjzRE/zIceYDKpHmzrWTbq1PH5J/pgt03SVjfFYNM7/oGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdIx3HCVPNasjbCU/Hnvk5QY2qfASqyFBIc5KGCfv+w=;
	b=YNXnaRXHDbLNJuHILpRG5VqlXZL2YJAHPhPxzoivgl7qrxq5CB0ARiOtOcPHEi1AnUrl
	 2r3MDJK8PTudwca0wKFGQ240NpfK3iJlrhK3DtW4opqGLaVNb71eBAZQcPTlfQPTiCaHn
	 FtSFnNYvHww7pfdSWd/eNfvxWXzK6hB2Ftpw271OL15g63nzyIW3qf0vWL96kPck9mwdL
	 1dn4OoeJ7lHqnd/WPjY8Cxav7Ns9zf4vLkj297c9JnXaFJ25Hw5M05vFP7MdVIgjKaDni
	 oxDpiJgvuua+mnAMLheLi1wUjpqkZkdrzuZatgIbXaadiIRUThZftefKxVvvHPAUSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=neOOqFL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141F0606A322;
	Fri,  4 Dec 2026 12:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=neOOqFL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4741F00A27;
	Fri,  4 Dec 2026 12:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389109;
	bh=hdIx3HCVPNasjbCU/Hnvk5QY2qfASqyFBIc5KGCfv+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=neOOqFL9r25blqy8yK3wiLF3x2Z0/U83s0PMayrwNtAioLhx9KYhIOwwBhSYjpQ8l
	 LUOZycaWKqFDu9JtQmDm/2Q/TQGv2NZfNY4vgaXuUZLJ0spa+Wdx3Chc05AxJ+res4
	 +rBpEq4GV1dsI/fOgA7HM1EcnrCtBwXw4RXuCULg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0869/1059] net: dsa: b53: fix the SRAB grant timeout check
Date: Fri,  4 Dec 2026 19:06:40 +0900
Message-ID: <20261204100706.529572056@linuxfoundation.org>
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



