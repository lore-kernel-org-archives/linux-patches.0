Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442405;
	b=pzve/EkhOWEmoucAqgMMBm0Hy4tIM0MUfLmHyqXEkYjOs7jBIl+nxdpOKm/6xl+HXJsO
	 zX5xsPcHDZf+OixB/6nO/HYW/l4aBVbF9KHPuXLbAkUyLXPFQmkXh9mlXsE2WqHUczIGh
	 LqHGZF54TQ3fHRudYxiWknQc3q4Z1XNCWBF0TII6BO3rKB9JjAFdXql3OK2+f1kBN+stJ
	 NaxZldJ0yPsqdOfLXPlaS+GB3AZaW9P4e1d6RRbZgy1+oxLVVUzHF9DHybSq8hurSmkKb
	 ZTHwHo2+8UiApT/y1UdIYlQPOat+FxxgATFYJHIGOKgecsTYj0WVI7NUuYWfQKMwDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MYDUQieESVkx8HLswTxJ86K/c6dF9M9+LPqqn9+QUDo=;
	b=Bap51wDqbDjzql2/NrWRnaDrESbvziO2qG5V7kxn509FBlrLWudylOKlKNMFoF6kGIo7
	 h/5xG7GDcnzo89RuErwdrrkr04KmlFIW/kTKW4nG1iJF/rkC2c/ojhCarAz9AIGVsK3Ic
	 6OF0WsR9aur1QEM9gBbC1a4rR5o+y0OyG0G81/3YVyrRT+uz3a9R5xi92E2TnZAnVSfey
	 U2ZaVanH6jisaTE5kV4KYu45IeXMoRLqAPvbjaBW/wIL4zIHbAtImREMOSlWw8MO4WWjR
	 GJP5q+6FYnEsSyLUo0dtpw1Eceq90WpaGRvcPaF1Dc3JfVJyZRtzuQFQCd7ylzaOBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kPhv5T2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63524606A31D;
	Wed, 16 Dec 2026 17:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kPhv5T2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC071F00936;
	Wed, 16 Dec 2026 17:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442405;
	bh=MYDUQieESVkx8HLswTxJ86K/c6dF9M9+LPqqn9+QUDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kPhv5T2C5Yf4CUg3AIrskLi+vm1BfTIlSQVoxhDC4nwhho3eZcQCZv0bPkxEhnmOO
	 SxnIO8ZhwW1QMeaookLYbEXCljTmK0Bqvj0AqE6i/HVHvtJG5q3XqPQE6tMVbeKsKH
	 0sQOkcYK5H335cgg0xqFyixugUWStaP+Rn5Ij6rE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Kreimer <algonell@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 024/631] net: hinic: Fix typo in dev_err message
Date: Wed, 16 Dec 2026 15:43:20 +0100
Message-ID: <20261216145254.550558415@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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



