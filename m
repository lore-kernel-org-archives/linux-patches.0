Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383557;
	b=fFt38jQ6MrHFzxjQIaLjJ/dCFuvxFPPI7N4Ri7XTmE1GMw4sUP0iQO7PwQFYHzteHUd6
	 fqOoIHLebfXrDxDfLJaFKGiE0KQ58DQBbgPvLBE0IHQhrfL/cSPzFAbw3wtPn2k2al2v3
	 V0l7vl2w8rdvyro2M/nb7GnIgSzEisCPqMfDrysj266l5NIjLvfvkS4HgkAR8EIMPI5+l
	 ZrhS5V7QFf/iUF3aitZdo6RXFDke1ikymNO8Pi0ZbwxfgriAaPPHylSMZ0wpOhnX/Byn5
	 +9hC91ZbTYPKYY35FOFfCuUC9gtgGpGyxX1tmxID/05YYypko/1u65a8z/umdh4Va3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mrad8+zFKwfNW8R/j6X4afiE+4BWUYu9y09yYdoQcyc=;
	b=GRuuwvnb01U4NP9JqTkipnV72hgrNw/+Eh7eQ4C1BZEVsLd9hxSk909rr+nasDdo0KpJ
	 Bo6qAQGS1SWgVgFBoIEry/V+7fdd5agrnsJh/g64o0ZnOvdsu9obU+cnzGL+5qIsPc7YD
	 Neof8kQkrsTPA3IEeawR558T0hQotC/1ibonLTarmuB7cfjsHMwdiiTbJx1STK6GNljaz
	 /Bz78sESSie6m5EBTw/MsCR7xl8fJsR3X3CRKAF4kntklxnfv7lQ7t/wZmcusxZNGDA9E
	 W7PzV5OrD5Nqk+UclXbvgL4epaiVe86kLBjzNNRmWKuR5yAKVsTu/FqHsxnwz2aF1wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KwQMab6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2591606A322;
	Fri,  4 Dec 2026 11:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KwQMab6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8EA1F000C2;
	Fri,  4 Dec 2026 11:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383557;
	bh=Mrad8+zFKwfNW8R/j6X4afiE+4BWUYu9y09yYdoQcyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KwQMab6K2SCvC3llUKH4NoQHotT4q9+lwAjc6MXQkG5kaSrBkDtf/4xQRTlUxC9F8
	 aoWVy6HSoRHpjwZLjYblG4yqcmo0JE6jLH3AE88rJo7+g9XJ8sbA8BOZYJavTsnip7
	 UBI7D2Bcrzs2hANFacdtKKxIWgQH03c0U/7ViyWw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 270/555] arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
Date: Fri,  4 Dec 2026 19:05:13 +0900
Message-ID: <20261204100619.448599974@linuxfoundation.org>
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

[ Upstream commit 0818ec0de18627ff7d2306e5c2843a0358960874 ]

Define a PSCI CPU suspend state and reference it from both STM32MP23
CPU power domains.

In OSI mode, PSCI power domains are initialized as off. The idle-state
allows the CPU power-domain governor to manage them, avoiding probe
stalls for devices that depend on the cluster power domain, including
SDMMC1.

Fixes: e9b03ef21386 ("arm64: dts: st: introduce stm32mp23 SoCs family")
Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/all/20261030102907.1.I0ef2a7ac525ef18fa683368382d93e98cc36ee25@changeid/
Link: https://lore.kernel.org/r/20261119184209.v2.1.If2b6b99285c1e60ca11b6e7fccf7d9b130ca20dd@changeid
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/st/stm32mp231.dtsi | 14 ++++++++++++++
 arch/arm64/boot/dts/st/stm32mp233.dtsi |  1 +
 2 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index ae5de0965f566..d56a3514d25e4 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -24,6 +24,19 @@ cpu0: cpu@0 {
 			power-domains = <&cpu0_pd>;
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
@@ -117,6 +130,7 @@ psci {
 
 		cpu0_pd: power-domain-cpu0 {
 			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
 			power-domains = <&cluster_pd>;
 		};
 
diff --git a/arch/arm64/boot/dts/st/stm32mp233.dtsi b/arch/arm64/boot/dts/st/stm32mp233.dtsi
index 78f4059fca5db..cebefd99906f6 100644
--- a/arch/arm64/boot/dts/st/stm32mp233.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp233.dtsi
@@ -26,6 +26,7 @@ arm-pmu {
 	psci {
 		cpu1_pd: power-domain-cpu1 {
 			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
 			power-domains = <&cluster_pd>;
 		};
 	};
-- 
2.53.0



