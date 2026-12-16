Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432906;
	b=ldVg5uB8Smrf790FLpV9rUcxVgQnf8o8y/I4NmpFUfDliUpqovBSMCCxCoTtPg1AxDod
	 8NC713cYGXN1bGrmlXQ8MxqQQbBHMjwBt4j/yK0zihN0KI8SxSKFbw0MeHLeTYlccc7lN
	 x/p4UHlPmFg+5HJrhDIobYtq2FuKMz94BVbPsl51unMjJkeqMwS+H7QkX5SptRMPL0hqP
	 R3c/IgmAYtkl7DNAkaVARFNnksIc76k+MWvHiUPm+RSzCmGW9pmwG6NqYY0ib5zBKBoXg
	 bxPHlqxS+EpQnqXc3nFNMn6H8XRDOr99zi1g0VfJBndxZo4eNEy49wxFnvDoQbUZa0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TETMtwXbFB/L0gaarnq8gaawfQ6/alQLqlZ0Ryzv95o=;
	b=4q/YZvHmVCTMQ+X7lBYn4KDIgPnSaRvDt73ywMqqQsbs/iK83nPUe4QbpYtBxZXHurWC
	 iBZ4TMF/Db08Da6sQ4f1trTlN+xyBihhSXtj6RGdHM/PI1ikvrMpXe5ICXd7DH9UxjB2d
	 RpM7vRVwZiCehGinAgrXLwdrnW0s2rtEZAElWwgl2Yy7Hk3J3gdFVYQbtCSriU9wEQUjk
	 woqwdN1LRN//Ay8gPuBTenE8o2iOp9++41H2/OFn/PslVHzIA+6+aCOjSo0cPss+/46eK
	 RpJzHZg+3OSEiAjiQe94vF7E5INhHShIF180jY6xDlqQ5HlhZ5LY6zi/AM0kk0DpOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2sHO5kXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B9B606A31D;
	Wed, 16 Dec 2026 14:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2sHO5kXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F651F01562;
	Wed, 16 Dec 2026 14:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432905;
	bh=TETMtwXbFB/L0gaarnq8gaawfQ6/alQLqlZ0Ryzv95o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2sHO5kXgIAEYjJR3mruRPTcwoAtn1FG8JHceia1U14/8epCWij1m27m9Vosz05QAi
	 l/npGt13SCCSh9pVrKFmgxzmsQBjWipUWWfXSBchH9cOb9kXufvdnlxAopAV1zTElP
	 GNO09kekf9Yovy+MEIptUn1hrDPjcsTi+ldwBbpA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianping Li <jianping.li@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0016/1124] arm64: dts: qcom: talos: Make the ADSP remote heap no-map
Date: Wed, 16 Dec 2026 15:35:57 +0100
Message-ID: <20261216145343.119007126@linuxfoundation.org>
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

[ Upstream commit 99c8bf54fb62f458b4bd69fc7b42c6d344d16758 ]

The ADSP remote heap is declared as a reusable CMA pool. FastRPC
assigns the entire region to the DSP through qcom_scm_assign_mem()
during probe without allocating the pages from CMA. Consequently,
the pages remain available for movable HLOS allocations even after
HLOS access to the region has been revoked.

On Talos, GPU stress testing triggers a synchronous external abort
when zram accesses pages within the ADSP remote heap.

Replace reusable with no-map to prevent the region from being reused
for normal kernel allocations and exclude it from the kernel's
standard memory mapping.

Fixes: b0b51a5f1911f ("arm64: dts: qcom: talos: Add memory-region for audio PD")
Link: https://lore.kernel.org/all/20260424-talosaudio-v3-1-9e2ad5d78a2e@oss.qualcomm.com/
Signed-off-by: Jianping Li <jianping.li@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Link: https://patch.msgid.link/20261014083820.468-1-jianping.li@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index eedfdce3c479e..163c14971374c 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -683,7 +683,7 @@ pil_gpu_mem: pil-gpu@97715000 {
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



