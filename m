Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382061;
	b=cu88mKINsqTp30LTp8bebWKINtuQ0WwfusyuRyOzLbjPkq1P9DgX8GSStB1N+DrOMvlm
	 1sHJLzRwsvGcmBIt5GXjnTw5InHwKZmwyHZ0zX1kE8wn8FvRWZwdCuY8s0A5CFlQN3bsE
	 hUZz98bw4k4Hp/wmRylds64/xBEi5/oZUNyWeNtNtXDDhGDFy6amKXss4RISSXgIsw5u/
	 Jf9hJu6DMa2jdXnccyDXoHZ2wFeORFI6bUcJJZtBoRYXbLqwzrqOGdRe6IUVhaQ4pFRfq
	 aOLFWCQf1Q54Zy/+tzqc3uhQ61ouO+be/PJRpzhBG2m95kTvtuoDNJhyaiHJw4GU45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=imtqi63IDqkAdIjpgyjpVnzuRE5Md7SJqd1EZDoqCQI=;
	b=xJ0cWmj2VUx+sXOnFTyySMOfRISaQQaBZoKRF8FHTPQUI+HZhXktpV3190RHstTwdjUa
	 VzyXOM1PqMggwjbaUF5soXhTEsHd680PRFR6q9pdZsWzVv5Ddks2bc+WNMw5RRyIxxH2P
	 hgz2rRSIhg+sSVidGObOQp1IG5CKbAL6hVcaIsoUquWU3JAlhrkOeWa1wLPblWZU2sRyk
	 NVftoXxpNVvpjHzr+VKgolQhgGIAdcD44aNr4HsyI158wuKPOpaYKURQUysCfd31fvE87
	 FN0iB8rTeEqQNXDiBPlZdLIbxuPRQSGIg5/REZCbAMUyKCTSeqlPdGYkThsOixsc+Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="C/vYoX3d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E35606A32C;
	Fri,  4 Dec 2026 11:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C/vYoX3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2FA1F000C2;
	Fri,  4 Dec 2026 11:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382060;
	bh=imtqi63IDqkAdIjpgyjpVnzuRE5Md7SJqd1EZDoqCQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C/vYoX3d8T1Bu6Q9xVkN0WK0icPDCLCGbKIppC7aH8BPFDP6ACvfNnw52jmkPnvHa
	 YokxJnsPAboEQmUKnrXR7g4UBP/5jxtgBg0l0F8RpQi4lZ9bspvGnNbTBZn+pIC7x9
	 0aknaoDhwpgZvFUJXQkhy7h41FzvnQJXtxPkN/Dk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 274/703] arm64: dts: st: mark STM32MP23 timer as stopping in suspend
Date: Fri,  4 Dec 2026 19:02:53 +0900
Message-ID: <20261204100635.066951803@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Patrick Delaunay <patrick.delaunay@foss.st.com>

[ Upstream commit 9eb9bea92c7ea2a8886eeab01cdfe4365bee0328 ]

The generic ARM timer, based on STGEN, stops ticking in low-power
states such as Stop1. Replace the always-on property with
arm,no-tick-in-suspend in the STM32MP23 timer node, matching the
STM32MP25 configuration.

Fixes: e9b03ef21386 ("arm64: dts: st: introduce stm32mp23 SoCs family")
Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/r/20261030102907.1.I0ef2a7ac525ef18fa683368382d93e98cc36ee25@changeid
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/st/stm32mp231.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index c887ad34d0ff8..93c4b20a7a277 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -151,7 +151,7 @@ timer {
 			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
 			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
 			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>;
-		always-on;
+		arm,no-tick-in-suspend;
 	};
 
 	soc@0 {
-- 
2.53.0



