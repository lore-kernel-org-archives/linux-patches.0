Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380351;
	b=CI1SvFbe/Qbs+D5s4B3GZksQUkKdSASqJ0uqgbbL9r5tulS5Y+5JyXEMjfgspTlGWxD5
	 rwwKMNJSKEW3A2VNumF4PxaC3e4VZeas2kUka4ja5LI9af+V/JKVHwZQU83+fQFdeGJcI
	 Sp1rP1urS1ew7OClsqsn0vNqxviMCkx5JO7MUZ7wYOsq6OJ5ZDwPnFDn1es+mlM6CjM9R
	 hknVzYZzbmRrc/sfwfncdPaOBrwdUP9vGr2DazVwl/2VZ3JQCoGMFnb/+tes1+rJUObue
	 pTV4Ht2U2VIT+fgc+Lw7X/1IxwOPSfjqzO637BWdOLx5PpXVF+Z9PJFIZDoT5jbkpfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SM4Zis+EMiCUbTn01iQnTVH5g/rdwaq5ThTSBfmid0=;
	b=rlKo5OLWs8RMS8r3kWdpI77kigmcgY/vp8sUF2YHzGlCc+2TilRrzQINLLcgZaSh3N1N
	 RBQLOfrCk3gQU/iz4/dUO315SQgLsSYiDfHycA+qnztK1q0Px/QGeMpLz4ht5yyXal3bn
	 567Savm1mx984TLdaYKIFY0be3bywGe52gZmcwn3FiEUTDzr9nwyj9fHMg6ID++yK1Uo4
	 eganasdVcV9zvomB2bKoppj2N6f3lDd+yPJ+jWY5+YBLNho0u+Pp3okpi+wcL+iyZ2cOh
	 yJPBfwNQQRPYtZVGWPESSvalEySXYxI2m85XcBuM2m1Sf7vnWr09Sjje1CClXCsZZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="i+o6vy/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6194F606A33B;
	Fri,  4 Dec 2026 10:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i+o6vy/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19E21F00A2D;
	Fri,  4 Dec 2026 10:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380351;
	bh=7SM4Zis+EMiCUbTn01iQnTVH5g/rdwaq5ThTSBfmid0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+o6vy/XRKvYIthxPGHwxZru9QW90zHakhQWrt5Of5FhGaPdWosY0eJaRAvJB5gds
	 DQ8TqBdYNTRSE4WP2AuzTkOHzNNtWedXgp8JpVMF3T/4Da8BH4vtmDVH8faH6fE8kv
	 rEwzxAIsWM/o9Ne7lxiewjzSBvoe4SWZ8ajpPrYg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 237/742] arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
Date: Fri,  4 Dec 2026 19:01:41 +0900
Message-ID: <20261204100641.365975712@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Patrick Delaunay <patrick.delaunay@foss.st.com>

[ Upstream commit ab4ce1d0630f677032d7e20d27c80ecfbd9960cb ]

Define a PSCI CPU suspend state and reference it from both STM32MP25
CPU power domains.

In OSI mode, PSCI power domains are initialized as off. The idle-state
allows the CPU power-domain governor to manage them, avoiding probe
stalls for devices that depend on the cluster power domain, including
SDMMC1.

Fixes: 9c8d852dabbd ("arm64: dts: st: add power domain on stm32mp25")
Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Tested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/r/20261119185544.v2.1.Ia5e0774883d237f5825b7090962b454294922558@changeid
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/st/stm32mp251.dtsi | 14 ++++++++++++++
 arch/arm64/boot/dts/st/stm32mp253.dtsi |  1 +
 2 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts/st/stm32mp251.dtsi
index f81fd06f4be5e..539d190d4612f 100644
--- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
@@ -25,6 +25,19 @@ cpu0: cpu@0 {
 			power-domains = <&CPU_PD0>;
 			power-domain-names = "psci";
 		};
+
+		idle-states {
+			entry-method = "psci";
+
+			cpu_sleep: cpu-sleep {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x00000002>;
+				local-timer-stop;
+				entry-latency-us = <150>;
+				exit-latency-us = <200>;
+				min-residency-us = <1000>;
+			};
+		};
 	};
 
 	arm-pmu {
@@ -145,6 +158,7 @@ psci {
 
 		CPU_PD0: power-domain-cpu0 {
 			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
 			power-domains = <&CLUSTER_PD>;
 		};
 
diff --git a/arch/arm64/boot/dts/st/stm32mp253.dtsi b/arch/arm64/boot/dts/st/stm32mp253.dtsi
index eeceb086252bf..96483733d7a86 100644
--- a/arch/arm64/boot/dts/st/stm32mp253.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp253.dtsi
@@ -26,6 +26,7 @@ arm-pmu {
 	psci {
 		CPU_PD1: power-domain-cpu1 {
 			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
 			power-domains = <&CLUSTER_PD>;
 		};
 	};
-- 
2.53.0



