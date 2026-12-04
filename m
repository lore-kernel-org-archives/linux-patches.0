Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383560;
	b=sB/FPWNsFz07w24kksmEUSwgZlMKdII3kSh2APel7BUaP+dSQH/CG2lJccw8QB/Ab3QE
	 maev5ed9c2mXdcnqDNaYE2dyZr/twzkuV3emfTCINsrR6sbg3fUWxx527nAfn+FJsODo1
	 OgNOv8mz6qFnL32wFwtDD5RkevkM1bEGOQUeCn3Vx8KNeg402z2qGJYzOIFiPaY/iaK9S
	 qHZLF5tdQkG0kcacOna9ON4Vc8wo+xFRi/9iEkYLJGvW/LbLKYoeyfy3ZcNuZadtiwRit
	 ihMJR3EM6mEuQ5LcekCYSjh8qTtpb3ku0UGijk+WSSlxWY4OaBIRcuaV0cj3TDMPQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4JL/lo1KdxV8QQK+f6xTFkzvOJ0+MU0hqPOXh1gugFw=;
	b=VYeIrkxNfE5qsrCKoK1ORf5h2YU+D5zLyHaeBcUo3x0C/UcXv6jG7MeE5N1KhftwDZ1L
	 0Sw3GMQ0m2bM+8EBQVCeScMzBROo41xsfNwzjqy3/3I1GcdGXq32OxYyjnlOj+gK0aKvz
	 3IrP2e0EYPdWGpVPZUUTp3XwVamXXlhAk/0fjbEGDgbHCsqC9Afl/Kq9zo36VXHTODRVW
	 P4du7ZXqTVDxTOGc/F1LWV664l1/MJ7jPO46qQXxHlpAnS8U+MiPVSBKSXM+7L0sj3yda
	 tPoMf4DeYBHbMNImvnjyGfrlCnI8cM5Rb7ISgXHV7jpyz6WOVH+4mTbWCx7x7R3utXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kijzu12c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174BE606A322;
	Fri,  4 Dec 2026 11:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kijzu12c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857981F000CE;
	Fri,  4 Dec 2026 11:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383559;
	bh=4JL/lo1KdxV8QQK+f6xTFkzvOJ0+MU0hqPOXh1gugFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kijzu12c1r3BhsK3lsk2zD263/+mw+l6ghdlcSdYNjNteEBuSSsUa3Sv/h4CGLFi4
	 IhrIKAPxNGmV4LCCrXWjlB18HW10HS4vO8LlH+pYTCtstbFtBcoWC/DGYuWue/s7S6
	 W7dZVQGzToL/AfzAb6C2JSZdMQvujyZ+uBXAZoKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 271/555] arm64: dts: st: mark STM32MP23 timer as stopping in suspend
Date: Fri,  4 Dec 2026 19:05:14 +0900
Message-ID: <20261204100619.484750214@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index d56a3514d25e4..0626fb9b9b49c 100644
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



