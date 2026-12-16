Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432911;
	b=ys/kZAYNobEuqWMEuCMTVfS7kJoJ9Z8H0SRzvahaTB+qKBOVca/8V9JcWaC23sT1KnOk
	 PliiAUnL4oVuvndXeaZgT02Ij30J6UWG2o5f2DUW7Q+Ws2zyUFN4fKFqqu4L0a618IPiA
	 dzibrzPpLB/8iScoXNVvc9ZIU2xEWR+V0G14Ldkg76FCQEM1qTcALBacFbKhi4VkWaLQz
	 DmYI+u0YZKJRR3+AMA8XHS9yLdY3V9EuY5eWUoY4KrhRL8UeVDTjjhACtAGqz32NyX33R
	 i01zWLT16EIGsyrMvcxVdsInfZ7ES/0hvkzYOHTN0xg0mLFDGfZkEgcywml/mOCAjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zB9oZluoPhvHYFZYmC3mfSfybcf50ERz4mHgq7XsHhM=;
	b=uUZheDzGBiH/DOIzNFV4JKRs+mLBONowsjysFB3pU+jHTFHLuzrUepb8QGjwjGdkz118
	 sPZX4cGafy8HiGdbvwEChyDqGs0nZrAJtNtHCCeDWsBrk/n4mc+hmr9aY9SGc8zuf1V3D
	 v6Zqc2Hi0fr1F9PYs8G4cdPlf2DwnqOwU5fQyBSEN/bpqL17NM7IBGP04Xz35+0BwZEMl
	 FQ6C3hKV825tNqfqk8K81ZyqtLMfPlW7avgOzitgxdzqCeBG5w3zULFZYWh1Fzuo42ufE
	 mh4Mt2bcG8++ZzciMsRYYOrh0j23KWltZveRVfg2weNaAmSufu/Nyj+uffhndFtz0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vsEfy1bz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A756606A31D;
	Wed, 16 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vsEfy1bz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7F01F00936;
	Wed, 16 Dec 2026 14:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432911;
	bh=zB9oZluoPhvHYFZYmC3mfSfybcf50ERz4mHgq7XsHhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vsEfy1bzLt6dtyRCxSkiUT9a9l/XzmdiT9FwTzva4GTm3DmecRZEdoBXlok51Litm
	 zZkJPMn1kxnyYiq0jSBywAFpzN+XhjueNS5xGlGsu/S9cASqSOxWcraOxHv22PNWzL
	 /wpzuzmP92nTJ8I4zyHsagvI4EtkwlEixKP0aaNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianping Li <jianping.li@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0018/1124] arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map
Date: Wed, 16 Dec 2026 15:35:59 +0100
Message-ID: <20261216145343.166463930@linuxfoundation.org>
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

From: Jianping Li <jianping.li@oss.qualcomm.com>

[ Upstream commit 0848803d3508bcc5ebce717e049e3b0066059037 ]

The ADSP remote heap is declared as a reusable CMA pool. FastRPC
assigns the entire region to the DSP through qcom_scm_assign_mem()
during probe without allocating the pages from CMA. Consequently,
the pages remain available for movable HLOS allocations even after
HLOS access to the region has been revoked.

On Kodiak, a synchronous external abort was reported during storage
testing when the kernel accessed memory within the ADSP remote heap.
The faulting address was outside the HLOS stage-2 mapping.

Replace reusable with no-map to prevent the region from being reused
for normal kernel allocations and exclude it from the kernel's
standard memory mapping.

Fixes: 9d7d847ff1c50 ("arm64: dts: qcom: kodiak: avoid EFI overlap for ADSP remote heap")
Link: https://lore.kernel.org/all/20260423063502.484-1-jianping.li@oss.qualcomm.com/
Signed-off-by: Jianping Li <jianping.li@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Link: https://patch.msgid.link/20261015071511.977-2-jianping.li@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index f2da3706d5c88..d4a5b02965252 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -194,7 +194,7 @@ rmtfs_mem: rmtfs@9c900000 {
 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
 			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x80000000 0x0 0x80000000>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
-- 
2.53.0



