Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432919;
	b=xlJRRcxE/gD56ej/yBjszedr6sg5CWxlebf16LTv9ZIdKAVY8GHHpYvqVRgfPv0jpC3q
	 v5301RPHum8dgAtiMq8OYB+Eju56Zo5zBaePkbnmRfYo56p49b9iKFdJANKQpTh5VxFG0
	 QTlYy9dUcwD9pr1ZB7M/XOx9AVerXjo3/1ey0gtNMvYGZiD42wQn4Ja2TCEFJ/k6PVVAY
	 GVwukhr7OwVWg6og68FDwH8jcpehJD2iVdERflXSik9tsu7XQ9bIfgjWiU5a6xhz0uczp
	 +3p1gyWQ5fneR2zVjXFSW9bKFznb4g/88vhhwL4XoHAr1oTD4dkXtFsQfAlriixbNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y8TRve/YYrE2ql9P9ApHKTkppRxpkFYMlGNjQIyY1VY=;
	b=07E+OBHMTCRQ07x4P/DcmGHlR5c2wsXuVi73DLPwhq2Ah4eXwxxLFrs3HcQzxCg6ikgL
	 pAfCCFJDOxyeDCOxcB22ZajCQ8grZNI5uy3e3WsXTSUrH0p7VNy8oWtcnyPHcgm3+wKBM
	 fGToUrvRFMD3PsknYSu1dQbY8LAEBZDyHuC4Q4tLgDwl4eqglbXMM2m1bm0FVlToj+sFA
	 ht7oQ3QeRU5Q5OJWHnH6mFwydaa0WDWed3uEVlL1cVZt7pNeI9jzSeX7RSdho5C2vhpZ0
	 hOq8fzAglzDJFN9Sppj85OafBwDfEuFHwSrbhwW7r6eXlIu1fWtvTfKWtQbw0A6ba7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o3tZ8UCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8B2606A31D;
	Wed, 16 Dec 2026 14:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o3tZ8UCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FF31F00936;
	Wed, 16 Dec 2026 14:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432919;
	bh=Y8TRve/YYrE2ql9P9ApHKTkppRxpkFYMlGNjQIyY1VY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o3tZ8UCKsXgyZwsj2//XaTrJsKNp3xPHy6hgD8es0ZY4pCCLzbXvPlAkPW+hDYovC
	 xeS8ZjpN9sfXzlVbsRWjRHYMrMWtt/YsfNwBqct7Cr6sSMqtjU3c0/5OHTgCR6kUIm
	 kxlD61b6nSSl7XW7/WoJ8YrP2QaBDYPTXFUvd1rg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianping Li <jianping.li@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0021/1124] arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map
Date: Wed, 16 Dec 2026 15:36:02 +0100
Message-ID: <20261216145343.237573505@linuxfoundation.org>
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

[ Upstream commit 730aae8cf388064ea5ff8df5293019f53a7422dc ]

The ADSP remote heap is declared as a reusable shared DMA pool.
Allowing the kernel to reuse this region is incompatible with handing
the entire region over to the DSP, as HLOS allocations may access
pages for which HLOS no longer has access permissions.

The same configuration has caused synchronous external aborts on
other platforms when the kernel accesses pages within the ADSP remote
heap.

Replace reusable with no-map to keep the region reserved for the DSP
and exclude it from the kernel's standard memory mapping.

Fixes: 0bcf9ca23a873 ("arm64: dts: qcom: sm8750: add memory node for adsp fastrpc")
Link: https://lore.kernel.org/all/20251209-sm8750-fastrpc-adsp-v3-1-ccfff49a8af9@linaro.org/
Signed-off-by: Jianping Li <jianping.li@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Link: https://patch.msgid.link/20261015071511.977-5-jianping.li@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index dd738d13df8e0..ad71d30377c70 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -560,7 +560,7 @@ adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
 			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0xc00000>;
-			reusable;
+			no-map;
 		};
 	};
 
-- 
2.53.0



