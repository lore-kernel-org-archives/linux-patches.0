Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914627;
	b=f5QoI2juwbIxiMKsVQ0TvnEnB8H1wrh/UplCs2DQk+gXkyzW81ICd4Ej/OzLHvwoytDV
	 rzIpakQ7k47mMYEMZahLeDUHeHxvV4yxd3gGBBPv8E+SIWuhcDSTz4pRw6hov0pHGxLID
	 P5LoEHi5Gk5pXQimZrjHq8zFc2a0znchOnSAX+3bUvP4svrJGiMm3Yy9n5LZr+n7Zt90m
	 n/Sn28pAJIgFQSbXn3mAnNP5IjcCLkt1SpYLdd98lC6gr22TjNW2JbQ6EYQJWrw16kNFn
	 daXRYrIdDOrsBT5msO4ba+BMJYPX7mKjT7OaeYJeea0SvYtb4OapzFF+Zy/LHAtxTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yh3sDKmkW+XabZCOMriCCQWAZpCUjooYKiKu4VQrhzM=;
	b=v9Vvm/K3Q4Y3J8eVCOSPy6NYO678anh5/gw2emTKXY4DurnyEkF33suKgKm5gYszADC+
	 igD3HTiGeOeEm+Tqd+CMLx/P9d7BjQABHP2KpNwcAgsObAhdlFQu6OZIUtddqp2wgWqh9
	 BIOcFMmBgG6277A/FBG281CW3/MsEdR4MPHj+JYuP5siJXWhOutFicuGDeimPy3IcG4En
	 kk39TPF3iGCmpNp43da1H4xHPh0vqBn4Jh43bkuI2BhFPhiV61C/G7sPJ33+CoRYa8yDs
	 CR6uEont9kFb5UmxcFrONAf+qZtIjJ8VVsEQlR97SYyaGwsf3PxDd6DoGnRzVEtZLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=syxmeleY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9DD606A31A;
	Thu, 10 Dec 2026 14:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=syxmeleY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813D21F0092B;
	Thu, 10 Dec 2026 14:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914627;
	bh=yh3sDKmkW+XabZCOMriCCQWAZpCUjooYKiKu4VQrhzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=syxmeleYzU+ojoIhPnRYNPRyA0HrUKuawlky0R4pTdy07TAHs52/mwD21RBAwd4Of
	 o1938oV4ADUWZZBhObCgAJMWgW8q79HxgaYf3XjnofHzUX7Qn4kD2pDgT7YfFeBCCK
	 kDCcI5CPaBjFfX6oFQUiuSeFGsxpBtKWnM71y+5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 308/592] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Thu, 10 Dec 2026 14:36:19 +0100
Message-ID: <20261210134040.235085324@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit d647c9807cc0b0d3ae6fc4258ee473bb326603a7 ]

nvme_set_temp_thresh() calls millicelsius_to_kelvin() before clamping
the value. From reading the code, an input close to LONG_MAX
overflows in that conversion, so the clamp then programs 0 K instead
of the maximum.

Clamp the millidegree input before converting it.

Fixes: 52deba0f02a9 ("nvme: hwmon: provide temperature min and max values for each sensor")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/hwmon.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/hwmon.c b/drivers/nvme/host/hwmon.c
index 89a1a1043d63b..4c8319c3dcf44 100644
--- a/drivers/nvme/host/hwmon.c
+++ b/drivers/nvme/host/hwmon.c
@@ -43,6 +43,8 @@ static int nvme_set_temp_thresh(struct nvme_ctrl *ctrl, int sensor, bool under,
 	unsigned int threshold = sensor << NVME_TEMP_THRESH_SELECT_SHIFT;
 	int ret;
 
+	temp = clamp_val(temp, ABSOLUTE_ZERO_MILLICELSIUS,
+			 kelvin_to_millicelsius(NVME_TEMP_THRESH_MASK));
 	temp = millicelsius_to_kelvin(temp);
 	threshold |= clamp_val(temp, 0, NVME_TEMP_THRESH_MASK);
 
-- 
2.53.0



