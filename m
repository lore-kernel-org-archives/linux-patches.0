Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440316;
	b=OI3tnOOYOpujFfihbuKofyOo1QdO8apOCDAEXr1sMNF9N4r8RuSGz9LCVCgmXYIWBrMc
	 dV83b4L3Lc+1/F87jA9sS8YhISQQv6s4tvSQz5FBVeOkoMlwHW/Yl1PGXoaEZ9Amk+ebT
	 1saCrUtxlkZQgsuH8VoMZzDc92law8jCh8RYGxhcX1lJK53VI33gZJR3isoPe6iFyb9Tg
	 qgh0gdHLLcaxbOrGDrGOfv+dngGZLVoQxl1Y91nesJNXXCMeWAV08QQNAf1Z9fk5rlEsj
	 o0PuiaMkoywBxdsAmtqX2kGyB2BtH1EcTSZW8DxZxOJ53skJh/oBKSEdQ63OiZFEabQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EWVtA1B2UxZ4QEgOV+BvqFV64V1+rQ5wZjurLBIpbNo=;
	b=V1mM0P5BnCaIUwGhi8oftQ+OHAGyY1oZtZ5lQtimejpk6LOFqYXOozjsj9ayHhVEGuPb
	 MMY+vDYk56+rpVInITpuiGBD0oUSAuYDMl2nq4XBbjIrHikxIdfuTvq7mUsSqogdOImFn
	 1vkMN4+v4SaPvQth7+3RnOue1qQVJVPy5Nw0nv41CKUCXpMUebXiaK6NGdk0CiftmsnXr
	 IRhrxG+40htjHeEyINAO960k4StypsJI64eDlWC/etgwi4OTXIKlwtL5wWSo8iG5VNPSE
	 tog9rqD7P4u2lRhQsLi/6K99Gr0TvAlzi4vDbzrLpUKgDLpU07m90ejTyUmdt5OllzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A8Jozqt0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076EA606A326;
	Wed, 16 Dec 2026 16:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A8Jozqt0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF721F0156B;
	Wed, 16 Dec 2026 16:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440315;
	bh=EWVtA1B2UxZ4QEgOV+BvqFV64V1+rQ5wZjurLBIpbNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8Jozqt0Am3J+B+z4uZmQ44kYzqTgD2PABtI8+BafbNCaRhCAxjDPMaWVIRCiJ708
	 jYCZnUgFoz2PYeArwtiTUd/h/ckJ1Al2a0NBjNQiAIhJ2QXFM7F/n1VCKNBWVbe+bj
	 3mhEAjzbTciY8UfwcgY9g+/1IXFWMYs0H85wB9GI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Kreimer <algonell@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 026/747] net: hinic: Fix typo in dev_err message
Date: Wed, 16 Dec 2026 15:41:36 +0100
Message-ID: <20261216145306.259910926@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrew Kreimer <algonell@gmail.com>

[ Upstream commit 6bb6ab852c19442285c50874954da454ae60c6c3 ]

There is a typo in dev_err message: fliter -> filter.
Fix it via codespell.

Signed-off-by: Andrew Kreimer <algonell@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20241209124804.9789-1-algonell@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: c712df600d05 ("net: hinic: Don't fail probe when firmware lacks rx-vlan-filter")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/huawei/hinic/hinic_port.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_port.c b/drivers/net/ethernet/huawei/hinic/hinic_port.c
index f81a43d2cdfcd..486fb0e20beff 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_port.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_port.c
@@ -469,7 +469,7 @@ int hinic_set_vlan_fliter(struct hinic_dev *nic_dev, u32 en)
 		err = HINIC_MGMT_CMD_UNSUPPORTED;
 	} else if (err || !out_size || vlan_filter.status) {
 		dev_err(&pdev->dev,
-			"Failed to set vlan fliter, err: %d, status: 0x%x, out size: 0x%x\n",
+			"Failed to set vlan filter, err: %d, status: 0x%x, out size: 0x%x\n",
 			err, vlan_filter.status, out_size);
 		err = -EINVAL;
 	}
-- 
2.53.0



