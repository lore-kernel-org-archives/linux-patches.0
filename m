Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441444;
	b=0Flb6X68d2N+9AqCIdu4OAXu39L4QWns1vT5IrK8VvGJ+7dYApz96lDdx78Zl1z14UU2
	 b0CJvy3yzJWaeiTI5x8t/WL5mAJnitIQoJi86yfLCn3xlm8oZasrjqinW7gdKpimIglPq
	 hds6Z0Iokpf5vwf3y0ew0+Z82uGoSRMwe168M2utNlOZBOBwdnW+M35uLO8+K1y05UX5Z
	 /3kalhOtrd67o+lLM3s0/aERLi4GQxBqs4VtGUNuwqNpcYI6m7RBOZ9mKhgYzvZtWFDpN
	 Rhva0UWF/PteMk1zgCnocp8qu31JDpYhHAZXy1OQrow+eLk3q4cqTc4a9KBE9m0kCdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o7Eq7vUnnMVgE8H7RdmLQFRMZcdgJgamWJXPcI2CmPk=;
	b=GIX8M5QVXI9H7QARuxZS0jdST1kqbOIiIQgpgv+rmMHvUDU3ED8+aPfLDTbIK+VNi8qh
	 ScQKWICu/4ES8MGzumqWGnJ+qwPBlDvzhnR7iik9/nzbEb9HHlnURfL4GxgJtkw0AHYJ3
	 Sl9J/DsbLg7wLDqkr9H0IemsVMSk9uZmkCGxTuOLejE1ftsRd/7RGBMx8FEnWI9lv4PxE
	 +Ts5YA6HI0JqxIq3BSJ4fuUcLQHYg3UaFCmuSqTCOyGzD0NLCds9pWrSGXZomKwczYzp8
	 VH3ZR3fKs2GjUgYAT+++HUy0+ZyvHrgbEWU2zx4RAUztVnJNDYXc276QzG9ELScUsQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iXBhRRnR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F055D606A322;
	Wed, 16 Dec 2026 17:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iXBhRRnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478BC1F01565;
	Wed, 16 Dec 2026 17:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441443;
	bh=o7Eq7vUnnMVgE8H7RdmLQFRMZcdgJgamWJXPcI2CmPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXBhRRnReMcfxkG9w01KU7NXW5VVjm8eK5PZ8u4heFChAX/8xutBTSOmvLlPreeCj
	 k1CUoIrreDBQYwEGThoJKZSb1it3h2yOzzVd/GOy53QqM1a3bqRcOHZdJC4AuVrq5A
	 AqAQbQGXpb8GfKqvboFVAZngJiyd82b+PYARKYHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 6.12 424/747] arm64: tegra: Override ethernet FIFO sizes on Tegra194
Date: Wed, 16 Dec 2026 15:48:14 +0100
Message-ID: <20261216145317.489088368@linuxfoundation.org>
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

From: Mikko Perttunen <mperttunen@nvidia.com>

commit 8ba5d858f3477d70ac5da09b7b887e79f5fa6cea upstream.

The eqos ethernet device on Tegra194 has 36KiB of each of RX and TX FIFO
memory. The hardware registers that report the sizes to the driver only
work in powers of two, and are rounding up to 64KiB, causing
intermittent network hangs.

Fix this by overriding the FIFO sizes to 36KiB here in the device tree.

Fixes: f89b58ce71a9 ("arm64: tegra: Add ethernet controller on Tegra194")
Cc: stable@vger.kernel.org
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/boot/dts/nvidia/tegra194.dtsi |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/arm64/boot/dts/nvidia/tegra194.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra194.dtsi
@@ -159,6 +159,9 @@
 			iommus = <&smmu TEGRA194_SID_EQOS>;
 			status = "disabled";
 
+			rx-fifo-depth = <36864>;
+			tx-fifo-depth = <36864>;
+
 			snps,write-requests = <1>;
 			snps,read-requests = <3>;
 			snps,burst-map = <0x7>;


