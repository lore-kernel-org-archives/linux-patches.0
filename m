Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870133;
	b=BqAxs66fafPyBvH/tuQjWNdtzpNN7zeOHrsShzPyUUKXTDwjAdTF+VqdH7rjZpR1WaxL
	 j/23RF61kZ2It34ycQevVfeTMQG3woM/+SobEdOtc93XedurDGV64/5qWJCooIXkxSqnj
	 eKRlp/lSVNEw5lxDuzsGh7uNDxUnwsxSBa5W1k6/4KlFTH6Jg23YOnslG+LPQMSx7Uh5R
	 zPly5T2o3wsRLLa92HaVhwhsUz977eKSIKFWB9CYWVzcPybTN5AlRuHeNuXEC7V68ZA8W
	 DTl6Sf9VELoNmNx5vuLFOeYVyA0uTrNiv12ihN3wEFdLoVVdkyUcSo6/tr5qCw/fvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P1BjKQio/NMMVRllQixxHszY6DcCIrm6h3gRbH7r/x8=;
	b=xCqP/XkQC6DM9nubyW/uhq0gZFMgcXUd9Ic4GUxR6ScO2mhiDIo3tgq1EvlRFTug6p49
	 680de1EZgj6Jg9+xMqV4xW0TxD9Odl0lAmkFJjBKzoRd3V5vpZlbvLqpNzZTi696akkqJ
	 3D3h7iPTK8B7iVYabQ/lOmY3ppG1PnqZthKy2WI+yn5bHlAZJVMi829U3Y5sQhW1Ft5Fi
	 4LTHiaFEuAYDsa2h5ZEZxlPHysY9bYWMop5D9pmaUhPcPyx02FKuFSz9/MfS7UY32OAdd
	 Xx5uWLy8m//2SMU5l1tNjyaQ7IVMfA6QK79QnVnN0bKfY6FN0TDmU0zIFOAtzdWd3eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MBwQfTLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B68606A31A;
	Mon, 21 Dec 2026 16:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MBwQfTLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20B451F000D9;
	Mon, 21 Dec 2026 16:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870132;
	bh=P1BjKQio/NMMVRllQixxHszY6DcCIrm6h3gRbH7r/x8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MBwQfTLx+mVfh3Pw1XKFp+Xr/IYNMDib3a7g6vvilOinesAIPjV3anCMSTISq05oa
	 OKm1bZL1J/Evlv0FlJoitAyD7l4PI+HUc5G9HIbeUiXcXdMGOUTL6HHqoa20YsitlZ
	 Cp8QKZDv8kPN8vNusdlR/CUL8NXGG6AIDB8d75Bg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alastair DSilva <alastair@d-silva.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 312/336] pmdomain: sunxi: pck600: Initialize pd->pck in probe
Date: Mon, 21 Dec 2026 16:54:13 +0100
Message-ID: <20261221155110.634286401@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Alastair D'Silva <alastair@d-silva.org>

[ Upstream commit 1f72ce5236bebb40366627962874512e1338e4ff ]

sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.

Assign pd->pck = pck during probe.

Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PCK-600 power controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -172,6 +172,7 @@ static int sunxi_pck600_probe(struct pla
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
 		pd->genpd.flags = pd_desc->flags;
+		pd->pck = pck;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);


