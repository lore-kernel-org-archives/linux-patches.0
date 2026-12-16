Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432908;
	b=KslNPt6US8aazscJRqO1yB4j8BpazkO6jmf41VOKYYuudpml1N9tLr0IZ1CasCjpifDB
	 ZCh8s6vg8sBCjl49gdFoLa0G5Gqob1o2Cq7G6VtGt94w+C3mqrA2r4ciINzML450YZUWs
	 Ie+jHnx02piVgfvPculZi1tGV3FnTGeOYwfDsu2HnsPiXL30fBMOF3TfBXZrPL0cSEsIB
	 FK4WW3cQLObbfbjie3Dw6a4ZtOp4yab9seAXgCbXx40kcCZnmSlPgCoH0c20uWhsPekJo
	 WWOB26Da6q+5Aa1IdKDN1bnZeUqdVAEjulbMFlwwE/CC5leZjcQL2rpmfNyujGtuXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EFUdcGL0+5nDMZphutlt6SH8ZFiHDECdUd34ep8d91s=;
	b=RyRcGc2AUWdDoWa2vqdl+7mmunK3tzFZojpxq+kdt5RVv6iaqFMQYI559sExCcZ8nD5g
	 EKynA5fJWHOr8d5ffUbUmwXuEKGn6+TZ2jdrReJyew0Xq+19XyVxK75kQ6y8i+Giz2TnN
	 usn1NBqBePfbIu69Il4mciInZ/3xLhJRE4HFqitzFCw7L37V1hKLs1H/RsxTrQ62hoCfS
	 5BfblY2P7M+/fwYl0vui5xm1Gg+xYxMnYw4g44WFgDYRTRTyU1a2xtOZNESdbO2wp+zcw
	 T/fom4IqTeb6iNoqtrWNee8+FFygRroTFtq/UMzJsvJGUjFJeaH/6CY0PBru0q4T84w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZbmJIuz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9564E606A31D;
	Wed, 16 Dec 2026 14:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZbmJIuz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEF31F00936;
	Wed, 16 Dec 2026 14:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432908;
	bh=EFUdcGL0+5nDMZphutlt6SH8ZFiHDECdUd34ep8d91s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZbmJIuz9W4KmNxHG3lp++506lXPvZQy2m/vRDkaGivggxeSYC1Dx0Labk6qRKdRUx
	 z5/ZGpEjEvSjkD5URHGLlFbwcCiXubsIsOjjq2O+WOieuHv0Km7/jzx7aVbP2gQDjH
	 dZsLJbCF09Vt5AOwCdGAnatTXX+bbUgVbKSDaAi8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Kelenyi <benjamin@wendy.sh>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Christopher Obbard <chris.obbard@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0017/1124] arm64: dts: qcom: agatti: Make the ADSP remote heap no-map
Date: Wed, 16 Dec 2026 15:35:58 +0100
Message-ID: <20261216145343.143421267@linuxfoundation.org>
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

From: Benjamin Kelenyi <benjamin@wendy.sh>

[ Upstream commit 689dfffc33af9f74cd42a69f948fb5ca7b5a44a5 ]

The ADSP remote heap is declared as a reusable CMA pool. The ADSP has no
IOMMU, so fastrpc hands the whole region to the DSP with
qcom_scm_assign_mem() when it probes, while CMA keeps lending the pool's
pages to movable allocations. Once memory runs low the kernel touches a
page the DSP now owns, and the board resets without an oops.

On an Arduino UNO Q (QRB2210, 4 GB), writing and reading back 3.5 GB
through the page cache resets the board within seconds. With fastrpc
blacklisted, or with the heap declared no-map, the same test passes
repeatedly.

Declare the heap no-map, so the kernel never uses it, as the other
platforms' remote heaps are.

Fixes: 3fbf3b85bf86 ("arm64: dts: qcom: agatti: Add memory-region for audio PD")
Link: https://lore.kernel.org/all/20260908070331.2189A1F00A3A@smtp.kernel.org/
Signed-off-by: Benjamin Kelenyi <benjamin@wendy.sh>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Link: https://patch.msgid.link/20261001085247.1897991-1-benjamin@wendy.sh
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/agatti.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/agatti.dtsi b/arch/arm64/boot/dts/qcom/agatti.dtsi
index d010ef7fdf8c8..05a13bee75f25 100644
--- a/arch/arm64/boot/dts/qcom/agatti.dtsi
+++ b/arch/arm64/boot/dts/qcom/agatti.dtsi
@@ -385,7 +385,7 @@ rmtfs_mem: memory@89b01000 {
 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
 			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x0 0x1 0x0>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
-- 
2.53.0



