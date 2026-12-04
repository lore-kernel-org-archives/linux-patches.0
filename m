Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383555;
	b=gltojbiXSJGILToOudDUOeBb0O+GIKa3/JGAxMAJGz55yKbVEYUoZ4HKX4feyJXgJKRn
	 w0HoBVTkzvt5bh703aJOYmMeGEJdZTs6PkMz2rFlfGxSmw7Pk92iapIc3SDSdq7R45mwH
	 lPMvlPSZN1Hwqm7IhDwe3GpP3zVpbm4mb+icWn482035C3K6mB+htzt43MSrE1gnF/2BS
	 cHVm5G6Nl50uosRxn7r2T27xJJQcQyuJkNwM3VGsY+QDseCqUX8okBeOa7mJVl/qJSoBf
	 LURLBNmL0G9yeCMhekxL73trcLLeJbTQAMgRND67XlND1hvYtA4gRWJACLS7r36NJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DTTOpbr2BQTd4LKiqTHvtMLWJ4MqBiEkbT4GhhXM1GQ=;
	b=0bVfgsYl9GSnO/gG+hvGReOsj1WAI3dhr2SFxgQhamQ17OOW5QozmgV5uYmQiPRCuwgC
	 DlF6nx5h+Ii9I/b4EGoCkYTfpSXa+sJpxmzYXaBV59J6SO1jx8DuthbXEtKve/QZRCk7e
	 ar15oPsz0S4iTOm5vLQDCicbJ3VTskDv6kUtSGTx4RLRdiYL0MVr5LCq7QYhnrjCxtcDg
	 YIibUhUMkakzPcFIBczyJDuMYTUP418Lg4cGUTuLmrWwYqmFr6chvDj5vB454rMmaP9c1
	 4KJNtRRHn+GXu/YDTUPIKJ4zsUF1UEEacurR/Jztyqi73RZb32XTW1YbZic3M77MZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J8qJwhmv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D474606A322;
	Fri,  4 Dec 2026 11:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J8qJwhmv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC30A1F00897;
	Fri,  4 Dec 2026 11:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383555;
	bh=DTTOpbr2BQTd4LKiqTHvtMLWJ4MqBiEkbT4GhhXM1GQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J8qJwhmvRFpaznH1Tii1BfJwRPd8Q2DoTqlb7P9fuHxQ0IvI0+G9nJ4D4K3rYAFDg
	 qmCDZhdkC22j97qyoSJjnaxwyFapKis8Tzs3mq4x5PYLRJbMkJ5cL7SPLuVBBOYTdw
	 ljVGHe0j4099J9jhuqK+p1QEaK6UZtcT3ttemAuE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 269/555] arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
Date: Fri,  4 Dec 2026 19:05:12 +0900
Message-ID: <20261204100619.395759180@linuxfoundation.org>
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
index 777652026bb64..eff16095cba3c 100644
--- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
@@ -24,6 +24,19 @@ cpu0: cpu@0 {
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
@@ -129,6 +142,7 @@ psci {
 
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



