Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916897;
	b=dP62grBywFO+gf5KTGW6Rb1OUwHJTeXq71hPz/hB5lz2LTbwccGSRv9PZzhV/ZYDJcGI
	 5Sj4ch2aMMTBPjhI1UxL/JqWSOQA4RYpuL2Bbe64hy4MFOeNRTnPO9fEM7J6eTFxJ5MuT
	 8bYPO6M3oc4Hq4NE+n4uizQouXlo1YqYwWt3GSSw1O3wbYhuheUo899/F7vS/zmnEmJu4
	 gYX7fden+3T53AtlVsktGH+aMHTJXlWRfz+GHarukl0RYSEgicpHj6Tdxgouzvl4ReqwM
	 fZ3ZujAPo1jcv5fsz8B8lTm6DDvvrxThsvKWvQ1fegEWVl3mFAjNaFN8HXrn+Eq8fqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5C1FpmXMtrEIyshkD7jOe8KL6/zOoRw5HOibkQ0t5Rc=;
	b=UNhv5H8KtEh6rrzO/SudSerUhUCJ+PK8rcaZ4r/hTHE5+2hgwyZgs8ksUrRM7qO7TXKN
	 1ApQjnrBAr0/ZHfM/fMD48lACTe7cHvmvV09dJmAmRHI8Skl9M//whiMYrDgLpB2bl7Gu
	 Y/b4ZbHrAq8u+w7uojuNf9ij0D7A4SxKXzaulFVOvl/ASgoYaRLkuo+XVe1HgcNKXPspK
	 WUsUjnzKXwN28gGpjhEYIPbF1aCrOexyEP3JmtTMUzWL10aoant/wSrvofQlx6nhhWV/V
	 2J96wWRjCEGhqVvK51cdzR6t7Tn9Ab03bJBP1P9WuZN4QYzj+eQGoO6NVWjprVLNh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cm5wzxFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3A7606A31A;
	Thu, 10 Dec 2026 15:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cm5wzxFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8597A1F00936;
	Thu, 10 Dec 2026 15:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916897;
	bh=5C1FpmXMtrEIyshkD7jOe8KL6/zOoRw5HOibkQ0t5Rc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cm5wzxFCiAfKAWBtENWmLAZxiBFfLEJ7iS9YHumjrNQyLDpOSE7f/Rpuf+mnKf0nD
	 5gt7gTQKq2fjDfbYWTwd2NNzbc4Ze37JwTZ1hLBQRgl8crkH/cHwrkCagkeD7y0Djy
	 lo+0eUO8MFyQqQ40W5KY2cFihih1SRYHBAAoxPBQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Damiano Melotti <melotti@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 038/443] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Thu, 10 Dec 2026 14:34:01 +0100
Message-ID: <20261210134020.830782712@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 6ddf1c750857c66c25bf1e7d13b29bcfd06634f5 upstream.

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 69ba89a92a16e..2d886842b1cdc 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1931,7 +1931,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.53.0



