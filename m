Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382134;
	b=irDbLg8zrYFQyEzPWDOoIglJ0cNFmdiSoDe3L5cNjtL0OCnbeaeV11/hDkwn2RH2XU6z
	 Nj/iwq3iiBpMReYV98edM8uwP4gAUrABBTG8y2I5MdZkeWPNy0QOUH+B6gJQgXuSI+QT3
	 3HJWtqpwlqlmzeAo8jxCKMSJ3up6ieMFkYy+rbp2mMVzXktKVArMq545bR/hUcj1Vuw//
	 +ppwEWa8r9m9dYhK+rs0hirYvdOqH5XMKIf1vNetadOVL+HlqOBeO6juf+Kj3VWFLbIyC
	 3HX5qxvgorsVVrdVxIoweKWVGPzN0Ccislx6eGnWxaqx5pxiPr3UonYA8WHfqMnifkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+AeqtLEfarAgwt2QcQiL2yU+NBvgwg8nwGjehxkK39I=;
	b=MJs2ltevxYfYtWvJGhL14wQan77pXrdz1B7ahSLUiIZw+LP8VvcK8tKWjThts9ooL8TO
	 SewDfUSCIzCRVkkS/Ka5dnePJ624cE/4LiZZxYisttPAfvVu4RUpVfrLHJdzoj58LS/0J
	 SotwiU0DzgNvIhkIWpR2lNfS+EYakF3qUJSRFGeoaE2OFU2nq3zYxcL241vWChhhYtf1I
	 /ygVREnIjYBNaTt9UuC5/oac55NAOqfuzdwB759eAoP+oAE554Mr2M4OYmbnWbU2MXu1O
	 GjfjpeViKoCsTPsB7A5CAigS6ED5y6OcBwIy7sfW01KS+RcBgaGOwPS0CdfoifBajCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m8VUn0fW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0E1606A322;
	Fri,  4 Dec 2026 11:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m8VUn0fW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985E21F000CE;
	Fri,  4 Dec 2026 11:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382134;
	bh=+AeqtLEfarAgwt2QcQiL2yU+NBvgwg8nwGjehxkK39I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m8VUn0fW5FXcdOyRI/SORc+7T5rW9aoGMs2mS+z1PXDKwqOQtlBtnJH1M7zJEpk/J
	 UBC9I9Kp7uA3ELA+eaQW7pdLDWmdLJjAQ6ATapfrM191t2+MQ5pduU7aif3Z7vTIg7
	 P52fX0pcEi7Y+BXIlyTxA4zvKZ5zeubWBB+yQxRA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 272/703] arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
Date: Fri,  4 Dec 2026 19:02:51 +0900
Message-ID: <20261204100635.016646303@linuxfoundation.org>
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
index 323ac04b550a6..8c055548c79ff 100644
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



