Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435062;
	b=cSbCY/M1JpybKeft7cBREK0juDW1k4G2qqZ00oflm6CkbkB7Y13TMzZryyuVvbek7urM
	 wI4ZwmO3kF4LzkxmOSnUo7Iyl4HewnNYz2v3VFvV977FbU6aasq1azSEc5ikdZGbcRE8h
	 31g/rsqZa7KsGCVc8AOJ8eoTnnfxSAt/PppUm9BLqqoX8NhnypWxWE0AROTFBE0255Cmm
	 LM2E7KkWc/+0AShHJQBhxVJ3Fo1fWLYyb3xL2owLvvdr/lm++aEbC/hOWfEs1iEn4Oj4T
	 Kh4EJl764UmeXz2fqfF5j6onPsaoOnd6e2GVWbP9o8CdGaUOLtujlawiZ6bKPNPXdrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wINsmiAjY9oDweD1upc9ncP3vMOQrQv4f97sQaWGaBg=;
	b=PXpSCOBxFe/o07/wbjCCNVvJM+57xsA3zDrkOnM0HQEBV1ixehJxLcZGhHreRZUR0hAD
	 Srs0rSXfN4JWfH2MRKENYdwv6+/JMp8MEH69RN6iA4mPWtIuWwXsofpArQZUxdDzxaddu
	 vbTEN6WDulBsH4q7Ee7a9aj/TtfkUN35XHGcdKFTZ+LWlR2O8nLhFCkVxKosd1lZrzXXA
	 +8jaxsb9WVjDmjR10So0U/W8X0sgHibVwD0NvL2ZjsqI+Il9WSeTkdjnTZ7VflOGuUp5+
	 SPZtylSt0blQJle9/k1eG4LS4Ic0c8WJ4m38AoSibX0xOysoOR/QQHB/tLEe1JqsTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2nuLSC8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ED3606A31D;
	Wed, 16 Dec 2026 15:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2nuLSC8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A4B1F00936;
	Wed, 16 Dec 2026 15:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435062;
	bh=wINsmiAjY9oDweD1upc9ncP3vMOQrQv4f97sQaWGaBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2nuLSC8XxhJ+ZF0A2VQkM0+vSPNKz1IsXhz1ZuKx38Ph9hThLpRrV/qI3+UXe0tMU
	 IoZHax3r5GJXeJ/UN4HMnkVmK/XMN2ZRtyhb51Oqq949vJkRCKiIo5UEvfZjE0Jl+F
	 LvwrcnbYgmyeJWpLW8JtBMFqFbx3/VxpL8TzVHBQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 7.3 0565/1124] arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Tegra210
Date: Wed, 16 Dec 2026 15:45:06 +0100
Message-ID: <20261216145356.696820769@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Mikko Perttunen <mperttunen@nvidia.com>

commit 4521950c3ce2d0370f442eba8d5ee3316991856a upstream.

According to the TRM, on Tegra210 the NVDEC unit is split into the NVJPG
and NVDEC power domains, and the NVJPG domain has to be powered on
whenever the NVDEC domain is powered on.

Fix this by modeling the NVDEC domain as a subdomain of NVJPG. This
fixes the system resetting when attempting to boot NVDEC.

This commit also requires a change to the PMC driver:

  "soc/tegra: pmc: Support nested PMC power domains".

Without it, the PMC driver fails to find the parent while still
registering powergates and defers its probe indefinitely.

Fixes: 961e69a5dc78 ("arm64: tegra: Enable NVDEC and NVENC on Tegra210")
Cc: stable@vger.kernel.org
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/20261015-b4-t210-pd_nvdec-nesting-v1-2-39a36b622eac@nvidia.com
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/boot/dts/nvidia/tegra210.dtsi |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/arm64/boot/dts/nvidia/tegra210.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra210.dtsi
@@ -935,6 +935,7 @@
 			pd_nvdec: nvdec {
 				clocks = <&tegra_car TEGRA210_CLK_NVDEC>;
 				resets = <&tegra_car 194>;
+				power-domains = <&pd_nvjpg>;
 				#power-domain-cells = <0>;
 			};
 


