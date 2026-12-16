Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443313;
	b=XvlQ5n5nKHp9uQHb0i1plTmgnyMR+2VbJtHHP/v5XJgNMUwWpDWErNEwNNJ59yqVXaY7
	 4Zv/izvFpKNhkGo1/uSMJxg+xIjW1gFaDJ/1+2h5+9q+nvdLHDG1v/GFS4ekehN9y+AXY
	 ZNrHDcdYRX0phFYVLjD7oH1ODKgoMo1OqF89FnULFv0OGbfvtlfCqmaOAuJQK/dF1bcwm
	 wlob4/x9GC8nSsWYTIoeyfixolD5ENUVITAwkWZlXk/DvGq5ifZ+FDB+ZdeCW5hwZmLjI
	 8pp4vMPgRuO8WGG6iZ/8d9OJKhlOXJ/vsB8rWF031A/vj/3asCxcIZHnbNsMYsRkWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmIzrPNr0n6X3teUOIcbRCusv6uYZU8WY8NK+n2Omec=;
	b=fxNGSuzseAyZ5a/tzibKaGd1JBXhGcAHU4v3lgBVmcUARaUU+S7gnaFe57UU5KD83Hlb
	 xzIDD63BJyJNYrJ7Y9ZqMu97vtAYlQrnYv90Dx0oK+cwBSHd6+qD9GT2/HdYR4nxgI9xZ
	 bBBiwlYDIVIAcEtRuJL6KT9Bphun0trBPy4J6zIlhTYy41/21Vgn9YclG6k0NKVLOUUZV
	 HU0mSkt1APWJKMs8vX+vFdZYOsveZxoja8/lg5wN1m4BVcFIuwtKlondiiqJwTMVRZvPl
	 V1ClMRhwB3J6wcDTybMaQ+0WwoimXs4+6TZ7TQ2xEAeJkIEEZlh9ctPGG1Lme8tNb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdBhPLB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0136C606A31D;
	Wed, 16 Dec 2026 17:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdBhPLB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567821F00936;
	Wed, 16 Dec 2026 17:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443312;
	bh=mmIzrPNr0n6X3teUOIcbRCusv6uYZU8WY8NK+n2Omec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xdBhPLB+fMAE5i2Fxivm4yW/zdD/0CgDGeDW9WyLDVES9KhGkhsIvQyh/wnpCrJY8
	 Q7jisDx3PUGALmiW3GQabGrq1iLRxM7ozvrtLo5OuPHnJtvvFaqRArBIBdna30anMB
	 gB7cRx278fxCCvrHtfWYG0a7S02zH6mEL5ZXkPXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 6.6 341/631] arm64: tegra: Override ethernet FIFO sizes on Tegra194
Date: Wed, 16 Dec 2026 15:48:37 +0100
Message-ID: <20261216145303.173618172@linuxfoundation.org>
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


