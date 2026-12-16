Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432916;
	b=0Mj32Qh+UNtfoMlbthCDQoiS9iMALxC2t66w6SaWIe9d0Ybl2aUBti3lNa74lwhesHol
	 fSfjLSPoa15zT4pnOu4sMXGbYSIs/E70A9Hsas376295JqSdgekdRZcOB+n1ug4GUW9UP
	 jLLI4FHHNoXsioq/ZZHmZs58S/PxpYOa/fLuzjP7Aln4olBw2Uuc3wsGe5cS/HACb2Qso
	 8iXxQxlM1CE/P9dySjRFM7axeG5EFrOPqOybmRUSBeOa88oTAPAU00KIoJ0GVhVeyw5aX
	 tzWzHhrSwH6RzkvqEHZMsOLEr1YGz6tjqigr6GPGFE3g1ZJgDH07apkL8Uq+BPdH5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YthgfmFnc6eqQ6PMo9VsHL06naDSIgwDDDn0FRLM+I=;
	b=ug/DD4fm/mDhUo1C1TCJ7ePhT65M3z0t5M+GbTXtJSYPqdDXFfeFTSHRsI3+6mjzbhyH
	 EdzpEJnTpbKXGOnU6x2D65yBVoYHUzCRxwokK19J1XS8uo1PRuA5bSDRMa1M3tWBQTOrL
	 NYGt5P1cwrH1jd47h11lB5slRuZdOPpsBa83gPiCc0xh/KHf1+LA/+3L0tpkqnhBH3HtQ
	 P4H4nLXJ2vaN+e7AdYc+WVV2pk+70hCSIndF8p8NnKc0HIZPY2x3MSX9jzLpWPgvb9RjG
	 QsKH5BrMPD9k7xvPACYR+/0k/V7Xxsvi9+LXasffVU8NRobSBhpXHuMxBF/9hLWFM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhpdz5xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4E3606A320;
	Wed, 16 Dec 2026 14:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhpdz5xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3038F1F00936;
	Wed, 16 Dec 2026 14:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432916;
	bh=/YthgfmFnc6eqQ6PMo9VsHL06naDSIgwDDDn0FRLM+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vhpdz5xuOXGF1CuMwCGBReG1oHfZdAKmVdumXqpVgSUYeC3K7ikLm74aEjMSJYPom
	 3cUa5g6fc5RjpfTFIAWKUbS5HWPJn7Zh1a8pHVj1NL9XJKQvOpcrSjwyvnUCzeCQIu
	 rizAqYMYQWstA3qnHLRsR2+uv+lIK0qdSBmEV4S8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianping Li <jianping.li@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0020/1124] arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map
Date: Wed, 16 Dec 2026 15:36:01 +0100
Message-ID: <20261216145343.213922408@linuxfoundation.org>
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

[ Upstream commit c5e78d1c30a53ca7130223c2c742c8840a8c9970 ]

The ADSP remote heap is declared as a reusable CMA pool. FastRPC
assigns the entire region to the DSP during probe without allocating
the pages from CMA. This allows movable HLOS allocations to use pages
within the region after HLOS access permissions have been revoked,
potentially causing synchronous external aborts.

Replace reusable with no-map to prevent the region from being reused
for normal kernel allocations and exclude it from the kernel's
standard memory mapping.

Fixes: 531ce288b6dd4 ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
Link: https://lore.kernel.org/all/20260619-sm8250-audio-v1-1-8a76e033e209@oss.qualcomm.com/
Signed-off-by: Jianping Li <jianping.li@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Link: https://patch.msgid.link/20261015071511.977-4-jianping.li@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 90f8b091634e9..66ad121852841 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -868,7 +868,7 @@ cdsp_secure_heap: memory@8bf00000 {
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



