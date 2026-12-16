Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445132;
	b=SS0j8sCP2eQCczMhSoQiBuBhP1HoTtN5ywTmRFPzmbSDwCEG5e/oF7pq2EIgRnNQTCm2
	 5dsMIfo6WqVHf43VrxpXD/K+iSFd2voCC8CYqQp2IKJXbI8Lh6h865kI37Iu5AYtXl51s
	 LKEDDCj1LR0qEvkyI1HwONRviuy3T88OV3WiNirju7IjlpyIorw22M+wh3jvlagNICA70
	 d+pJOJS1HepFh/19d8sQgFSGmCTwBJp2p+AqpC2AgLNERHuTB481fvuQIaeb1M+0FwzMP
	 KNQeV0Bhuxm9LawpD/861NviVqoJ7HrMK0I/7a9moGz+HgdvNFevUA/MQy4DabOpRxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XYkqrbHtqB0QjjZHY2bufPsaqnUlgH510tm7dlLGIfQ=;
	b=ytkXRh7D6sVz3hoYDQxsKd55jDR8gwhgvCpxpaC/ZktAfHHMXt0cEOOz7+Vp2fZOmw1R
	 1K6YS8vhtFhuh145AzRC4KxstYRzyVWlZafijqPcYO9VbHQdAfSCdNN/OXbAfTfJVrr8M
	 7gElTK4ws7R4eUifAJEa7J/XGZQgQwc2qplffo+muhSprfgJKQNgJ0659T0XEX0/pLzQX
	 SN1gB8kj3KPpT4Vu9dAaOn47+Jgo1L1ayrKtc1rXIzmN/J18IgUPLL8miywIXkvRDmiP0
	 0cBtXiraUPF0kJflAPaD3oyZkW8Oih4nJAW6U5vJxJ8JumcySmHdiIJNOtOIiLhLK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lPDf9moI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878E7606A31D;
	Wed, 16 Dec 2026 18:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lPDf9moI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9D81F00936;
	Wed, 16 Dec 2026 18:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445132;
	bh=XYkqrbHtqB0QjjZHY2bufPsaqnUlgH510tm7dlLGIfQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lPDf9moI+1zjXfJqOwC5dTPYrKJR4JpO9gaqesV5prAwRW2Zehq0hrMPwSw/HRt8H
	 rDSjiOtoRrrVRLkH7R2uTH3ofSwu+m/IfW1yD5zEMyrbB1XUot4qNwgYpcMnf2SDyy
	 a6jKC5hWKKsYFW/v2ErYbVbMAqdSMuoz6EvINESQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 6.1 305/540] arm64: tegra: Override ethernet FIFO sizes on Tegra194
Date: Wed, 16 Dec 2026 15:49:22 +0100
Message-ID: <20261216145254.691050877@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -129,6 +129,9 @@
 			iommus = <&smmu TEGRA194_SID_EQOS>;
 			status = "disabled";
 
+			rx-fifo-depth = <36864>;
+			tx-fifo-depth = <36864>;
+
 			snps,write-requests = <1>;
 			snps,read-requests = <3>;
 			snps,burst-map = <0x7>;


